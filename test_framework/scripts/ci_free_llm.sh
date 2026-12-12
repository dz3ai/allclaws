#!/usr/bin/env bash
# Free-LLM suites for the weekly "Sandboxed Tests" job.
#
#   0. start scripts/free_llm_proxy.py in front of the free provider
#   1. probe   one chat completion through the proxy        -> wiring (must work)
#   2. evals   DeepEval agent evals, free model as judge    -> scores (reported)
#   3. canary  one live longrun task: aider on gh-issue-001 -> outcome (reported)
#
# The harnesses only ever see the proxy (http://…:$PORT/v1) with a dummy key;
# only the proxy holds FREE_LLM_API_KEY. The proxy serializes calls and waits
# out 429s, so a free tier's requests/minute and tokens/minute limits are
# absorbed however often the harness retries.
#
# Env:
#   FREE_LLM_API_KEY      provider key. Unset -> all three suites are skipped (exit 0).
#   FREE_LLM_BASE_URL     provider base URL up to and including /v1
#                         (default: Zhipu BigModel, https://open.bigmodel.cn/api/paas/v4)
#   FREE_LLM_MODEL        model id at the provider (default: glm-4.7-flash — free tier)
#   FREE_LLM_MIN_INTERVAL  seconds between upstream calls (default 1.1: the free
#                         GLM-4.7-Flash tier allows about one request per second)
#   FREE_LLM_EMBED_MODEL  optional embedding model id; enables two more eval metrics
#   FREE_LLM_PROXY_PORT   default 8787
#   FREE_LLM_DRIVER / FREE_LLM_TASK   canary harness and task (aider / gh-issue-001)
#   FREE_LLM_SKIP_EVALS=1 / FREE_LLM_SKIP_CANARY=1
#   FREE_LLM_EVAL_MODE    container (default: inside deepeval-runner) | host
#   CONTAINER_CMD         docker (default) | podman
#   PYTHON                interpreter for the proxy and longrun (default python3)
#
# Output: results/free_llm/{status.env,summary.md,probe.json,proxy.log,proxy_stats.json,
#         evals.json,evals.md,canary.log,canary_result.json}
#
# status.env holds one KEY=VALUE per suite:
#   PROBE   ok | harness_error | skipped
#   EVALS   passed | below_threshold | harness_error | not_run | skipped
#   CANARY  passed | task_fail | task_timeout | task_partial | harness_error | not_run | skipped
# "harness_error" means the wiring is broken (auth, unknown model, provider
# errors, a launch that never produced a run). "task_*" means the model ran
# and did not solve the task — a quality signal, not a broken harness.
#
# Exit codes: 0 suites ran or were skipped; 1 a harness_error occurred.
# scripts/ci_job_summary.sh reads status.env and applies the job's policy.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FRAMEWORK_DIR="$(dirname "$SCRIPT_DIR")"
REPO_ROOT="$(dirname "$FRAMEWORK_DIR")"
OUT="$FRAMEWORK_DIR/results/free_llm"
PYTHON="${PYTHON:-python3}"
CC="${CONTAINER_CMD:-docker}"
mkdir -p "$OUT"
rm -f "$OUT/status.env" "$OUT/summary.md"

status() { echo "$1=$2" >>"$OUT/status.env"; }
say() {   echo "[free-llm] $*"; echo "$*" >>"$OUT/summary.md"; }

if [ -z "${FREE_LLM_API_KEY:-}" ]; then
    status PROBE skipped; status EVALS skipped; status CANARY skipped
    say "**Free-LLM suites skipped** — the \`FREE_LLM_API_KEY\` secret is not set, so the probe, evals and live canary did not run."
    say "To enable them: add a repository secret \`FREE_LLM_API_KEY\` from a free-tier OpenAI-compatible provider (default: Zhipu BigModel GLM-4.7-Flash; see \`test_framework/docs/sandboxed-testing-guide.md\`)."
    exit 0
fi
export FREE_LLM_API_KEY

BASE_URL="${FREE_LLM_BASE_URL:-https://open.bigmodel.cn/api/paas/v4}"   # Zhipu BigModel, GLM-4.7-Flash
MODEL="${FREE_LLM_MODEL:-glm-4.7-flash}"
EMBED_MODEL="${FREE_LLM_EMBED_MODEL:-}"
PORT="${FREE_LLM_PROXY_PORT:-8787}"
PROXY="http://127.0.0.1:$PORT"
DRIVER="${FREE_LLM_DRIVER:-aider}"
TASK="${FREE_LLM_TASK:-gh-issue-001}"
HARNESS_ERROR=0

# ---------------------------------------------------------------- 0. the proxy
# Reachable from the deepeval-runner container (host.docker.internal) only when
# the evals run there; otherwise loopback-only — the proxy has no client auth.
PROXY_HOST="127.0.0.1"
[ "${FREE_LLM_EVAL_MODE:-container}" = "container" ] && PROXY_HOST="0.0.0.0"
"$PYTHON" "$SCRIPT_DIR/free_llm_proxy.py" --host "$PROXY_HOST" --port "$PORT" \
    --upstream "$BASE_URL" --api-key-env FREE_LLM_API_KEY \
    --min-interval "${FREE_LLM_MIN_INTERVAL:-1.1}" >"$OUT/proxy.log" 2>&1 &
PROXY_PID=$!

stop_proxy() {   # snapshot the counters before the proxy goes away
    curl -s --max-time 5 "$PROXY/stats" >"$OUT/proxy_stats.json" 2>/dev/null
    kill "$PROXY_PID" 2>/dev/null
    wait "$PROXY_PID" 2>/dev/null
}
trap stop_proxy EXIT

for _ in $(seq 1 50); do
    curl -sf --max-time 2 "$PROXY/healthz" >/dev/null 2>&1 && break
    sleep 0.2
done
if ! curl -sf --max-time 2 "$PROXY/healthz" >/dev/null 2>&1; then
    status PROBE harness_error; status EVALS not_run; status CANARY not_run
    say "**Probe failed** — the local proxy did not start."
    sed 's/^/    /' "$OUT/proxy.log" | tail -n 10 >>"$OUT/summary.md"
    exit 1
fi
say "Free-tier provider: \`$MODEL\` at \`$BASE_URL\` (through the local rate-limit proxy on port $PORT)."

# ---------------------------------------------------------------- 1. probe
code="$(curl -s -o "$OUT/probe.json" -w '%{http_code}' --max-time 300 \
    "$PROXY/v1/chat/completions" \
    -H 'Authorization: Bearer local-proxy' -H 'Content-Type: application/json' \
    -d "$(jq -n --arg m "$MODEL" '{model:$m, messages:[{role:"user",content:"Reply with exactly one word: pong"}], max_tokens: 512}')")"
if [ "$code" = "200" ] && jq -e '.choices[0].message' "$OUT/probe.json" >/dev/null 2>&1; then
    status PROBE ok
    say "**Probe: ok** — \`$MODEL\` answered (provider reports \`$(jq -r '.model // "?"' "$OUT/probe.json")\`)."
else
    HARNESS_ERROR=1
    status PROBE harness_error; status EVALS not_run; status CANARY not_run
    say "**Probe failed** — HTTP $code from the provider for \`$MODEL\`. This is a wiring problem (key, endpoint or model id), not a model result."
    say '```'
    head -c 600 "$OUT/probe.json" >>"$OUT/summary.md"; echo >>"$OUT/summary.md"
    tail -n 5 "$OUT/proxy.log" >>"$OUT/summary.md"
    say '```'
    exit 1
fi

# ---------------------------------------------------------------- 2. evals
# DeepEval's per-attempt HTTP timeout defaults to ~7s, but on a free tier every
# call needs 30-170s of wall time (the proxy's 429 back-off plus generation).
# Without this override every metric attempt dies mid-back-off and all metrics
# error out ("TimeoutError: call timed out after 6.87s (per attempt)") — seen
# live on glm-4.7-flash, 2026-12-12. The variable name is deepeval's own.
attempt_timeout="${FREE_LLM_DEEPEVAL_ATTEMPT_TIMEOUT:-300}"
if [ "${FREE_LLM_SKIP_EVALS:-0}" = "1" ]; then
    status EVALS skipped
    say "**Evals: skipped** (FREE_LLM_SKIP_EVALS=1)."
else
    rc=0
    if [ "${FREE_LLM_EVAL_MODE:-container}" = "host" ]; then
        say "Running the evals on the host (FREE_LLM_EVAL_MODE=host)."
        ( cd "$OUT" && OPENAI_API_KEY=local-proxy OPENAI_BASE_URL="$PROXY/v1" \
            FREE_LLM_MODEL="$MODEL" FREE_LLM_EMBED_MODEL="$EMBED_MODEL" \
            DEEPEVAL_TELEMETRY_OPT_IN=NO \
            DEEPEVAL_PER_ATTEMPT_TIMEOUT_SECONDS_OVERRIDE="$attempt_timeout" \
            "$PYTHON" "$FRAMEWORK_DIR/evals/run_evals.py" --out "$OUT" ) \
            >"$OUT/evals.log" 2>&1 || rc=$?
    else
        # the container installs deepeval in its start-up command; wait for it (≤ 10 min)
        say "Waiting for deepeval inside the \`deepeval-runner\` container…"
        for _ in $(seq 1 120); do
            "$CC" compose -f "$FRAMEWORK_DIR/docker-compose.yml" exec -T deepeval-runner \
                python -c 'import deepeval' >/dev/null 2>&1 && break
            sleep 5
        done
        "$CC" compose -f "$FRAMEWORK_DIR/docker-compose.yml" exec -T \
            -w /results \
            -e OPENAI_API_KEY=local-proxy \
            -e OPENAI_BASE_URL="http://host.docker.internal:$PORT/v1" \
            -e FREE_LLM_MODEL="$MODEL" \
            -e FREE_LLM_EMBED_MODEL="$EMBED_MODEL" \
            -e DEEPEVAL_TELEMETRY_OPT_IN=NO \
            -e DEEPEVAL_PER_ATTEMPT_TIMEOUT_SECONDS_OVERRIDE="$attempt_timeout" \
            deepeval-runner python /app/run_evals.py --out /results/free_llm \
            >"$OUT/evals.log" 2>&1 || rc=$?
    fi
    case "$rc" in
        0) status EVALS passed ;;
        2) status EVALS below_threshold ;;
        *)
            status EVALS harness_error; HARNESS_ERROR=1
            ;;
    esac
    if [ -f "$OUT/evals.md" ] && [ "$rc" -ne 1 ]; then
        { echo "**Evals** ($([ "$rc" = 0 ] && echo passed || echo "below threshold")) — judge \`$MODEL\`:"; echo; cat "$OUT/evals.md"; } >>"$OUT/summary.md"
        echo "[free-llm] evals exit $rc"
    else
        say "**Evals failed to run** (exit $rc) — the eval pipeline does not work with this provider/model."
        say '```'; tail -n 25 "$OUT/evals.log" >>"$OUT/summary.md"; say '```'
    fi
fi

# ---------------------------------------------------------------- 3. canary
if [ "${FREE_LLM_SKIP_CANARY:-0}" = "1" ]; then
    status CANARY skipped
    say "**Canary: skipped** (FREE_LLM_SKIP_CANARY=1)."
else
    AIDER_DIR="$REPO_ROOT/coding-agents/cli-agents/aider"
    if [ ! -x "$AIDER_DIR/.venv/bin/aider" ]; then
        # the aider driver launches coding-agents/cli-agents/aider/.venv/bin/aider
        say "Installing aider into \`$AIDER_DIR/.venv\` (the pinned submodule)…"
        if ! command -v uv >/dev/null 2>&1; then
            status CANARY harness_error; HARNESS_ERROR=1
            say "**Canary failed** — uv is not installed and the aider venv is missing."
            canary_rc=99
        else
            ( uv venv "$AIDER_DIR/.venv" -q && \
              uv pip install -q --python "$AIDER_DIR/.venv/bin/python" -e "$AIDER_DIR" ) >"$OUT/aider_install.log" 2>&1 \
              || uv pip install -q --python "$AIDER_DIR/.venv/bin/python" aider-chat >>"$OUT/aider_install.log" 2>&1
        fi
        if [ "${canary_rc:-0}" -ne 99 ] && [ ! -x "$AIDER_DIR/.venv/bin/aider" ]; then
            status CANARY harness_error; HARNESS_ERROR=1; canary_rc=99
            say "**Canary failed** — aider could not be installed into \`$AIDER_DIR/.venv\`."
            say '```'; tail -n 15 "$OUT/aider_install.log" >>"$OUT/summary.md"; say '```'
        fi
    fi

    if [ "${canary_rc:-0}" -ne 99 ]; then
        LONGRUN_DIR="$FRAMEWORK_DIR/benchmark_results/longrun"
        before="$(ls -d "$LONGRUN_DIR"/*/ 2>/dev/null | sort | tail -n1)"
        rc=0
        # FREE_LLM_CANARY_TIMEOUT_MINUTES overrides the task spec's 20 min: on
        # the free tier a single streamed response can occupy 10+ minutes
        # (429 back-off + thinking), and 20 min yielded 0 turns with an edit.
        # Still report-only: a timeout is a quality signal, not broken wiring.
        ( cd "$FRAMEWORK_DIR" && \
          OPENAI_API_BASE="$PROXY/v1" OPENAI_API_KEY=local-proxy \
          LONGRUN_AIDER_MODEL="openai/$MODEL" \
          PYTHONPATH=. "$PYTHON" -m longrun.cli run \
              --drivers "$DRIVER" --tasks "$TASK" --repeats 1 --model "$MODEL" \
              --timeout-minutes "${FREE_LLM_CANARY_TIMEOUT_MINUTES:-35}" ) \
          >"$OUT/canary.log" 2>&1 || rc=$?

        run_dir="$(ls -d "$LONGRUN_DIR"/*/ 2>/dev/null | sort | tail -n1)"
        result="$(find "${run_dir:-/nonexistent}" -name result.json 2>/dev/null | head -n1)"
        if [ "$rc" -ne 0 ] || [ -z "$result" ] || [ "$run_dir" = "$before" ]; then
            status CANARY harness_error; HARNESS_ERROR=1
            say "**Canary failed to run** — no result was produced for $DRIVER × $TASK (exit $rc)."
            say '```'; tail -n 25 "$OUT/canary.log" >>"$OUT/summary.md"; say '```'
        else
            cp "$result" "$OUT/canary_result.json"
            # `.status` is the process outcome (aider exited 0 -> "pass" even with no
            # edit); the task verdict is the hidden acceptance suite: extra.score.passed.
            st="$(jq -r '.status' "$result")"
            # (jq: `false // null` is null, so test for the key instead of using //)
            scored="$(jq -r 'if ((.extra.score | type) == "object") and (.extra.score | has("passed")) then (.extra.score.passed | tostring) else "none" end' "$result")"
            wall="$(jq -r '.wall_seconds // 0' "$result" | cut -d. -f1)"
            touched="$(jq -r '.extra.diff_stats.files_touched // 0' "$result")"
            api_errors="$(grep -rlE 'API Error|Connection error|model_not_found|invalid_request_error|Unauthorized|rate limit exceeded' "$run_dir" 2>/dev/null | wc -l)"
            case "$scored:$st" in
                true:*)   status CANARY passed ;;
                *:error)  status CANARY harness_error; HARNESS_ERROR=1 ;;     # never launched / prepare failed
                none:*)   status CANARY harness_error; HARNESS_ERROR=1 ;;     # not scored at all
                *:*)
                    if [ "$api_errors" -gt 0 ]; then
                        status CANARY harness_error; HARNESS_ERROR=1        # the provider failed mid-run
                    elif [ "$st" = "timeout" ]; then
                        status CANARY task_timeout
                    else
                        status CANARY task_fail                              # ran to the end, acceptance not met
                    fi ;;
            esac
            verdict="$(tail -n1 "$OUT/status.env" | cut -d= -f2)"
            case "$verdict" in
                passed)          icon="✅ passed" ;;
                task_*)          icon="⚠️ $verdict" ;;
                harness_error)   icon="❌ harness_error" ;;
                *)               icon="$verdict" ;;
            esac
            say "**Canary: $icon** — \`$DRIVER\` × \`$TASK\` on \`$MODEL\`: acceptance $( [ "$scored" = "true" ] && echo "met" || echo "not met" ), $touched file(s) touched, ${wall}s$( [ "$api_errors" -gt 0 ] && echo ", API errors in the transcript" )."
        fi
    fi
fi

# ---------------------------------------------------------------- wrap-up
curl -s --max-time 5 "$PROXY/stats" >"$OUT/proxy_stats.json" 2>/dev/null
if [ -s "$OUT/proxy_stats.json" ]; then
    say "Proxy: $(jq -r '.requests' "$OUT/proxy_stats.json") request(s) upstream, $(jq -r '.rate_limited' "$OUT/proxy_stats.json") rate-limited and retried, $(jq -r '.waited_seconds // 0 | floor' "$OUT/proxy_stats.json")s spent waiting; statuses $(jq -c '.status_counts' "$OUT/proxy_stats.json")."
fi
echo
cat "$OUT/status.env"
exit "$HARNESS_ERROR"
