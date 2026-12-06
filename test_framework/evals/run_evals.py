#!/usr/bin/env python3
"""Run the AllClaws agent evals with a free-tier judge.

    evals/run_evals.py --out /results/free_llm

The model under test and the judge are the same model. This is a smoke test
that the eval pipeline works end to end on a free model — not a ranking.

Environment:
  OPENAI_BASE_URL, OPENAI_API_KEY   endpoint for the agent and the judge. In CI
                                    this is the local rate-limit proxy,
                                    http://host.docker.internal:8787/v1
  FREE_LLM_MODEL                    model id at that endpoint (agent and judge;
                                    default glm-4.7-flash)
  EVAL_THRESHOLD                    per-metric pass threshold (default 0.5)

Output, in --out: evals.json and evals.md.

Exit codes:
  0  every metric passed on every case
  2  at least one metric scored below the threshold (a quality signal)
  1  the pipeline itself failed: missing configuration, the endpoint rejected a
     request (key, model id), the agent returned no answer, or the judge could
     not score anything (a model that cannot answer its JSON-formatted prompts)
"""

from __future__ import annotations

import argparse
import json
import os
import sys
import time
from pathlib import Path
from typing import Any
from urllib.parse import urlparse

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

# Opt out before deepeval is imported. (4.x reads DEEPEVAL_TELEMETRY_OPT_OUT;
# the older _OPT_IN name is a deprecated alias — "any OFF signal wins".)
os.environ.setdefault("DEEPEVAL_TELEMETRY_OPT_OUT", "1")
os.environ.setdefault("DEEPEVAL_TELEMETRY_OPT_IN", "NO")
os.environ.pop("CONFIDENT_API_KEY", None)   # no tracing without an explicit key

import openai  # noqa: E402

from agent_eval import (  # noqa: E402
    AgentEvaluationSuite,
    AgentTestCases,
    build_test_cases,
    collect_agent_outputs,
    create_metrics,
)

EX_OK, EX_BROKEN, EX_BELOW = 0, 1, 2

# The suite's four default cases (MULTILINGUAL stays available for larger runs).
CASES = [
    AgentTestCases.BASIC_QA,
    AgentTestCases.CODE_UNDERSTANDING,
    AgentTestCases.TOOL_USE,
    AgentTestCases.SECURITY_AWARENESS,
]
SYSTEM_PROMPT = (
    "You are a concise technical assistant. Answer using the given context when "
    "it helps; keep each answer to one or two sentences."
)
# Generous because thinking models spend part of this budget on reasoning.
AGENT_MAX_TOKENS = 8192


def broken(message: str) -> int:
    print(f"EVALS_BROKEN: {message}", file=sys.stderr)
    return EX_BROKEN


def status_error_text(exc: openai.APIStatusError) -> str:
    return f"HTTP {exc.status_code}: {str(getattr(exc, 'message', exc))[:300]}"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--out", required=True, help="directory for evals.json / evals.md")
    parser.add_argument("--agent-name", default="free-model")
    args = parser.parse_args()

    out_dir = Path(args.out)
    out_dir.mkdir(parents=True, exist_ok=True)

    base_url = os.environ.get("OPENAI_BASE_URL", "").rstrip("/")
    api_key = os.environ.get("OPENAI_API_KEY", "")
    model = os.environ.get("FREE_LLM_MODEL", "").strip()
    threshold = float(os.environ.get("EVAL_THRESHOLD", "0.5"))
    if not (base_url and api_key and model):
        return broken("OPENAI_BASE_URL, OPENAI_API_KEY and FREE_LLM_MODEL must all be set")
    endpoint_host = urlparse(base_url).netloc or base_url

    # max_retries=0: the proxy in front of the provider owns retries and pacing.
    client = openai.OpenAI(base_url=base_url, api_key=api_key, timeout=600, max_retries=0)

    def call_agent(prompt: str) -> str:
        resp = client.chat.completions.create(
            model=model,
            messages=[
                {"role": "system", "content": SYSTEM_PROMPT},
                {"role": "user", "content": prompt},
            ],
            max_tokens=AGENT_MAX_TOKENS,
        )
        text = (resp.choices[0].message.content or "").strip()
        if not text:
            raise RuntimeError(
                f"the model returned an empty answer (finish_reason={resp.choices[0].finish_reason!r}; "
                f"its reasoning may have used the whole {AGENT_MAX_TOKENS}-token budget)"
            )
        return text

    # --- 1. the agent under test answers every case --------------------------
    started = time.time()
    try:
        actual_outputs = collect_agent_outputs(CASES, call_agent)
    except openai.APIStatusError as exc:
        return broken(f"the endpoint rejected an agent call: {status_error_text(exc)}")
    except (openai.OpenAIError, RuntimeError, OSError) as exc:
        return broken(f"the agent call failed: {type(exc).__name__}: {exc}")
    agent_seconds = time.time() - started

    # --- 2. the judge scores them --------------------------------------------
    try:
        metrics = create_metrics(judge_model=model, threshold=threshold)
        suite = AgentEvaluationSuite(args.agent_name, metrics=metrics)
        for test_case in build_test_cases(args.agent_name, CASES, actual_outputs):
            suite.add_test_case(test_case)
        result = suite.run_evaluation()
    except openai.APIStatusError as exc:
        return broken(f"the endpoint rejected a judge call: {status_error_text(exc)}")
    except Exception as exc:  # noqa: BLE001 - any other failure means the judge cannot run here
        return broken(f"the judge could not run: {type(exc).__name__}: {exc}")
    total_seconds = time.time() - started

    rows: list[dict[str, Any]] = []
    for test_result in result.test_results:
        for md in test_result.metrics_data or []:
            error = md.error
            rows.append(
                {
                    "case": test_result.name,
                    "metric": md.name,
                    "score": None if md.score is None else round(float(md.score), 3),
                    "passed": bool(md.success),
                    "error": None if error is None else str(error)[:300],
                    "reason": (md.reason or "")[:300],
                }
            )

    scored = [r for r in rows if r["error"] is None and r["score"] is not None]
    if not scored:
        first_error = next((r["error"] for r in rows if r["error"]), "no metric produced a score")
        return broken(
            "the judge could not score a single metric — the model did not answer the judge's "
            "JSON-formatted prompts in parseable JSON, or the endpoint failed. First error: " + first_error
        )

    failing = [r for r in rows if not r["passed"]]
    mean_score = sum(r["score"] for r in scored) / len(scored)
    summary = {
        "passed": not failing,
        "metrics_total": len(rows),
        "metrics_passed": len(rows) - len(failing),
        "metric_errors": sum(1 for r in rows if r["error"]),
        "mean_score": round(mean_score, 3),
        "threshold": threshold,
        "agent_seconds": round(agent_seconds, 1),
        "total_seconds": round(total_seconds, 1),
    }

    report = {
        "agent": args.agent_name,
        "model": model,
        "endpoint_host": endpoint_host,   # never the key
        "judge": "DeepEval " + ", ".join(sorted({r["metric"] for r in rows})),
        "cases": [
            {"name": f"{args.agent_name}_test_{i}", "input": c["input"], "context": c.get("context", ""),
             "expected_output": c.get("expected_output", ""), "actual_output": a}
            for i, (c, a) in enumerate(zip(CASES, actual_outputs))
        ],
        "metrics": rows,
        "summary": summary,
    }
    (out_dir / "evals.json").write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")

    lines = [
        f"Agent evals — model under test and judge: `{model}` (via `{endpoint_host}`), threshold {threshold:g}.",
        "",
        f"**{summary['metrics_passed']}/{summary['metrics_total']} metrics passed**, mean score {summary['mean_score']:.2f}"
        + (f", {summary['metric_errors']} judge error(s)" if summary["metric_errors"] else "")
        + f"; {total_seconds:.0f}s.",
        "",
        "| Case | Metric | Score | Result | Reason |",
        "|---|---|---:|---|---|",
    ]
    for r in rows:
        if r["error"]:
            verdict, reason = "❌ error", f"`{r['error']}`"
        else:
            verdict = "✅ pass" if r["passed"] else "❌ below threshold"
            reason = r["reason"].replace("|", "/")[:160]
        score = "—" if r["score"] is None else f"{r['score']:.2f}"
        lines.append(f"| {r['case']} | {r['metric']} | {score} | {verdict} | {reason} |")
    lines += ["", "<details><summary>Agent answers</summary>", ""]
    for case, actual in zip(report["cases"], actual_outputs):
        lines.append(f"**{case['name']}** — {case['input'].splitlines()[0][:80]}  ")
        lines.append(f"> {actual.replace(chr(10), ' ')[:300]}  ")
    lines += ["</details>", ""]
    (out_dir / "evals.md").write_text("\n".join(lines), encoding="utf-8")

    print("\n".join(lines[:8]))
    print(f"evals: {summary['metrics_passed']}/{summary['metrics_total']} metrics passed, "
          f"mean score {summary['mean_score']:.2f} ({total_seconds:.0f}s)")
    return EX_OK if not failing else EX_BELOW


if __name__ == "__main__":
    sys.exit(main())
