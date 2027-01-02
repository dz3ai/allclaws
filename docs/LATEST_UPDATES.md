# Latest Updates: Personal AI Agent Ecosystem (through December 2026)

English | **[中文](LATEST_UPDATES.zh-CN.md)**

> Tracking major changes across 9 claw ecosystem platforms, 15 external frameworks, 5 CLI coding agents, and 1 personal AI harness platform — 30 Tier-1 platforms after the Q1 2027 governance review and opencode's same-day off-cycle admission (OpenFang archived §5.0; ClawTeam demoted to Tier 2), following the Q4 2026 review and pi's 2026-12-19 admission (archived and demoted platforms are listed in the historical appendix of [platform_comparison.md](../architecture/platform_comparison.md)). December mid-month and November 2026 platform movement and benchmark findings come first, followed by the standing per-platform reference — corrected in the December 13, 2026 audit (openhuman reclassification, copilot-cli/codex claims, MCP table) and previously unchanged since the August 20, 2026 revision.

---
## 2026-12

**2027-01-02 — opencode admitted as Tier-1 platform #32 (off-cycle, user-directed).** The owner's daily-driver trio is pi, dsh and opencode; pi was already tracked, dsh entered Tier 2 earlier today, and opencode was never tracked — so the catalog ran an off-cycle admission rather than waiting for Q2. Form check passed: client-server coding agent (TUI + CLI + server, provider-agnostic, npm `@opencode/cli`) is the same product class as pi/codex. Upstream: **anomalyco/opencode** (sst/opencode redirects — the org-rename pattern that hid OpenHands from the Q4 sweep), ~238.9K★, MIT, created 2025-04-30, pushed daily, v2.7.0 (2026-12-29) plus a parallel `cli-rs` Rust-CLI preview train. Submodule pinned **v2.7.0 (`0bca64a0`)** at `coding-agents/cli-agents/opencode`, branch `dev`; benchmark driver deferred. Weekly tracker: pi and opencode added to `AGENT_PROJECTS` (6 → 8 git projects), dsh covered by a new API-tracked section. CLI Coding Agents now **5**; Tier 1: 29 → **30/35**.

**2027-01-02 — Q1 2027 governance review executed.** Upstream sweep of 42 repos via the GitHub API (staleness = last substantive commit on the tracked line; docs-only commits don't count). Rulings: **OpenFang archived** (§5.0 — upstream repository archived, final v0.6.9; docs-backed, config/benchmark entries removed); **ClawTeam demoted to Tier 2** (no code since v0.3.0+openclaw2, 2026-07-03; cited by 10 reports so the MetaGPT demotion path applies — weekly tracker 7 → 6 projects); **dsh, ChatDev, Mem0, LangBot admitted to Tier 2** (harness ecosystems 7 → 8 counted; Letta dropped — Mem0 chosen as the single memory representative); **OpenHands dropped** (the repo pivoted to "Agent Canvas", a §8 fleet-manager lane — the Dec-16 scan's runtime description no longer matched upstream; form check failed at execution). Holds: Claw-AI-Lab (not stale — the live line is `main`, substantive merge 2026-12-09; branch map fixed preview-v1.1.0 → `main`), IronClaw (pre-stale: `main` frozen 2026-09-10, last release ironclaw-v1.4.1 2026-09-29 — crosses the 4-month bar ~2027-01-10), aider, Qwen-Agent, Heracles (cycle 2), Frona (cycle 2, still BSL 1.1). Tier 1: 31 → **29/35**. Details: [governance.md](governance.md) Change Log.

**2026-12-19 — pi admitted as Tier-1 platform #31** (governance §7 ruling executed). Form check passed: product-shaped surface (one-command installer, interactive TUI, print/JSON automation, RPC, TypeScript SDK) clears the harness-only bar. Submodule added at `coding-agents/cli-agents/pi`, pinned to v1.10.0 (2026-12-11); upstream at ~127.7K★, MIT, pushed daily. MCP adapter via `packages/mcp`. Benchmark driver deferred until one exists. Harness ecosystem count holds at 7 (omnigent in on 12-15, pi graduated). Entries: [platform_comparison.md §pi](../architecture/platform_comparison.md), CLI Coding Agents now (4); harness lineage retained in [agent_harnesses.md §Pi](../architecture/agent_harnesses.md).

_Updated on 2026-12-13_ (mid-month run Dec 1 → Dec 12 + the Dec-13 bridge window)

**Coverage.** Mid-month run of the submodule tracker across the 7 tracked projects ([weekly digest](reports/weekly/2026-12-12-submodule-weekly.md), per-project reports `reports/<project>_2026-12.md`), plus the short bridge-window run ([weekly digest](reports/weekly/2026-12-13-submodule-weekly.md)). A Dec 13→19 refresh regenerated the per-project reports in place — openclaw (i18n refresh, gateway-restart and knowledge-index fixes), nanobot (model/context-fitted output budgets), zeroclaw (coding-CLI argument-boundary tests, A2A peer persistence), goclaw (Codex image-generation usage reporting, Ollama stream handling); no separate weekly digest was generated for that refresh. MaxClaw left the tracked set after the Q4 governance review. The Chinese version of this page is synced for this section.

**Key Findings:**

- **OpenClaw** — 4,895 commits (~408/day, 139 contributors) and **12 stable tags in 12 days**: `v2026.12.1` → `.10` (+ `.6-1`), about one per day through Dec 12, plus an October-line backport `v2026.10.35` and betas `v2026.12.9-beta.1`–`.3`, `v2026.12.12-beta.1`. The recommended ChatGPT model moved to **GPT-6.3 Astra**, with Astra Persistent reasoning across runtimes; the security-audit stream matured (self-suppression warnings, dangerous HTTP tool aliases flagged, loopback binds classified); iOS/sidebar work targeted large conversation lists. Notable reversal: `test` commits fell 761 → 185 while `fix` rose 2,754 → 3,638. Post-window note (12-13): main's pace continued with a bulk housekeeping campaign — `refactor(<channel>)` comment-stripping micro-PRs — inflating daily counts without a matching feature burst.
- **NanoBot** — 260 commits and **`v0.5.0`** (Dec 7), the first minor since `v0.4.2`: a WebUI redesign wave (liquid glass, Git-History Trajectory reasoning shell, project-grouped active chats, conversation search), **GPT-6.3 Astra reasoning** in the OpenAI and Codex providers, ACP stdio clients, agent-managed session-local triggers, Russian i18n.
- **ZeroClaw** — 260 commits, no tag: install-integrity fixes (SHA256SUMS anchored to exact asset filenames), `glob_search` allowed-root gating extended to `~/` and drive letters, OIDC refresh grants handed off at device enrollment, built-in skills gated behind runtime profiles, Sofya opt-in web search.
- **NanoClaw** — 11 commits, quiet: **CVE-2026-137199** fixed via cross-spawn 7.0.6 → 7.1.2, and **Codex 0.177.1 pinned so ChatGPT logins can use GPT-6.3 Astra** (up from 0.169.0/GPT-6.2).
- **GoClaw** — resumed after 12 days of silence: 71 commits on `dev` and **62 betas** (`v3.15.0-beta.251` → `.312`), topped by a security-hardening sweep (cloud-metadata-address blocking, provider/STT/Slack/TTS secret masking, Authorization-header redaction, ACP workspace-boundary symlink resolution, tenant-admin gates) and heavy provider churn (gemini-2.0-flash defaults retired, MiniMax M4/H3, DashScope video/TTS).
- **IronClaw / ClawTeam** — dormant; no commits this window.

---

## 2026-11

_Updated on 2026-12-01_

**Coverage.** Platform movement comes from the three submodule tracker runs of the month — **Nov 2 → Nov 13** ([report](reports/weekly/2026-11-13-submodule-weekly.md)), **Nov 13 → Nov 20** ([report](reports/weekly/2026-11-20-submodule-weekly.md)) and **Nov 20 → Dec 1** ([report](reports/weekly/2026-12-01-submodule-weekly.md)) — across the 8 tracked projects. The Chinese version of this page is refreshed in step with this revision.

**Key Findings:**

- **OpenClaw** — about 11,000 commits across the three windows (4,019 + 2,353 + 4,648), with the daily rate rising to 422 in the last one, and **27 version tags in November** (28 in all of October) plus one more on Dec 1. The **Nov 2 → 13 window** carried 7 that its digest missed — `v2026.10.10`, `v2026.11.5-beta.1`, `v2026.11.1` → `.3`, `v2026.11.5-beta.2` and a `v2026.9.37` backport to the September line — because they only arrived with later `--tags` fetches; the **Nov 13–20 week** 7 (`v2026.11.4`, `.5`, `.6`, `v2026.11.5-beta.3`/`beta.4`, a `v2026.10.33` backport, `v2026.11.10-beta.1`); the **Nov 20 → Dec 1 window** 14, 13 of them in November: seven stable patches `v2026.11.7` → `.13` in nine days, `v2026.11.10-beta.2`/`.3`, the `v2026.10.34` backport, and the December train's `v2026.12.1-beta.1` → `.4`. `v2026.11.10` (Nov 25) is the feature release — Deep Research, Knowledge and Browser handoff — with 7,671 PRs and 349 contributors per its changelog; `v2026.11.6` carried 386 PRs and 157. None of the tags checked sits on `main`, which spent the window on an iOS app sprint, Google AI Ultra and Codex-credit sign-in, and a fivefold week-over-week rise in `test` commits. Earlier themes hold: turns surviving Gateway restarts, lower startup memory, credential redaction and SecretRef preservation, ChatGPT/GPT-6.2 alignment.
- **NanoBot** — `v0.4.1` (Nov 6), then 100+ commits and `v0.4.2` (Nov 21): a breaking refactor that retires the global shared session, subagent performance work, malformed hostnames rejected before DNS resolution, a WebUI session-management redesign, and — on Dec 1 — **new profiles restricted to their workspace by default**.
- **ZeroClaw** — major `v0.9.0` (Nov 11, first since `v0.8.7` on Oct 27) with pairing-free OIDC login and a docs-book rewrite, then a hardening sweep: six RustSec advisory patches, MCP SSE endpoints confined to the server origin, read access required before uploads and edits, fail-closed SOP decisions. Nov 20 → Dec 1 brought 248 commits and no tag: OIDC refresh grants sealed in a certificate ledger, four breaking removals (`gemini_cli` retired, IRC and Twitch moved to registry plugins, root modules deleted), `file_read` glob filtering, and a Codex device-code login.
- **NanoClaw** — `v2026.11.0` from `beta.1` (Nov 9) through `rc.3` (Nov 19) to **final on Nov 20**, then post-release maintenance. Pins **Codex 0.169.0** so ChatGPT logins can use GPT-6.2.
- **GoClaw** — nine betas (`v3.15.0-beta.242` → `.250`) through Nov 19: Mattermost channel, Anthropic context-window mapping, Codex streamed tool-call ordering, provider usage accounting, cron overlap prevention. No commits on `dev` after Nov 19.
- **IronClaw** — no commits all month; MaxClaw archived 2026-12-03 (governance §5). **ClawTeam** — documentation only (17 README commits across the month, adding a Bilibili link and an AI creator contest note).

### Benchmark research: protocol sensitivity is a model property

Two experiments this month changed how the test platform ranks harnesses.

**Two-tier comparison (Nov 18).** The same four drivers — hermes, aider, kimi_code, reasonix — ran five tasks against the local `qwen36-35b-mtp` and the cloud `glm-5.3`: 80 runs. On the local model the `refactor-multi` structural check ("this formula may appear at most once across the repo") failed for all four drivers (0/8). On glm-5.3, hermes passed it 2/2 and reasonix 1/2, while kimi_code and aider still failed both repeats. Aider moved the other way on `legacy-migrate`: 2/2 local, 0/2 cloud. The report's reading: for the drivers that kept failing, the limit was how the harness conveys the constraint to the model, not raw model capability.

**Protocol decomposition (Nov 21–23).** A source-level pass over all 29 tracked repositories classified each harness by how it drives the model — **17 native function-calling, 1 pure text (aider), 5 hybrid, 4 frameworks, 2 riding a host or not inspectable** ([taxonomy report](reports/harness-function-calling-taxonomy.md)). Two grids on `qwen3-coder-30b` then tested the classification; the 7-harness one:

| harness | protocol | passes (of 10) |
|---|---|---:|
| reasonix | native | 6 |
| hermes | native | 6 |
| nanobot | native | 6 |
| openclaw | native | 6 |
| goclaw | native | 3 |
| aider | text | 0 |
| kimi_code | native | 0 |

Native harnesses scored 27/50, aider 0/10 and kimi_code 0/10. On the 35B generalist the four original drivers had all scored 8/10 regardless of protocol, so sensitivity to the protocol is a property of the coder model, not of the harness. The report keeps two things open: kimi_code is native by source yet has passed nothing across two grids, and the task ranking reshuffles with the model — `legacy-migrate` fell from 8/8 on the 35B to 1/14, while `refactor-multi` rose from 0/8 to 3/14.

Sources: [Nov 18 post](/allclaws/blog/2026/11/18/the-model-harness-interaction/) · [Nov 23 post](/allclaws/blog/2026/11/23/protocol-split-function-calling/) · [taxonomy report](reports/harness-function-calling-taxonomy.md).

### Test platform changes

- **Two-tier long-run grid** — a cloud tier (glm-5.3) was added beside the local tier ([Nov 14 post](/allclaws/blog/2026/11/14/test-platform-first-cohort-closed/)).
- **Local tier moved to the fleet router** (Nov 20) — `LOCAL_MODEL_BASE` in `test_framework/longrun/local_model.env` now points at `http://192.168.3.26:8000/v1`.
- **Three more drivers** (Nov 22) — nanobot, goclaw and openclaw joined the driver set, which brought the Nov 23 grid to 7 harnesses.
- Task verification was made self-contained and path-portable, and scratch worktrees are now created outside the repo by default.

---
## Cross-Cutting Themes

April-May 2026 revealed four defining trends shaping the ecosystem:

1. **The MCP Debate Intensified** — Model Context Protocol gained enterprise adoption (IronClaw, GoClaw, ZeroClaw) but faced resistance from local-first agents (NanoClaw) over 20-30% token overhead
2. **"Self-Improving" Claims Under Scrutiny** — Hermes-Agent source code analysis revealed procedural memory ≠ autonomous learning; distinction now widely recognized
3. **Enterprise vs 1PC Fork** — Clear divergence between enterprise-automation (governance, cloud, MCP) and personal-force-multiplier (speed, local, CLI) paradigms
4. **External Framework Recognition** — SmolAgents, LangGraph, CrewAI, AutoGen, Swarms, OpenAgents, OpenFang, AgentScope, Eliza, Agent Zero, PraisonAI, Rocketride added for ecosystem comparison
5. **Agent Harnesses Category Added** — UltraWorkers toolchain (claw-code, oh-my-codex, clawhip, oh-my-openagent) recognized as distinct infrastructure layer
6. **CLI Coding Agents Added** — aider (~68K stars, git-aware AI pair programming), copilot-cli (GitHub Copilot terminal agent), reasonix (DeepSeek-native coding agent, ~11.3K stars) added as new category
7. **Human Digital Twin Added** — openhuman (Rust, 人类数字孪生) added as academic/research platform
8. **MoonshotAI Platforms Added** — kimi-cli (Python, CLI coding agent, ~8.8K stars, ACP support) and kimi-code (TypeScript, next-gen agent framework, ~1.4K stars, MCP + plugin architecture) added
9. **AgentScope Added** — AgentScope (Python, Alibaba DAMO Academy, ~25.8K stars) added as 9th external framework; distributed multi-agent collaboration with message hub and pipeline workflows
10. **Eliza Added** — Eliza (TypeScript, eliza-os, MIT) added as 10th external framework; multi-platform AI agent framework with plugin architecture
11. **Agent Zero Added** — Agent Zero (Python, frdel, MIT) added as 11th external framework; autonomous AI agent framework with tool-use capabilities
12. **PraisonAI Added** — PraisonAI (Python, MervinPraison, MIT) added as 12th external framework; multi-agent LLM framework with low-code workflow builder
13. **Rocketride Added** — Rocketride (TypeScript, nearai, MIT) added as 13th external framework; near.ai agent server for autonomous task execution
14. **browser-use Added (August 2026)** — browser-use (Python, MIT, ~110K stars) added as 18th external framework and platform #35; first computer-use (browser) representative per governance Q4-7 ruling. Chromium CDP agent loop, typed action schemas, ships as MCP server
15. **Harness Ecosystems Expanded (August 2026)** — DeepSeek Harness (dsh, first-party frontier-vendor harness on Cordis plugin-tree composition) and Pi (Earendil Works, self-extensible harness) added as harness ecosystems #6-7; Pi Tier 2, dsh Tier 3 until 1.0

**November 2026 additions:**

16. **Release cadence went multi-track** — OpenClaw maintained its October backport line, the 11.x stable line and the 12.1 beta train at once, with seven stable patches in the last nine days of the month ([Nov 20 post](/allclaws/blog/2026/11/20/weekly-highlights-release-train-week/), [Dec 1 report](reports/weekly/2026-12-01-submodule-weekly.md)).
17. **Protocol sensitivity is a model property** — a harness ranking only holds for the (model × harness × task) cell it was measured in; see the benchmark research above.
18. **One upstream release wave, many ripples** — OpenClaw refreshed ChatGPT model lists and GPT-6.2 cache tests while NanoClaw pinned Codex 0.169.0 for ChatGPT logins.
19. **Confinement work** — ZeroClaw confined MCP SSE endpoints to the server origin and made SOP decisions fail closed; OpenClaw redacted inline credentials and preserved SecretRef-backed keys.
20. **Local test tier behind a fleet router** — the long-run benchmark's local tier now reaches its models through one router endpoint instead of per-model ports.
21. **Safe by default** — NanoBot restricts new profiles to their workspace, ZeroClaw adds `file_read` glob filtering and a Slack action allowlist, OpenClaw masks credentials in debug captures; the safe state became the default rather than an option ([Dec 1 report](reports/weekly/2026-12-01-submodule-weekly.md)).
22. **Release tags off `main`** — none of OpenClaw's November tags checked is an ancestor of `main`; releases are cut on a separate line with unsquashed history, so `main`'s log is not a release's contents.

---

## Research Milestones (H2 2026)

Completed research beyond platform tracking — full roadmap status in [ROADMAP.md](ROADMAP.md) (13 of 13 items done):

- [x] MCP ecosystem deep-dive (5 phases) — [reports/mcp-deep-dive-phase4-5-synthesis.md](reports/mcp-deep-dive-phase4-5-synthesis.md)
- [x] Enterprise governance framework analysis — [reports/enterprise-governance-analysis.md](reports/enterprise-governance-analysis.md)
- [x] 1PC (one-person company) case studies — [reports/1pc-case-studies-2026.md](reports/1pc-case-studies-2026.md)
- [x] Agent failure mode taxonomy (13 failure modes across 35 platforms) — [reports/failure-mode-taxonomy-2026.md](reports/failure-mode-taxonomy-2026.md)
- [x] China AI agent ecosystem deep-dive (14 projects, 350K+ combined stars) — [reports/china-agent-ecosystem-2026.md](reports/china-agent-ecosystem-2026.md)
- [x] Harness engineering comparison — [reports/harness-engineering-comparison.md](reports/harness-engineering-comparison.md)
- [x] Protocol wars analysis (Q4-5) — MCP/ACP/A2A layering, not war — [reports/protocol-wars-2026.md](reports/protocol-wars-2026.md)
- [x] Platform governance & quality thresholds (Q4-6) — three-tier tracking model, Tier-1 cap of 35 — [governance.md](governance.md)
- [x] Category coverage gap-closure (Q4-7) — 6 candidates evaluated, browser-use admitted as #35 (first computer-use representative)
- [x] Long-running agent benchmarks (Q4-4) — ✅ completed Oct 8: 30 runs, 6 platforms × 4 scenarios, fatigue protocol operational, ~$0.40 spend, weekly CI merged — [long-running-benchmarks-2026.md](reports/long-running-benchmarks-2026.md)

**Additional November research (not on the H2 roadmap):**

- [x] **Harness function-calling taxonomy** — all 29 tracked repositories classified by drive protocol (17 native, 1 text, 5 hybrid, 4 framework, 2 host-ridden or not inspectable) — [harness-function-calling-taxonomy.md](reports/harness-function-calling-taxonomy.md)
- [x] **Two-tier and protocol-split benchmark grids** — local 35B against cloud glm-5.3, then 7 harnesses on coder-30b; figures in the tables below, sources in the November section

## Test & Benchmark Results

**Static tests (April 12, 2026): 165 pass / 12 fail / 177 total** across 11 claw platforms.

| Platform | Language | Files | Result |
|----------|----------|-------|--------|
| Openclaw | TypeScript | 5941 .ts | 13/13 pass |
| ClawTeam | Python | 75 .py | 12/13 pass |
| GoClaw | Go | 524 .go | 11/14 pass |
| IronClaw | Rust | 287 .rs | 14/14 pass |
| Maxclaw | Go | 118 .go | 13/14 pass |
| NanoClaw | TypeScript | 61 .ts | 13/13 pass |
| Nanobot | Python | 88 .py | 10/13 pass |
| Zeroclaw | Rust | 227 .rs | 14/14 pass |
| HiClaw | Go | ~400 .go | 13/14 pass |
| Hermes-Agent | Python | ~60 .py | 11/13 pass |
| Claw-AI-Lab | Python | ~50 .py | 11/13 pass |

**Runtime benchmarks (v3.0 Python engine): 140 metrics across 26 platforms** — cold start, memory, latency, binary size, N=5 sampling with statistics. Latest numbers live in CI artifacts (`benchmark-suite.yml`, daily); methodology in [test_framework/docs/runtime_benchmark_methodology.md](../test_framework/docs/runtime_benchmark_methodology.md).

**Static repository metrics (April 12, 2026): 182 metrics across 13 platforms**

| Platform | Repo Size (KB) | Source Files | Source LOC | Dependencies | Test Files |
|----------|----------------|-------------|-----------|--------------|-----------|
| Openclaw | 193,592 | 5,760 .ts | 146,967 | 73 npm | 2,227 |
| ClawTeam | 19,728 | 75 .py | 13,407 | 16 pip | 26 |
| GoClaw | 21,848 | 501 .go | 92,815 | 149 go | 38 |
| IronClaw | 23,216 | 362 .rs | 191,946 | 51 cargo | 48 |
| Maxclaw | 18,880 | 118 .go | 30,499 | 33 go | 45 |
| NanoClaw | 19,768 | 51 .ts | 10,606 | 14 npm | 17 |
| Nanobot | 66,200 | 88 .py | 18,960 | 49 pip | 26 |
| Zeroclaw | 24,640 | 259 .rs | 161,169 | 45 cargo | 18 |
| HiClaw | ~25,000 | ~400 .go | ~35,000 | ~40 go | ~30 |
| Hermes-Agent | ~8,000 | ~60 .py | ~8,000 | ~15 pip | ~12 |
| Claw-AI-Lab | ~10,000 | ~50 .py | ~7,000 | ~25 pip | ~8 |


**Long-run benchmark grids (November 2026):**

| Grid | Model | Harnesses | Runs | Result |
|---|---|---|---|---|
| Local tier (Nov 18 post) | `qwen36-35b-mtp` | hermes, aider, kimi_code, reasonix | 40 | 32/40 — each driver 8/10; `refactor-multi` 0/8 |
| Cloud tier (Nov 18 post) | `glm-5.3` (Zhipu coding-plan) | hermes, aider, kimi_code, reasonix | 40 | 33/40 — hermes 10/10, reasonix 9/10, kimi_code 8/10, aider 6/10 |
| coder-30b, 4 harnesses (Nov 21) | `qwen3-coder-30b` | hermes, reasonix, kimi_code, aider | 40 | 13/40 — hermes 7/10, reasonix 6/10, kimi_code 0/10, aider 0/10 |
| coder-30b, 7 harnesses (Nov 23 post) | `qwen3-coder-30b` | the four above plus nanobot, openclaw, goclaw | 70 | 27/70 — reasonix, hermes, nanobot, openclaw 6/10 each; goclaw 3/10; aider and kimi_code 0/10 |
| **Local baseline re-run (2026-12-13, post-fleet-update)** | `qwen3-coder-30b` (pin unchanged) | the 7 above (reasonix FROZEN at the Nov pin) | 70 | **33/70** — native camp 33/50; aider and kimi_code still 0/20; refactor-multi 3/14 → 8/14; reasonix (frozen) best at 8/20; goclaw −1 vs Nov (gh-issue-001 rep1); kimi_code median wall 1283 s → 2700 s. Results dir is gitignored (host-only), as with all prior grids |

_Source note: the Nov 18 post's headline gives the local tier as 40/40, but its per-driver table sums to 32/40 once `refactor-multi` (0/8) is included; the table figures are shown here._
---

## Agent Harnesses & Toolchains

> **New Category:** Agent harnesses sit below agent platforms, providing execution runtime, coordination, and observability.

### UltraWorkers Toolchain

**Philosophy:** *"Humans set direction; claws perform the labor."*

#### claw-code (Rust)
- **Repository:** [ultraworkers/claw-code](https://github.com/ultraworkers/claw-code)
- **Status:** Active (~100K stars claimed)
- **Overview:** Clean-room rewrite of Claude Code agent harness architecture
- **Key Stats:** 48,599 LOC Rust, 9 crates, 40 tool specs (April 2026)
- **9-Lane Parity:** Bash validation, file-tool, TaskRegistry, team/cron, MCP lifecycle, LSP client, permission enforcement

#### oh-my-codex (Node.js)
- **Repository:** [Yeachan-Heo/oh-my-codex](https://github.com/Yeachan-Heo/oh-my-codex)
- **Role:** Workflow layer for OpenAI Codex CLI
- **Canonical Workflows:** `$deep-interview`, `$ralplan`, `$team`, `$ralph`

#### clawhip (Rust)
- **Repository:** [Yeachan-Heo/clawhip](https://github.com/Yeachan-Heo/clawhip)
- **Role:** Event and notification router (v0.3.0)
- **Key Features:** Typed event model, multi-delivery router, source extraction

#### oh-my-openagent (Node.js)
- **Repository:** [code-yeongyu/oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent)
- **Role:** Multi-agent coordination (Architect → Executor → Reviewer convergence)

**Full Analysis:** [architecture/agent_harnesses.md](../architecture/agent_harnesses.md)

---

## Non-Tracked Submodules

**18 of the 25 unique submodule-backed platforms sit outside the weekly tracker** (no tracker entry / no local remote refs): agent-zero, agentscope, browser-use, claw-ai-lab, eliza, hermes-agent, hiclaw, openhuman, praisonai, rocketride-server, plus the coding-agents checkouts (aider, codex, copilot-cli, reasonix [FROZEN pin], kimi-code, dify, openworker, qwen-agent). They get **no monthly entries** in this document, so their reference sections below can silently fossilize — the December 2026 audit found exactly that (openhuman miscategorized, copilot-cli/codex claims stale).

**Policy (since the December 2026 audit):** at each monthly run, verify pins and versions for these via the GitHub API (`git ls-remote --tags`, releases) and refresh any reference section whose version or structure changed. `scripts/validate_platform_comparison.py` guards the entry-path and version claims made in `architecture/platform_comparison.md` (EN + ZH) — run it after every submodule pin bump.

---

## OpenClaw

**TypeScript | ~340K stars | v2026.9.5 — December 2026 audit**

**Status:** Active — governed by the OpenClaw Foundation (501(c)(3); "OpenAI is a donor, not an owner")

### Architecture Evolution
- Channel plugin ecosystem expansion (WhatsApp, Discord, Teams, Matrix)
- MCP integration promoted to a core module (`src/mcp/`: channel-bridge, tools-serve, plugin-tools client)
- Native app platform growth (iOS/Android/macOS)

### New Features (April-May Highlights)
- Additional LLM provider integrations
- Enhanced streaming reliability
- Skill marketplace growth
- Webhook security improvements

### Security
- Continued CVE remediation from March disclosures
- Container execution options enhanced

---

## ZeroClaw

**Rust | ~29K stars | v0.7.5 — May 2026**

### Status: Performance Leader
- **<5MB RAM, <10ms cold start** benchmark maintained
- Most efficient runtime in ecosystem

### New Features
- MCP adapter integration (stdio/SSE)
- Enhanced session state management
- Multi-room channel improvements

---

## IronClaw

**Rust | Rapid growth | v1.0.0 — August 2026**

**Status:** Shipped 1.0 — v1.0.0 tagged 2026-07-27, hardening through August (300+ commits/month, API-verified). Tracking branch fixed: `staging` → `main` (upstream default switched; staging frozen since May)

### Architecture Evolution
- Typed e2e provider journeys (composed from typed facts)
- Notification automation with persisted auth gates
- Extension output ownership enforcement

### Historical (pre-1.0)
- Multi-tenant auth maturity, layered memory system, WASM extension ecosystem
- MCP adapter integration (non-native approach), risk-based command approval

### Security
- Continued cargo-d enforcement
- Supply chain auditing

---

## GoClaw

**Go | ~1.3K stars | lite-v3.9.1 — May 2026**

### Architecture Evolution
- Agent Teams coordination maturity
- Lane-based scheduler refinement
- MCP integration (stdio/SSE/streamable-http)

### New Features
- Knowledge graph enhancements
- OpenTelemetry export expansion
- Additional channels and providers

### Enterprise Pattern
- Multi-tenant PostgreSQL architecture
- Cloud deployment optimizations

---

## NanoClaw

**TypeScript | Active dev | Docker Partnership — March-May 2026**

### Status: MCP Skeptic
- Explicitly avoiding MCP overhead
- Container-first security model
- ~4,000 LOC core philosophy

### Position
- **MCP resistance**: Token cost concerns for local deployment
- Direct tool execution preferred
- Docker sandbox alliance continued

---

## Nanobot

**Python | ~37K stars | v0.2.0 — May 2026**

### Architecture Evolution
- Agent runtime decomposition maturity
- litellm removal completed
- HookContext standardization

### New Features
- Channel expansion (12+)
- LLM provider growth
- Token-based memory refinement

### Security
- Supply chain security focus
- Email injection protection

---

## ClawTeam-OpenClaw

**Python | ~884 stars | v0.2.x+ — May 2026**

### Multi-Agent Coordination
- Leader-worker orchestration pattern
- Per-agent session isolation
- ZeroMQ P2P transport optionality

### New Features
- Web dashboard improvements
- Team template expansion
- Plan approval workflows

---

## HiClaw

**Go + Shell | Active dev | v1.1.1 — April 2026**

**Status:** Enterprise multi-agent runtime

### Architecture: Manager-Workers Pattern
- Kubernetes-style declarative resources
- Multi-agent orchestration
- Shell-based extensibility

### Key Features
- Declarative resource definitions
- Agent lifecycle management
- Enterprise deployment focus

---

## Hermes-Agent

**Python | Research-backed | v2026.5.16 — May 2026**

**Status:** Claims Verification Complete

### What Exists
- ✅ Skill curation system
- ✅ Cross-session memory (FTS5 + LLM)
- ✅ MCP integration
- ✅ Skills Hub

### What's Missing
- ❌ Autonomous skill improvement
- ❌ RL-based learning
- ❌ Performance tracking

### Verdict
**Procedural memory ≠ autonomous learning** — "self-improving" claims overstated

---

## Claw-AI-Lab

**Python | Academic | Active dev**

**Status:** Educational research platform

### Focus
- AI agent education
- Research experimentation
- Academic collaboration

---

## CLI Coding Agents

> **New Category:** AI-powered terminal-based coding assistants that pair-program with developers directly in the CLI.

### aider

**Python | ~68K stars | v0.86.3.dev — May 2026**

**Status:** Active — Most popular AI pair programming tool

### Overview
aider is an AI pair programming tool that works in your terminal, enabling developers to pair-program with LLMs to edit code in local git repositories. It supports Claude, GPT-4, and other models.

### Key Features
- **Git-aware** — Automatically creates commits with sensible messages
- **Multi-model** — Supports Claude, GPT-4, DeepSeek, and 20+ LLMs via API or local models
- **Code-gen paradigm** — AI edits code directly in your repo
- **Whole-repo context** — Can understand entire codebase
- **Map/Architecture modes** — Cost-effective strategies for large codebases

### Architecture
- **Language:** Python
- **Entry Point:** `aider` CLI
- **Architecture Pattern:** REPL pair-programming with git integration
- **MCP Status:** None
- **Deployment:** Local (pip install)
- **LLM Support:** 20+ providers (Claude, GPT-4, DeepSeek, local via ollama)

---

### copilot-cli

**Binary distribution (source not in-repo) | GitHub-native | v1.0.98 — December 2026 audit**

**Status:** Active — GitHub's official CLI agent

### Overview
copilot-cli is GitHub's Copilot-powered terminal agent that brings AI assistance directly to the command line. The tracked repo publishes documentation and an install.sh bootstrap only (no application source). Extensibility is MCP-first (GitHub's MCP server ships by default, plus LSP); the CLI can also expose itself as an Agent Client Protocol (ACP) server via `--acp`. (An earlier note expanded ACP as "Agent Communication Protocol" — incorrect; ACP is the Agent Client Protocol.)

### Key Features
- **GitHub-native** — Deep integration with GitHub workflows
- **MCP-powered extensibility** — GitHub's MCP server ships by default; LSP support
- **ACP server mode** — Optional `copilot --acp` (Agent Client Protocol)
- **Terminal integration** — Works natively in shell environments

### Architecture
- **Language:** Binary distribution via install.sh (source not published in-repo)
- **Entry Point:** CLI
- **Architecture Pattern:** Terminal agent with MCP extensibility (+ optional ACP server mode)
- **MCP Status:** Adapter (MCP-first; ACP is an optional server mode)
- **Deployment:** Shell bootstrap (`curl … | bash`), not npm

---

### Overview
reasonix (DeepSeek-Reasonix) is a DeepSeek-native AI coding agent for the terminal. Engineered around prefix-cache stability for low token costs across long sessions, it achieves ~99.82% cache hit rates. Built with Ink (React for CLI) for its TUI.

### Key Features
- **DeepSeek R1/v4 optimized** — Purpose-built for DeepSeek's reasoning models
- **Prefix-cache invariant** — Engineered for maximum prefix-cache stability
- **SEARCH/REPLACE edits** — Focused edit strategy for precision code changes
- **99.82% cache hit rates** — Low token costs across long coding sessions
- **TUI with Ink** — React-based terminal UI
- **Monorepo (npm)** — TypeScript architecture, Node ≥ 22

### Architecture
- **Language:** TypeScript (Node ≥ 22)
- **Entry Point:** `reasonix` CLI (npm package: `reasonix`)
- **Architecture Pattern:** CLI-first terminal coding agent
- **MCP Status:** None
- **Deployment:** npm install (`npm install -g reasonix`)
- **LLM Support:** DeepSeek (R1, v4)
- **License:** MIT

---

## openhuman

**Rust | GPL-3.0 | v0.63.31 — December 2026 audit**

**Status:** Active — early beta

### Overview
openhuman (tinyhumansai) is a local-first personal AI harness: a persistent "brain" (Memory Tree + Obsidian auto-fetch), an orchestrator, and a deep researcher, shipped as a Tauri desktop app over a Rust Cargo workspace. (An earlier note described it as an academic "Human Digital Twin" simulation platform — that characterization did not match the repository and was corrected in the December 2026 audit.)

### Key Features
- **Memory-first brain** — Memory Tree + Obsidian integration, 20-minute auto-fetch
- **MCP-first integrations** — 5,000+ MCP servers, 100+ OAuth connectors, 90,000+ skills
- **tinyflows + tinyagents** — workflow automation and graph execution engines
- **Tauri desktop shell** — Linux GTK/WebKit build; CLI and TUI companions

### Architecture
- **Language:** Rust (7-crate workspace: core/app/cli/tui/embed/rpc/tinyhumans)
- **Entry Point:** openhuman-app (desktop), openhuman-cli, openhuman-tui
- **Architecture Pattern:** Desktop-native personal agent harness (MCP-first)
- **MCP Status:** Native
- **Deployment:** Desktop (Tauri) + optional Docker
- **Database:** SQLite (rusqlite; tinyflows-sqlite backend)

---

## Codex CLI

**Rust | ~86.9K stars | Apache-2.0 — May 2026**

**Status:** Active — OpenAI's official CLI coding agent

### Overview

codex is OpenAI's lightweight coding agent that runs in your terminal. Built in Rust for performance, it provides sandboxed execution for safe code operations. The highest-star CLI coding agent tracked by AllClaws.

### Key Features
- **Rust-native** — High-performance implementation in Rust
- **Sandboxed execution** — Layered OS sandboxing (Landlock/Seatbelt/Windows sandbox + exec policy)
- **Lightweight** — Minimal footprint terminal agent
- **OpenAI integration** — GPT-5 family defaults in code (supersedes GPT-4o/o3/o4-mini); MCP support via codex-mcp/rmcp-client

### Architecture
- **Language:** Rust (`codex-rs` workspace)
- **Entry Point:** CLI
- **Architecture Pattern:** Terminal coding agent with sandboxed execution
- **MCP Status:** Adapter (codex-mcp server + rmcp-client)
- **Deployment:** Binary install
- **LLM Support:** OpenAI (GPT-5 family; earlier GPT-4o/o-series retained for compat)
- **License:** Apache-2.0

---

## Kimi Code

**TypeScript | ~1.4K stars | MIT — May 2026**

**Status:** Active — MoonshotAI's next-gen agent framework

### Overview
kimi-code is MoonshotAI's next-generation agent framework. A TypeScript monorepo with plugin architecture and MCP (Model Context Protocol) support for building extensible AI agent systems.

### Key Features
- **Plugin architecture** — Extensible plugin system for custom capabilities
- **MCP support** — Model Context Protocol for tool/context integration
- **TypeScript monorepo** — Modern, type-safe implementation
- **Next-gen framework** — Designed for building multi-purpose AI agents

### Architecture
- **Language:** TypeScript
- **Entry Point:** Application
- **Architecture Pattern:** Plugin-based agent framework
- **MCP Status:** Native
- **Deployment:** npm install
- **LLM Support:** MoonshotAI (Kimi)
- **License:** MIT

---

## External Frameworks (New Tracking)

### SmolAgents (Hugging Face)
**Python | ~26.7K stars | ~1K LOC core**

- Code-gen paradigm (agents write Python)
- Minimal viable framework reference
- Comparison: Nanobot tool-calling vs SmolAgents code-gen

### LangGraph
**Python/TS | Enterprise adoption**

- Graph-based orchestration
- Stateful workflows
- Enterprise pattern comparison

### CrewAI
**Python | Role-playing focus**

- Autonomous agents with roles
- Multi-agent coordination
- Enterprise use cases

### Swarms
**Python | ~5K stars | Enterprise focus**

- Enterprise orchestration
- Cloud deployment patterns
- Governance framework alignment

### OpenAgents
**TypeScript | Distributed networks**

- Distributed agent architecture
- Cloud-native design
- Network-based coordination

### OpenFang
**Rust | ~17.6K stars | v0.6.9 — May 2026**

**Status:** Active — Agent OS

### Overview
OpenFang is a Rust-based Agent OS deployed as a single binary (~32MB, 137K LOC across 14 crates). It uses a "Hands" architecture — autonomous capability packages for specific tasks — and supports 27 LLM providers with 123+ models. OpenClaw-compatible (SKILL.md, ClawHub).

### Key Features
- **7 pre-built Hands** — Lead, Clip, Researcher, Collector, Predictor, Twitter, Browser
- **Single binary** — Cross-platform deployment (macOS, Linux, Windows)
- **27 LLM providers, 123+ models** — Broadest provider coverage
- **Web dashboard** — Built-in management UI
- **WhatsApp gateway** — Native messaging integration
- **OpenClaw-compatible** — SKILL.md format, ClawHub, `migrate --from openclaw`
- **Guardrails** — Purchase approval gates for sensitive actions

### Architecture
- **Language:** Rust
- **Entry Point:** Single binary
- **Architecture Pattern:** Agent OS with Hands (autonomous capability packages)
- **MCP Status:** Adapter (topic tagged)
- **Deployment:** Cross-platform single binary (~32MB)
- **LLM Support:** 27 providers, 123+ models
- **Database:** SQLite

---

## AgentScope

**Python | ~25.8K stars | Apache-2.0 — May 2026**

**Status:** Active — Alibaba DAMO Academy's multi-agent framework

### Overview
AgentScope is a distributed multi-agent framework developed by Alibaba DAMO Academy. It provides a message hub architecture for agent communication and pipeline-based workflows for composing multi-agent collaboration patterns. Designed for both research and production use.

### Key Features
- **Distributed multi-agent collaboration** — Agents communicate via a centralized message hub
- **Message hub architecture** — Decoupled agent communication through message passing
- **Pipeline workflows** — Composable pipeline patterns for structuring multi-agent interactions
- **Python-native** — Pure Python implementation for research extensibility
- **Production-ready** — Supports distributed deployment scenarios

### Architecture
- **Language:** Python
- **Entry Point:** Python API
- **Architecture Pattern:** Distributed multi-agent with message hub + pipeline workflows
- **MCP Status:** N/A
- **Deployment:** pip install
- **LLM Support:** Multiple providers
- **License:** Apache-2.0

---

## Eliza

**TypeScript | MIT — May 2026**

**Status:** Active — Multi-platform AI agent framework

### Overview
Eliza is a TypeScript-based multi-platform AI agent framework developed by eliza-os. It provides a plugin architecture for building AI agents that can operate across multiple platforms and communication channels.

### Key Features
- **Multi-platform support** — Agents can operate across Discord, Telegram, Twitter, and more
- **Plugin architecture** — Extensible plugin system for custom capabilities
- **TypeScript-native** — Modern, type-safe implementation
- **MIT licensed** — Open-source with permissive licensing

### Architecture
- **Language:** TypeScript
- **Entry Point:** Application
- **Architecture Pattern:** Plugin-based multi-platform agent framework
- **MCP Status:** N/A
- **Deployment:** npm install
- **License:** MIT

---

## Agent Zero

**Python | MIT — May 2026**

**Status:** Active — Autonomous AI agent framework

### Overview
Agent Zero is a Python-based autonomous AI agent framework developed by frdel. It provides tool-use capabilities for building agents that can autonomously perform tasks using various tools and APIs.

### Key Features
- **Autonomous operation** — Agents can work independently toward goals
- **Tool-use capabilities** — Built-in support for using tools and APIs
- **Python-native** — Pure Python implementation for extensibility
- **MIT licensed** — Open-source with permissive licensing

### Architecture
- **Language:** Python
- **Entry Point:** Python API
- **Architecture Pattern:** Autonomous agent with tool-use
- **MCP Status:** N/A
- **Deployment:** pip install
- **License:** MIT

---

## PraisonAI

**Python | MIT — May 2026**

**Status:** Active — Multi-agent LLM framework

### Overview
PraisonAI is a Python-based multi-agent LLM framework developed by MervinPraison. It features a low-code workflow builder for creating multi-agent systems with minimal configuration.

### Key Features
- **Low-code workflow builder** — Create multi-agent workflows with minimal coding
- **Multi-agent orchestration** — Coordinate multiple agents for complex tasks
- **Python-native** — Pure Python implementation
- **MIT licensed** — Open-source with permissive licensing

### Architecture
- **Language:** Python
- **Entry Point:** Python API / CLI
- **Architecture Pattern:** Multi-agent LLM framework with low-code workflows
- **MCP Status:** N/A
- **Deployment:** pip install
- **License:** MIT

---

## Rocketride

**TypeScript | MIT — May 2026**

**Status:** Active — near.ai agent server

### Overview
Rocketride is a TypeScript-based agent server developed by nearai for the near.ai platform. It provides a server-side runtime for autonomous task execution by AI agents.

### Key Features
- **Server-side runtime** — Runs agents in a server environment
- **Autonomous task execution** — Agents can perform tasks autonomously
- **TypeScript-native** — Modern, type-safe implementation
- **near.ai integration** — Built for the near.ai ecosystem

### Architecture
- **Language:** TypeScript
- **Entry Point:** Server application
- **Architecture Pattern:** Agent server for autonomous task execution
- **MCP Status:** N/A
- **Deployment:** npm install
- **License:** MIT

---

## Fork Analysis: Personal vs Enterprise

| Aspect | Personal-Force-Multiplier | Enterprise-Automation |
|--------|-------------------------|----------------------|
| **Primary Concern** | Speed, cost | Governance, compliance |
| **Deployment** | Local, single-user | Cloud, multi-tenant |
| **Tool Access** | CLI, direct execution | MCP, protocols |
| **Examples** | OpenClaw, Nanobot, SmolAgents, IronClaw, ZeroClaw, NanoClaw | LangGraph, Swarms, HiClaw, GoClaw, CrewAI, AgentScope |

---

## Comparative Snapshot

| Project | Stars | Language | MCP Status | Pattern |
|---------|-------|----------|-----------|---------|
| OpenClaw | ~340K | TypeScript | Adapter | Personal |
| ZeroClaw | ~29K | Rust | Adapter | Personal |
| IronClaw | Growing | Rust | Adapter | Personal/Enterprise |
| GoClaw | ~1.3K | Go | Adapter | Enterprise |
| Nanobot | ~37K | Python | None | Personal |
| NanoClaw | N/A | TypeScript | Resistant | Personal |
| ClawTeam | ~884 | Python | Adapter (server pkg) | Personal |
| HiClaw | N/A | Py+Go+Shell | Adapter | Enterprise |
| Hermes-Agent | N/A | Python | Native | Personal |
| Claw-AI-Lab | N/A | Python | N/A | Academic |
| SmolAgents | ~26.7K | Python | N/A | Personal |
| LangGraph | N/A | Py/TS | N/A | Enterprise |
| CrewAI | N/A | Python | N/A | Enterprise |
| Swarms | ~5K | Python | N/A | Enterprise |
| OpenAgents | N/A | TypeScript | N/A | Enterprise |
| OpenFang | ~17.6K | Rust | Adapter | Personal |
| aider | ~68K | Python | None | Personal |
| copilot-cli | N/A | Binary (install.sh) | MCP + ACP server | Personal |
| openhuman | N/A | Rust | Native | Personal |
| Kimi Code | ~1.4K | TypeScript | Native | Personal/Enterprise |
| Codex CLI | ~86.9K | Rust | Adapter | Personal |
| AgentScope | ~25.8K | Python | Native | Enterprise |
| Eliza | N/A | TypeScript | Adapter | Personal/Enterprise |
| Agent Zero | N/A | Python | N/A | Personal |
| PraisonAI | N/A | Python | Adapter | Personal/Enterprise |
| Rocketride | N/A | Python/C++ | Adapter | Enterprise |
| OpenWorker | ~9.8K | Python/Rust | Native | Personal/Enterprise |
| Dify | ~150K | TypeScript/Python | Native | Enterprise |
| Qwen-Agent | ~16K | Python | Native | Personal/Enterprise |
| browser-use | ~110K | Python | Native (server) | Personal |

---

*Last updated: December 13, 2026 (December section + December audit corrections to the reference sections)*
*Part of: AllClaws Personal AI Agent Ecosystem Research*
*Platforms tracked: 30 (9 claw ecosystem + 15 external frameworks + 5 CLI coding agents + 1 personal AI harness)*
*Next update: January 2027*
