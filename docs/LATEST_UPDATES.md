# Latest Updates: Personal AI Agent Ecosystem (November 2026)

English | **[中文](LATEST_UPDATES.zh-CN.md)**

> Tracking major changes across 11 claw ecosystem platforms, 18 external frameworks, 5 CLI coding agents, and 1 human digital twin platform — architecture innovations, protocol-driven benchmarking, release-cadence analysis, and security hardening across the local and cloud agent landscape (Nov 2026).

---

## 2026-11

_Updated on 2026-11-26_

**Key Findings:**

- **openclaw**: Shipped **7 tags across 3 parallel release lines** in one week (Nov 13–20). `v2026.11.6` patch release: 386 PRs, 157 contributors. Themes: turn durability through Gateway restarts, subagent result deduplication, ChatGPT/GPT-6.2 alignment, security hardening (credential redaction, SecretRef preservation). `v2026.11.10-beta.1` opens next train on the same day as `.6`.
- **nanobot**: **100 commits, no tag** — WebUI sprint week. Composer palettes, reconnect semantics, malformed-hostname rejection before DNS. Config file support added for long-run benchmarking.
- **nanoclaw**: `v2026.11.0` beta.3 → rc.3 in six days. **Pins Codex 0.169.0** for ChatGPT OAuth (upstream removed chat wire API Feb 2026). Add-codex/OneCLI hardening, 64 KiB AGENTS.md cap.
- **zeroclaw**: Post-`v0.9.0` security hardening — 21 commits, **6 RustSec advisory patches**, MCP SSE confinement, access control tightening, SOP fail-closed mode, Anthropic `output_config.effort` support.
- **goclaw**: `v3.15.0-beta.247` → `.250`, 4 accounting-grade fixes (Ollama tool schema shapes, Gemini thinking tokens, Claude CLI cache tokens, cron overlap prevention).
- **ironclaw / clawteam / maxclaw**: **Still dormant** — no commits since Sep 29, Nov 7, Jun 13 respectively.

---

### Major Research: Protocol Split (Nov 18–23)

The week's defining finding: **a harness ranking is a (model × harness × task-shape) tensor**. Any leaderboard collapsing it to one axis measures the collapse, not the agents.

**Experiment 1 — Two-tier model×harness interaction (Nov 18):**
Same 4 drivers (hermes, aider, kimi_code, reasonix), 5 tasks, 2 models: local qwen36-35b-mtp vs cloud glm-5.3. 80 runs total. Local tier 40/40 PASS. Cloud tier 33/40 — **aider inverts** (passed local, failed cloud on legacy-migrate). `refactor-multi` structural check (percentage formula appears at most once) kills all 4 drivers on the 35B (0/8), but hermes clears it on glm-5.3 (2/2). The bottleneck for kimi_code and aider isn't model capability — it's how the harness communicates quality-shape constraints.

**Experiment 2 — Protocol decomposition on coder-30b (Nov 23):**
Same model, same 5 tasks, **7 harnesses**. Dividing line: native function-calling (tools schema → `tool_calls`) vs text protocol (prose diffs → parse prose). Results:

| harness | protocol | passes (of 10) |
|---|---|---:|
| reasonix | native | 6 |
| hermes | native | 6 |
| nanobot | native | 6 |
| openclaw | native | 6 |
| goclaw | native | 3 |
| aider | **text** | **0** |
| kimi_code | native* | **0** |

**Native camp: 27/50. Text camp: 0/20.** On the 35B generalist, all 4 original drivers scored 8/10 — protocol didn't matter. **Protocol sensitivity is a model property, not a harness property.**

**The kimi-code paradox:** kimi-code is native by source (`kosong → openai-common` pipeline with full `tool_calls`). Yet across two grids it has never passed a single run. Native protocol is necessary but not sufficient — something in its prompt stack or local-provider gating keeps the tools from being honored.

**Task reshuffle by model:**

| task | 35B (4 drivers) | coder-30b (7 drivers) |
|---|---:|---:|
| gh-issue-001 | 8/8 | 10/10 |
| triage-burndown | 8/8 | 9/14 |
| feature-crud | 8/8 | 4/14 |
| legacy-migrate | **8/8** | **1/14** |
| refactor-multi | **0/8** | **3/14** |

`legacy-migrate` (six-module ORM migration) collapses to a single pass on coder-30b. `refactor-multi` — the structural-constraint task *no driver solved on the 35B* — gets cracked 3 times by 3 different native harnesses, once each, never twice. A coder model trades breadth for depth.

### Harness Function-Calling Taxonomy (Nov 21–22)

All 29 tracked repositories classified by how they drive the model. Full source-verified after materialization (2026-11-22):

| Category | Count | Harnesses |
|---|---|---|
| **A. Native function-calling** | 17 | hermes, codex, openhuman, eliza, agentscope, ironclaw, zeroclaw, nanobot, kimi-cli, browser-use, goclaw, kimi-code, reasonix, rocketride-server, openclaw, maxclaw, hiclaw |
| **B. Pure text protocol** | 1 | aider (SEARCH/REPLACE + editblock/udiff) — the lone survivor of the diff era |
| **C. Dual-track hybrid** | 5 | qwen-agent (native primary, `<tool_call>` fallback), agent-zero (text-first + LiteLLM native), zeroclaw (SOP/bash-grammar subsys), openworker, claw-ai-lab |
| **D. Frameworks/workflow engines** | 4 | agentscope, dify, praisonai, metagpt — protocol selected by provider config |
| **E. Rider/uninspectable** | 2 | clawteam (OpenClaw extension), copilot-cli (closed-source installer), nanoclaw (SDK-level, pending) |

**Key insight:** The ecosystem overwhelmingly bets on native function-calling (17/29). Aider is the sole text-protocol outlier — and also the worst performer on coder-30b (0/10). Hybrid dual-track (qwen-agent, agent-zero) trades weak-model compatibility for inherited text-protocol failure modes.

### Test Platform: Long-Running Benchmarks (Nov)

- **Two-tier architecture** operational: local (qwen36-35b-mtp @ fleet router :8000) + cloud (glm-5.3 via Zhipu coding-plan).
- **Tier-1 expansion** (Nov 25): Added nanobot, goclaw, openclaw longrun drivers. Total drivers: 7.
- **Local tier migration** to fleet router (192.168.3.26:8000) — single endpoint proxying all fleet models. `local_model.env` updated as single source of truth.
- **Task closure** (Nov 13): S1/S2/S4 closed. S3/S4 hard tier: feature-crud and legacy-migrate.
- **Report pass-rate fix** — now reads runner's actual score layout.
- **Scratch isolation** — worktrees now outside the repo by default.

---

## Cross-Cutting Themes

### November 2026 additions (building on April–October trends):

16. **Release-Cadence Multi-Track** — OpenClaw runs three release lines in parallel (October backport + November stable patches + next train beta, all same day). Cadence at monorepo scale isn't speed anymore; it's lane discipline.
17. **Protocol Sensitivity as Model Property** — The protocol split findings prove that how a harness drives a model matters more than the harness itself. Aider fails on coder-30b via text protocol while clearing every task on the 35B generalist. Protocol compatibility is a necessary, not sufficient, condition.
18. **GPT-6.2 + Codex 0.169 Alignment** — OpenClaw refreshed ChatGPT model lists and GPT-6.2 cache tests while NanoClaw pinned Codex 0.169.0 for ChatGPT OAuth. Both converge on the same upstream OpenAI release wave from opposite directions — dependency gravity at work.
19. **Security Hardening Wave** — ZeroClaw's RustSec sweep (6 advisories), MCP SSE confinement, SOP fail-closed access control. The ecosystem's Rust-native projects are leading on security; OpenClaw's credential redaction and SecretRef preservation match the trend.
20. **Local Fleet Router Adoption** — Test framework longrun tier migrated from direct model connections (8080) to the fleet router (8000) as single endpoint. Enables model-level load balancing and unified discovery via `GET /v1/models`.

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
- [x] Platform governance & quality thresholds (Q4-6) — three-tier tracking model, Tier-1 cap of 35 — [governance.md](docs/governance.md)
- [x] Category coverage gap-closure (Q4-7) — 6 candidates evaluated, browser-use admitted as #35 (first computer-use representative) — [docs/governance.md](docs/governance.md)
- [x] Long-running agent benchmarks (Q4-4) — ✅ completed Oct 8; tier-1 expanded Nov 25 with nanobot/goclaw/openclaw drivers — [reports/long-running-benchmarks-2026.md](docs/reports/long-running-benchmarks-2026.md)
- [x] **Harness function-calling taxonomy** — 29/29 repos classified by protocol (17 native, 1 text, 5 hybrid, 4 framework, 2 rider) — [docs/reports/harness-function-calling-taxonomy.md](docs/reports/harness-function-calling-taxonomy.md)
- [x] **Two-tier model×harness interaction benchmark** — local 35B vs cloud glm-5.3, 80 runs, protocol sensitivity proven as model property — [blog/2026/11/18/the-model-harness-interaction.md](blog/2026/11/18/the-model-harness-interaction.md) + [blog/2026/11/23/protocol-split-function-calling.md](blog/2026/11/23/protocol-split-function-calling.md)
- [x] **Weekly release-cadence tracking** — automated submodule tracking + manual analysis (8 projects, weekly reports since Nov 13) — [docs/reports/weekly/](docs/reports/weekly/)

---

## Test & Benchmark Results

**Static tests (April 12, 2026): 165 pass / 12 fail / 177 total** across 11 claw platforms.

| Platform | Language | Files | Result |
|----------|----------|-------|--------|
| Openclaw | TypeScript | 5,941 .ts | 13/13 pass |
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

**Runtime benchmarks (v3.0 Python engine): 140 metrics across 26 platforms** — cold start, memory, latency, binary size, N=5 sampling with statistics. Latest numbers live in CI artifacts (`benchmark-suite.yml`, daily); methodology in [test_framework/docs/runtime_benchmark_methodology.md](test_framework/docs/runtime_benchmark_methodology.md).

**Long-running two-tier benchmarks (Nov 2026):**

| Tier | Model | Drivers | Runs | Key Finding |
|---|---|---|---|---|
| Local | qwen36-35b-mtp (57.9 tok/s, MTP spec decode) | 4→7 (hermes, aider, kimi_code, reasonix, nanobot, goclaw, openclaw) | 40→70 | All 4 original drivers 8/10 on local; protocol independence on generalist |
| Cloud | glm-5.3 (Zhipu coding-plan) | 4 (hermes, aider, kimi_code, reasonix) | 40 | Aider inverts (pass→fail on legacy-migrate); hermes clears structural check on cloud only |
| Local × coder-30b | qwen3-coder-30b (router :8000) | 7 | 70 | Protocol split total: native 27/50 vs text 0/20. kimi-code paradox (native by source, 0/10 in practice) |

**Static repository metrics (April 12, 2026): 182 metrics across 13 platforms**

| Platform | Repo Size (KB) | Source Files | Source LOC | Dependencies | Test Files |
|----------|----------------|-------------|-----------|--------------|------------|
| Openclaw | 193,592 | 5,760 .ts | 146,967 | 73 npm | 2,227 |

---

## Weekly Blog Posts

- **[The Protocol Split: One Model, Seven Harnesses, One Dividing Line](blog/2026/11/23/protocol-split-function-calling/) (Nov 23)** — Native vs text protocol benchmark on coder-30b; protocol sensitivity proven as model property; kimi-code paradox.
- **[The Model×Harness Interaction Nobody Saw Coming](blog/2026/11/18/the-model-harness-interaction/) (Nov 18)** — Two-tier local-vs-cloud comparison; hermes clears structural check on glm-5.3 only; aider inverts.
- **[Weekly Highlights: The Release-Train Week](blog/2026/11/20/weekly-highlights-release-train-week/) (Nov 20)** — OpenClaw 7 tags in 3 parallel lines; NanoClaw beta→RC; ZeroClaw security sweep; NanoBot WebUI sprint.
- **[The Model×Harness Interaction (中文版)](blog/2026/11/18/the-model-harness-interaction/) (Nov 18)** — Chinese translation.
- **[Weekly Highlights: The Release-Train Week (中文版)](blog/2026/11/20/weekly-highlights-release-train-week-zh/) (Nov 20)** — Plain Chinese rewrite.

---

*Last updated: November 26, 2026*
*Part of: AllClaws Personal AI Agent Ecosystem Research*
*Platforms tracked: 35 (11 claw ecosystem + 18 external frameworks + 5 CLI coding agents + 1 human digital twin)*
*Next update: December 2026*
