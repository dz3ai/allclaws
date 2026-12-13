#!/usr/bin/env python3
"""Validate architecture/platform_comparison.md (EN + ZH) against the submodule pins.

Born from the 2026-12-13 audit: the report had drifted from the pins (wrong
counts, missing matrix rows, stale versions and entry paths). This script
asserts the invariants so the next pin update cannot silently drift again.

Checks
  1. Count consistency — title / header note / overview / Part headers /
     footer must all agree on 30 platforms (10 claw + 16 external + 3 CLI
     + 1 personal AI harness) in EN and ZH.
  2. Platform sections — exactly 30 `## <Platform>` sections, same set in
     EN and ZH.
  3. Matrices — Language / MCP / Pattern / Deployment / Full tables must
     cover exactly the 30 platform names.
  4. Entry paths — per-platform claimed paths must exist in the submodule
     checkouts.
  5. Version claims — versions stated in the report must equal the version
     strings found in the pins.

Usage
  python3 scripts/validate_platform_comparison.py [--root PATH] [--lang en|zh|both]

Exit code 0 = all good; 1 = failures (printed to stdout).

When a check fails after a pin bump, update platform_comparison.md (EN + ZH)
— do not weaken the assertion.
"""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
from pathlib import Path

EXPECTED_TOTAL = 30
EXPECTED_PARTS = {"claw": 10, "external": 16, "cli": 3, "harness": 1}

# ---------------------------------------------------------------------------
# 4. Entry paths claimed by the report (must exist inside the submodule pin)
# ---------------------------------------------------------------------------
# Base checkout dir per platform (defaults to the platform name at the repo root;
# nested submodules are mapped explicitly).
PLATFORM_DIRS: dict[str, str] = {
    "dify": "coding-agents/external-frameworks/dify",
    "openworker": "coding-agents/external-frameworks/openworker",
    "qwen-agent": "coding-agents/external-frameworks/qwen-agent",
    "aider": "coding-agents/cli-agents/aider",
    "copilot-cli": "coding-agents/cli-agents/copilot-cli",
    "codex": "coding-agents/cli-agents/codex",
}

ENTRY_PATHS: dict[str, list[str]] = {
    "openclaw": ["src/cli", "src/infra", "src/media", "src/mcp",
                 "src/channels", "extensions/telegram"],
    "clawteam": ["clawteam/__main__.py", "clawteam/mcp"],
    "goclaw": ["main.go", "internal/scheduler"],
    "ironclaw": ["crates/app/ironclaw_cli/src/main.rs", "crates/Architecture.md",
                 "crates/lanes/ironclaw_wasm", "crates/lanes/ironclaw_mcp"],
    "nanoclaw": ["src/index.ts", "src/channels/channel-registry.ts",
                 "container/agent-runner", "docs/v1-to-v2-changes.md"],
    "nanobot": ["nanobot/__main__.py", "nanobot/channels"],
    "zeroclaw": ["src/main.rs", "crates/zeroclaw-channels", "apps/zerocode"],
    "hiclaw": ["manager/src/agentteams_manager", "agentteams-controller"],
    "hermes-agent": ["pyproject.toml", "agent/context_compressor.py"],
    "claw-ai-lab": ["start.sh"],
    "agentscope": ["src/agentscope/agent/__init__.py", "src/agentscope/app"],
    "dify": ["api", "web", "docker", "dify-agent", "dify-agent-runtime"],
    "openworker": ["coworker", "surfaces/gui", "stt"],
    "qwen-agent": ["qwen_agent/multi_agent_hub.py", "qwen_agent/agents"],
    "eliza": ["packages", "plugins/plugin-mcp"],
    "agent-zero": ["agent.py", "run_ui.py", "agents"],
    "praisonai": ["src/praisonai-mcp", "ARCHITECTURE.md"],
    "rocketride-server": ["packages/server/CMakeLists.txt", "packages/client-mcp"],
    "browser-use": ["browser_use/agent", "browser_use/dom"],
    "aider": ["aider/repomap.py"],
    "copilot-cli": ["changelog.md", "install.sh"],
    "codex": ["codex-rs/core", "codex-rs/codex-mcp", "codex-rs/rmcp-client"],
    "openhuman": ["crates/openhuman-core", "crates/openhuman-app",
                  "crates/openhuman-cli"],
}

# ---------------------------------------------------------------------------
# 5. Version claims: (relative path, regex with one capture group or None for
#    a substring check, expected value). Keep these in sync with the report.
# ---------------------------------------------------------------------------
VERSIONS: dict[str, tuple[str, str, str, bool]] = {
    # platform: (path, pattern, expected, is_regex)
    "eliza": ("eliza/package.json", r'"version":\s*"([^"]+)"', "2.0.4", True),
    "praisonai": ("praisonai/src/praisonai/praisonai/version.py",
                  r'__version__\s*=\s*"([^"]+)"', "4.7.15", True),
    "openworker": ("coding-agents/external-frameworks/openworker/pyproject.toml",
                   r'^version\s*=\s*"([^"]+)"', "0.3.4", True),
    "dify": ("coding-agents/external-frameworks/dify/api/pyproject.toml",
             r'^version\s*=\s*"([^"]+)"', "1.17.1", True),
    "rocketride-server": ("rocketride-server/packages/client-mcp/pyproject.toml",
                          r'^version\s*=\s*"([^"]+)"', "1.5.0", True),
    "openhuman": ("openhuman/Cargo.toml", r'^version\s*=\s*"([^"]+)"',
                  "0.63.31", True),
    "copilot-cli": ("coding-agents/cli-agents/copilot-cli/changelog.md",
                    r'^## (\d+\.\d+\.\d+)', "1.0.98", True),
}

# Section heading keys per language: (matrix heading, end marker)
MATRIX_HEADINGS = {
    "en": {
        "lang": "### Language & Field Matrix",
        "mcp": "### MCP Adoption Matrix",
        "pattern": "### Architecture Pattern Matrix",
        "deploy": "### Deployment & Database Matrix",
        "full": "### Full 30-Platform Comparison Table",
        "end": "## Historical Appendix",
    },
    "zh": {
        "lang": "### 语言与领域矩阵",
        "mcp": "### MCP 采用矩阵",
        "pattern": "### 架构模式矩阵",
        "deploy": "### 部署与数据库矩阵",
        "full": "### 完整 30 平台比较表",
        "end": "## 历史附录",
    },
}

NON_PLATFORM_HEADERS = re.compile(
    r"^## (Part \d|Overview|Taxonomy|Key Cross-Cutting|Historical Appendix|"
    r"See Also|Cross-Platform|第[一二三四五]部分|概述|分类|关键|历史附录|另见|"
    r"参见|跨平台)", re.I)


def fail(counter: list[str], msg: str) -> None:
    counter.append(msg)


def platform_sections(text: str) -> list[str]:
    names = []
    for m in re.finditer(r"^## (.+)$", text, re.M):
        name = m.group(1).strip()
        if NON_PLATFORM_HEADERS.match(m.group(0)):
            continue
        names.append(name)
    return names


def table_rows(block: str, header_prefix: str) -> list[str]:
    """First-cell values of data rows (skips header/separator)."""
    rows = []
    for line in block.splitlines():
        if not line.startswith("|"):
            continue
        if line.startswith(header_prefix) or re.match(r"^\|[-: |]+\|$", line):
            continue
        rows.append(line.split("|")[1].strip())
    return rows


def check_counts(text: str, lang: str, errors: list[str]) -> None:
    if lang == "en":
        patterns = {
            "title": r"# Unified Platform Comparison: All (\d+) AI Agent Platforms",
            "header note": r"all (\d+) Tier-1 platforms tracked by AllClaws",
            "overview": r"comparison of all (\d+) AI agent platforms",
            "footer": r"Platforms tracked: (\d+) \(",
        }
        part_re = re.compile(r"^## Part \d: .+\((\d+) Platform", re.M)
    else:
        patterns = {
            "title": r"# 统一平台比较：全部 (\d+) 个 AI 代理平台",
            "header note": r"全部 (\d+) 个 Tier-1 平台",
            "overview": r"跟踪的全部 (\d+) 个 AI 代理平台",
            "footer": r"跟踪平台：(\d+) 个",
        }
        part_re = re.compile(r"^## 第[一二三四五]部分[：:].*?（(\d+) 个平台）", re.M)

    for label, pat in patterns.items():
        m = re.search(pat, text)
        if not m:
            fail(errors, f"[{lang}] count ({label}): pattern not found — {pat}")
            continue
        if int(m.group(1)) != EXPECTED_TOTAL:
            fail(errors, f"[{lang}] count ({label}): says {m.group(1)}, expected {EXPECTED_TOTAL}")

    parts = [int(x) for x in part_re.findall(text)]
    if sum(parts) != EXPECTED_TOTAL:
        fail(errors, f"[{lang}] Part headers sum to {sum(parts)} ({parts}), expected {EXPECTED_TOTAL}")


def check_matrices(text: str, lang: str, sections: list[str],
                   errors: list[str]) -> None:
    h = MATRIX_HEADINGS[lang]
    order = ["lang", "mcp", "pattern", "deploy", "full"]
    for i, key in enumerate(order):
        start_marker = h[key]
        end_marker = h[order[i + 1]] if i + 1 < len(order) else h["end"]
        s = text.find(start_marker)
        e = text.find(end_marker, s) if s != -1 else -1
        if s == -1 or e == -1:
            fail(errors, f"[{lang}] matrix heading not found: {start_marker}")
            continue
        block = text[s:e]
        names = set(sections)
        if key in ("lang", "deploy", "full"):
            got = set(table_rows(block, "| Platform") if lang == "en"
                      else table_rows(block, "| 平台"))
            missing = names - got
            extra = got - names
            if missing:
                fail(errors, f"[{lang}] {start_marker} missing rows: {sorted(missing)}")
            if extra:
                fail(errors, f"[{lang}] {start_marker} unexpected rows: {sorted(extra)}")
        else:  # mcp / pattern matrices list names inside cells
            for name in names:
                if name not in block:
                    fail(errors, f"[{lang}] {start_marker} does not mention: {name}")


def check_sections_parity(en_sections: list[str], zh_sections: list[str],
                          errors: list[str]) -> None:
    if len(en_sections) != EXPECTED_TOTAL:
        fail(errors, f"[en] platform sections: found {len(en_sections)}, expected {EXPECTED_TOTAL}: {en_sections}")
    if len(zh_sections) != EXPECTED_TOTAL:
        fail(errors, f"[zh] platform sections: found {len(zh_sections)}, expected {EXPECTED_TOTAL}: {zh_sections}")
    en_set, zh_set = set(en_sections), set(zh_sections)
    if en_set != zh_set:
        fail(errors, f"section mismatch EN vs ZH: only-EN={sorted(en_set - zh_set)} only-ZH={sorted(zh_set - en_set)}")


def check_entry_paths(root: Path, errors: list[str]) -> None:
    for platform, paths in ENTRY_PATHS.items():
        base = root / PLATFORM_DIRS.get(platform, platform)
        if not base.is_dir():
            fail(errors, f"[paths] submodule dir missing: {base.name}/ ({base})")
            continue
        for rel in paths:
            if not (base / rel).exists():
                fail(errors, f"[paths] {platform}: claimed path missing: {rel}")


def check_versions(root: Path, errors: list[str]) -> None:
    for platform, (rel, pattern, expected, is_regex) in VERSIONS.items():
        path = root / rel
        if not path.exists():
            fail(errors, f"[versions] {platform}: file missing: {rel}")
            continue
        content = path.read_text(errors="replace")
        if is_regex:
            m = re.search(pattern, content, re.M)
            actual = m.group(1) if m else None
        else:
            actual = pattern if pattern in content else None
        if actual != expected:
            fail(errors, f"[versions] {platform}: pin has {actual!r}, report claims {expected!r} "
                         f"(update platform_comparison.md EN+ZH or the expectation in this script)")


def check_agent_zero_tag(root: Path, errors: list[str]) -> None:
    try:
        tag = subprocess.run(
            ["git", "-C", str(root / "agent-zero"), "describe", "--tags",
             "--exact-match", "HEAD"],
            capture_output=True, text=True, timeout=30,
        ).stdout.strip()
    except (subprocess.TimeoutExpired, OSError):
        return  # git unavailable — skip silently
    if tag and tag != "v2.14":
        fail(errors, f"[versions] agent-zero: pin tag is {tag!r}, report claims 'v2.14'")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--root", default=Path(__file__).resolve().parent.parent,
                    type=Path)
    ap.add_argument("--lang", choices=["en", "zh", "both"], default="both")
    args = ap.parse_args()

    root: Path = args.root
    report = root / "architecture" / "platform_comparison.md"
    report_zh = root / "architecture" / "platform_comparison.zh-CN.md"

    errors: list[str] = []
    en_text = report.read_text(errors="replace")
    en_sections = platform_sections(en_text)
    check_counts(en_text, "en", errors)
    check_matrices(en_text, "en", en_sections, errors)

    zh_sections: list[str] = []
    if args.lang in ("zh", "both"):
        zh_text = report_zh.read_text(errors="replace")
        zh_sections = platform_sections(zh_text)
        check_counts(zh_text, "zh", errors)
        check_matrices(zh_text, "zh", zh_sections, errors)
        check_sections_parity(en_sections, zh_sections, errors)

    check_entry_paths(root, errors)
    check_versions(root, errors)
    check_agent_zero_tag(root, errors)

    if errors:
        print(f"FAIL — {len(errors)} problem(s):\n")
        for e in errors:
            print(f"  - {e}")
        return 1
    print(f"OK — platform_comparison ({args.lang}) consistent with the pins: "
          f"{EXPECTED_TOTAL} sections, matrices complete, "
          f"{len(ENTRY_PATHS)} entry-path sets + {len(VERSIONS)} version claims verified.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
