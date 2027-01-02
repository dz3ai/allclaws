# Platform Governance: Admission, Tracking Tiers, and Archival

**[中文](governance.zh-CN.md)** | English

> Q4-6 deliverable — the governance rules for a maturing platform catalog. Drafted August 18, 2026; **revised December 3, 2026** after the first quarterly review (Q4 2026, held late — see §6 and the Change Log); **revised January 2, 2027** at the Q1 2027 review.
> Companion to ROADMAP Q4-7 (category coverage gap-closure) and the platform evaluation rubric.

---

## Why Governance, Now

AllClaws tracks 30 platforms across 4 categories, plus 8 harness ecosystems in `architecture/agent_harnesses.md` (dsh and ChatDev admitted at the Q1 2027 review; omnigent admitted 2026-12-15; pi graduated to Tier-1 on 2026-12-19 and counts under CLI Coding Agents). The August 2026 coverage audit queued 8 candidates (Q4-7). Meanwhile 5 tracked platforms sat in the stale queue. Without explicit rules, every admission and archival is an ad-hoc judgment — fine at 20 platforms, unsustainable at 35.

This document resolves the four Q4-6 research questions: the platform cap, admission criteria, stale-platform handling, and the minimum viable analysis.

---

## 1. The Cap Ruling: 35 Full Platforms

**Ruling: the 35-platform cap applies to Full-Platform tracking only** (Tier 1 below). It is a quality budget, not a growth limit on the research itself.

Rationale:

- The admission checklist (enumerated in §9 — config.json, comparison and category docs, README/MISSION/ROADMAP/LATEST_UPDATES in both languages) costs a full working session per platform and creates permanent sync debt. Each addition also grows 5 comparison matrices. Beyond ~35, per-platform attention thins below the quality bar AllClaws publishes at.
- The cap does NOT constrain Tier 2 (harness ecosystems, lightweight sections in one architecture doc) or Tier 3 (watchlist, one table row). Research breadth continues through tiers, not through Tier-1 inflation.
- When Tier 1 is full, a new admission requires a reciprocal archival (see §5) — the catalog becomes replaceable, not frozen. Freed slots are a budget, not an obligation: nothing has to fill them.

Current state (2027-01-02): **30/35 filled** — the Q1 2027 review archived OpenFang (§5.0, upstream archived; final v0.6.9) and demoted ClawTeam to Tier 2; the same day, **opencode was admitted off-cycle as platform #32** (user-directed: a daily-driver CLI agent; form check passed — client-server coding agent, the pi/codex product class). Three slots free; freed slots are a budget, not an obligation.

## 2. Three Tracking Tiers

The binary "tracked / not tracked" is retired. Three tiers, three levels of obligation:

| Tier | What it is | Where it lives | Obligation | Cap |
|------|-----------|----------------|------------|-----|
| **Tier 1-S — Full platform, submodule-backed** | Standalone agent platform with a local checkout, a tracker entry and benchmark integration where feasible | `config.json` + submodule + full architecture entry + 5 matrices + all overview docs (checklist in §9, EN+ZH) | Monthly update cycle; benchmark coverage where feasible | counted under **35** |
| **Tier 1-D — Full platform, docs-backed** | The same catalog entry without a local checkout — external frameworks tracked through documentation and upstream release data only | full architecture entry + 5 matrices + all overview docs; no submodule, no `config.json` | Upstream check via the GitHub API at each quarterly review | counted under **35** |
| **Tier 2 — Ecosystem Track** | Harness/toolchain ecosystems and category representatives that merit structured analysis but not full infrastructure | One section in the relevant `architecture/` doc (e.g., `agent_harnesses.md`) with Relevance-to-AllClaws note; counted in MISSION scope list | Reviewed at least quarterly; updated when materially changed | Soft (review at 15) |
| **Tier 3 — Watchlist (MONITOR)** | Candidates that fail a hard criterion today (too new, rc status, uncertain trajectory) but are architecturally significant | A table row in `docs/governance.md` §7 + one-line entry in LATEST_UPDATES when status changes | Re-evaluate every quarter; promote or drop within 2 cycles | None |

The cap of 35 covers both Tier-1 forms: today 25 submodule-backed platforms (27 submodule checkouts — agentscope is checked out twice, and reasonix stays pinned for its FROZEN driver without counting as a platform) and 5 docs-backed (SmolAgents, LangGraph, CrewAI, Swarms, OpenAgents). The August draft had a single Tier-1 row promising "local checkout and benchmark integration" for all 35, which was never true for the docs-backed; the split was made explicit on 2026-12-03.

Promotion path: Tier 3 → Tier 2 → Tier 1, each requiring the criteria in §3. Demotion: Tier 1 → archived (§5) or Tier 1 → Tier 2 (for platforms that shrink in relevance but retain historical value).

**Category coverage rule:** Tier 1 admissions are prioritized by category gap, not by star count. A candidate representing an untracked category (per the Q4-7 matrix) outranks a higher-starred candidate in a covered category.

## 3. Admission Criteria (codified)

These formalize the rubric refined through the 2026-07-06 and 2026-07-28 evaluation batches. Five dimensions:

| Dimension | Weight | Criterion |
|-----------|--------|-----------|
| Architectural distinctiveness | **High** | Novel pattern not already covered by tracked platforms (per the category coverage matrix) |
| Active development | **High** | Substantive commits (code, not docs-only) within the last 30 days, sustained — not burst-then-silence (check 90-day trajectory) |
| Form factor fit | **High** | Standalone platform/CLI/framework with an independent agent runtime. NOT an IDE extension, plugin layer, agent-fleet manager, or thin LLM SDK wrapper |
| Community traction | Medium | Real stars/forks/contributors (not bot-farmed); no minimum bar — a 189-star platform with a novel pattern (Maxclaw) outranks a dormant 69K-star one (MetaGPT) |
| License | Medium | MIT/Apache-2.0 preferred; custom or NOASSERTION licenses require an explicit flag in the entry |

**Decision matrix:**

- **TRACK** (Tier 1 or 2 by form): meets all three high-weight criteria AND fills a category gap or represents a genuinely novel pattern.
- **TIER-2**: meets high-weight criteria but is a harness/toolchain/subsystem (not a full platform), OR meets criteria but Tier 1 is at cap.
- **MONITOR** (Tier 3): architecturally significant but fails one hard criterion today — created <1 month ago, pre-1.0 rc with declared breaking changes, or <90-day sustained activity evidence. Re-evaluate quarterly.
- **SKIP**: fails form factor, dormant, red flags.

**Red flags (auto-SKIP, unchanged from the July rubric):** obfuscated JS payloads; bot-farmed commits; no real code (<200KB marketing shell); self-described "methodology, not platform"; VS Code/IDE extension form factor; dormant-then-sudden-rewrite activity pattern.

**Standing reversals (documented precedents):** the low-code rejection was narrowed in July 2026 — visual platforms with a full agent runtime + tool calling (Dify) are NOT just flow designers. Personal assistants, extension layers, fleet managers, and domain-specific non-agent tools remain excluded.

## 4. Minimum Viable Platform Analysis

The §9 checklists are the Tier-1 standard. The **minimum viable analysis** for any tier entry is:

1. **Classification line** — language, scale, category
2. **Philosophy** — the one-sentence reliability bet (from the harness comparison's philosophy map)
3. **Architecture facts** — entry point, pattern, key modules, MCP status, deployment, DB, security (the platform_comparison field set)
4. **Relevance to AllClaws** — why this is tracked; which research question it informs
5. **One verified data point** — at least one number (stars, LOC, benchmark metric, release cadence) checked against the source at writing time

An entry missing #4 or #5 is a placeholder, not an analysis. Tier-2 sections must meet the same minimum in their architecture-doc section.

## 5. Stale Platforms and Archival

**Stale definition: no substantive commit for 4+ months** — adopted 2026-12-03. (The August draft set 6 months; the August 19 proposal to shorten it was never decided. Adopting it is nearly free once criterion 2 below is calibrated correctly.) *Substantive* means code on the active branch: documentation-only commits — READMEs, citation files, licenses — do not reset the clock. ClawTeam's 17 README commits and Claw-AI-Lab's five docs commits in November 2026 are the cases that made this explicit. Staleness is measured upstream (§6, step 1), never from local checkouts.

**5.0 Upstream archival (added 2026-12-03).** When a platform's upstream repository is archived, or its maintainers announce end of maintenance, it leaves the catalog at the next monthly cycle. No criteria test applies: an explicit "no longer maintained" outranks any dormancy clock — waiting for staleness would have left kimi-cli (archived Sep 21) in the catalog until March 2027. Two obligations survive the removal:

- **Published results stay reproducible.** If the archived platform is a benchmark driver, the driver is kept as **FROZEN**: pinned to the exact build the published results used, excluded from maintenance, and labelled *frozen* in every future grid or ranking. It is never dropped silently, and never presented as a maintained harness. Whatever the driver builds from stays pinned with it.
- **The historical appendix records the final release, the archival date and the upstream's stated reason**, quoting the notice where there is one.

Four upstream archivals surfaced in the Q4 2026 review: kimi-cli (Sep 21, final 1.52.0), AutoGen (October, final 0.7.5), Reasonix (Nov 12, final v2.61.0) and UI-TARS (watchlist — dropped). None had been acted on.

**Archival criteria — for stale platforms not covered by §5.0, ALL must hold:**

1. Stale (4+ months without a substantive commit), AND
2. No strategic significance: not a reference implementation, not the sole representative of a tracked pattern or category, and not something a published report's *conclusion* depends on. *(Revised 2026-12-03. The August wording — "not cited as evidence in 2+ research reports" — had become unsatisfiable: the cross-platform surveys cite every tracked platform, so the count was 4 or more for every candidate, and the August claim that MaxClaw had "0 report citations" was no longer true. Being listed in a survey is not being relied on.)*, AND
3. No pending roadmap relevance (not an input to an open research item)

**Archival mechanics:** run the removal checklist (§9); move the platform entry to the historical appendix of `platform_comparison.md` with the archival line (§5.0); keep research reports untouched (they are historical artifacts). Archival frees a Tier-1 slot.

**Demotion alternative:** a stale platform with historical significance demotes to Tier 2 (section retained in architecture docs; submodule and `config.json` removed) instead of full archival. This is the normal path for a platform that is cited but no longer moving.

**Queue — Q4 2026 review (2026-12-03, upstream-verified via the GitHub API; supersedes the August 19 table). Every ruling below was applied to the repository on 2026-12-03; the commit is cited per row.**

| Platform | Last substantive upstream activity | Stale? | Research reports mentioning it | Q4 ruling |
|----------|--------------------------------------|--------|------------------|-----------|
| kimi-cli | **Archived 2026-09-21** (final 1.52.0) | §5.0 | 9 | **Archive — executed 2026-12-03 (`fa42ea1`).** Was in 20 tracked files including a live driver (`longrun/drivers/kimi_cli.py`), ten weeks after the archival |
| AutoGen | **Archived October 2026** (final 0.7.5; maintenance mode since April) | §5.0 | 10 | **Archive — executed 2026-12-03 (`9e0a759`).** Docs-backed (Tier 1-D) — no submodule; its config.json and runtime-benchmark entries went with the matrices and overview docs. The reports that cite it stay as written |
| Reasonix | **Archived 2026-11-12** (final v2.61.0) | §5.0 | 7 | **Archive from the catalog; driver FROZEN at the September 22 pin (`4d4700a`) — executed 2026-12-03 (`2937936`).** It ranked 2nd (17/20) in the November two-tier grid, built from that pin seven weeks before the final release; the frozen driver keeps that grid reproducible, and v2.61.0 itself was never benchmarked. The driver builds from the submodule, so the submodule stays, pinned |
| MaxClaw | 2026-06-13 | Yes (5.6 mo) | 7 (surveys) | **Archive — executed 2026-12-03 (`8b63b64`).** No driver, no conclusion depends on it. The first test of the removal checklist on a *stale* (not archived) platform |
| MetaGPT | 2026-01-21 | Yes (10.4 mo) | 7 (surveys) | **Demote to Tier 2 — executed 2026-12-03 (`27b3250`).** Cited, not moving: the demotion path exists for exactly this |
| aider | 2026-05-22 | Yes (6.4 mo) | 12 | **Hold.** The ecosystem's only pure-text harness, an active benchmark driver, and an open research question (the inversion on a stronger model). A dormant reference specimen — stop expecting updates from it |
| Qwen-Agent | 2026-03-04 | Yes (9 mo) | 4 | **Hold.** The hybrid text-fallback example in the function-calling taxonomy |
| Claw-AI-Lab | 2026-06-15 (5 docs commits on 2026-11-26/27 do not count) | Yes (5.6 mo) | 7 (surveys) | **Hold.** Lab-pipeline representative. Its default branch moved to `master`; the branch map still says `preview-v1.1.0` — fix at execution |
| ClawTeam | 2026-07-03 (README-only since) | Yes (5 mo) | 7 (surveys) | **Hold to Q1.** Rides OpenClaw's model loop (taxonomy class E); archivable if Q1 shows no code |
| IronClaw | `release/*` 2026-09-29; `main` frozen 2026-09-10 | No | 11 | **No action.** The tracked line is `release/*`; October's re-pin question is closed |
| ~~GoClaw~~ | active (`beta.250`, 2026-11-19; quiet since) | No | — | Off the queue since 2026-08-19 |

**Queue — Q1 2027 review (2027-01-02, upstream-verified via the GitHub API; 42 repos swept). Executions cited per row.**

| Platform | Last substantive upstream activity | Stale? | Reports mentioning it | Q1 ruling |
|----------|--------------------------------------|--------|------------------|-----------|
| OpenFang | **Archived upstream** (verified 2027-01-02; last push 2026-12-22; final v0.6.9 2026-05-12; no stated reason) | §5.0 | 5 | **Archive — executed 2027-01-02 (`a75a120`).** Docs-backed but still in config.json + the runtime benchmark list (the AutoGen precedent); section reduced to an archival note, 5 matrix rows removed, appendix row added |
| ClawTeam | 2026-07-03 (v0.3.0+openclaw2; Nov–Dec README/Bilibili promo only) | Yes (6 mo) | 10 | **Demote to Tier 2 — executed 2027-01-02 (`a52b3ab`).** Archival blocked by criterion 2: `harness-engineering-comparison` names it the coordination-engineering reference. Submodule, config, benchmark, docker-compose, CI matrix and tracker entries removed (7 → 6 projects) |
| Claw-AI-Lab | 2026-12-09 (merge PR #25, keenable opt-in search) — on `main`; `master` is docs-only | No | 7 | **Hold — and correct the Q4 record: the platform is not stale.** The live line is `main`; `master` (the API default) carries only the November README/site commits. Branch map fixed preview-v1.1.0 → `main` (the fix Q4 deferred to execution) |
| IronClaw | `main` frozen 2026-09-10; last release ironclaw-v1.4.1 (2026-09-29); **`release/*` branches deleted upstream** (verified 2027-01-02) | Not yet (crosses 4 months ~2027-01-10) | 11 | **No action — pre-stale annotation.** The tracked line is now tagged releases. Q2 tests the criteria unless a release ships |
| aider | 2026-05-22 | Yes (7.4 mo) | 12 | **Hold** (unchanged — sole text-protocol harness, active benchmark driver, open research question) |
| Qwen-Agent | 2026-03-04 | Yes (10 mo) | 4 | **Hold** (unchanged — hybrid text-fallback example in the function-calling taxonomy) |

## 6. Quarterly Review Process

**Trigger:** first Monday of each quarter-month (Jan/Apr/Jul/Oct), piggybacked on the monthly ecosystem report cycle. **If a review is missed, it runs at the next monthly cycle and the Change Log records the slip** (added 2026-12-03 — the Q4 2026 review, due Oct 5, ran on Dec 3).

**Procedure (one session, checklist-driven):**

1. **Upstream sweep** — for every repository in `.gitmodules`: `gh api repos/<owner>/<repo> --jq '.pushed_at, .archived'`, plus the last *substantive* commit on the mapped active branch. Flag archived repositories (§5.0), anything ≥4 months without a substantive commit, and documentation-only activity. Do not read dates from local checkouts: most submodules carry no remote refs and sit at old gitlink pins, so `git log -1` reports the pin, not upstream — and the API default branch can be the wrong line entirely (Claw-AI-Lab's `master` is docs-only; the live line was `main`, found only by checking other branches). Check every candidate branch before ruling a platform stale. About 30 calls, under a minute.
2. **Citation check** — for each stale candidate, count the research reports that mention it (`docs/reports/*.md`, excluding tracker output), then read whether any *conclusion* depends on it (criterion 2). The count is an index, not the test.
3. **Watchlist sweep** — re-evaluate every Tier-3 entry: promote (criteria now met), hold (one-line reason, with a cycle count), or drop (2 cycles expired, or upstream archived).
4. **Tier-2 sweep** — check each ecosystem section for staleness; update or annotate.
5. **Slot accounting** — Tier-1 count vs cap; if candidates are pending, decide archival/demotion to free slots.
6. **Output** — a dated section in `docs/PROJECT_STATUS.md` + updates to the tables in this document + a Change Log row; commits reference this doc.

**Time budget:** the sweeps are mechanical (under an hour with the API recipe); decisions are the only judgment calls. The August draft budgeted 30 minutes for a "drift-check script" that was never written — the API recipe replaces it.

## 7. Watchlist (Tier 3) — Initial State

The Q4-7 candidate pool, plus the two harness evaluations from August 2026, ruled under §3. Rows updated at the Q4 2026 review (2026-12-03, upstream-verified via the GitHub API) and again at the Q1 2027 review (2027-01-02); "cycle 2" means the entry has now been held through two quarterly cycles and must resolve at Q1.

| Candidate | Category | Tier ruling | Reasoning | Re-evaluate |
|-----------|----------|-------------|-----------|-------------|
| **Pi** (earendil-works/pi) | Harness — extension pragmatism | **Tier 1 — ADMITTED 2026-12-19 (executed `95ee30e`)** — the Q4 promotion ruling, executed at the December monthly cycle; form check passed at execution (see the changelog) | 14mo sustained (created 2025-08), novel self-extension + telemetry contracts. v1.0.0 shipped 2026-10-01; **since the Oct 6 refresh: 112.9K★ → 125.4K★, pushed daily, v1.6.1 (Nov 25) → v1.7.0 (Nov 27) → v1.8.0 (Dec 3)** — a minor a week; ~127.7K★ and v1.10.0 by admission day (2026-12-19). The 1.0 milestone is this doc's own promotion trigger, and Q4 freed several Tier-1 slots | **Execution:** admission checklist (§9) run 2026-12-19 minus the benchmark driver, which is deferred until one exists |
| **browser-use** | Computer-use (browser) | **Tier 1 — ADMITTED Aug 18, 2026** | Category gap (Q4-7); ~109.7K★ at admission, MIT, daily commits. **1.0.0 shipped 2026-11-10**, patched to 1.0.10 by Nov 30 | — (done: platform #35, full checklist) |
| **deepseek-harness (dsh)** | Harness — composition formalism | **Tier 2 — ADMITTED 2027-01-02 (`a0593df`)** — the 1.0 trigger superseded by ecosystem scale; the no-stable-release caveat stands honestly | **304,068★** (2027-01-02; 290.5K at Q4). **Repo moved: hermes/deepseek-harness → deepseek-ai/deepseek-harness** (old URL 404s). Still alpha: dsh-v0.4.1-alpha.2 (2027-01-01), train near-daily (v0.4.0-rc.1/rc.2 Dec 26/29). Ecosystem materialized: awesome-dsh-plugin 27.4K★, dataelement/dsh-desktop 19.4K★, dsh-tauri desktop 3.8K★ | — (admitted; first stable release closes the caveat) |
| **UI-TARS** (bytedance) | Computer-use (GUI) | **Q4 ruling: DROP — archived upstream** | Held at Tier 3 since August as "stale but architecturally significant" (last source commit 2025-09-05). Verified 2026-12-03: the repository is archived. Computer-use is covered by browser-use | — (removed) |
| **ChatDev** (OpenBMB) | Multi-agent SOP (China) | **Tier 2 — ADMITTED 2027-01-02 (`a0593df`)** — the write-or-drop deadline met by writing; section in `agent_harnesses.md` EN+ZH | 35,020★ (2027-01-02), Apache-2.0, created 2023-08-28. Dormancy on the record: last substantive commit 2026-10-30, pushed 2026-11-06, last release v2.2.0 (2026-03-23, 9+ months old). With MetaGPT dormant, ChatDev is the SOP pair's living half | — (admitted) |
| **LangBot** (langbot-app) | Messaging bridge (WeChat) | **Tier 2 — ADMITTED 2027-01-02 (`a0593df`)** — the Q1 category re-check passed (WeChat remains the one channel no tracked platform ships natively; ZeroClaw covers QQ, not WeChat), but the gateway form factor keeps it out of Tier 1 | 28,549★ (2027-01-02; 19.3K at Q4), pushed daily, v4.12.4. Section in `external_frameworks.md` §13 (EN+ZH) | — (admitted) |
| **Letta** (ex-MemGPT) | Memory infrastructure | **Q1 ruling: DROP — Mem0 chosen as the single memory representative** | The Q4 data gap became decisive: 25,888★, no substantive commit since 2026-09-10, no push since 2026-10-18, no release since 0.16.8 (2026-05-14) vs Mem0's 71.3K★ daily | — (removed 2027-01-02) |
| **Mem0** | Memory infrastructure | **Tier 2 — ADMITTED 2027-01-02 (`a0593df`)** — the single memory representative; section in `external_frameworks.md` §12 (EN+ZH) | **71,296★** (2027-01-02), pushed 2027-01-01, v2.2.1 + ts-v3.3.1. Connects to Q4-8 paradigm 2 (layered memory pipelines) | — (admitted) |
| **Heracles** (theohowie/Heracles) | Mobile agent (Android) | **Tier 3. Q1 ruling: hold, cycle 2** — added 2026-12-15 (candidate scan) | First mobile-form-factor candidate: BYOK Android coding/execution agent, root-free PRoot Linux sandbox, multi-model group-chat arena, MCP, WeChat/Feishu/QQ bot channels. Only 7★ and <2 months old (created 2026-10-19, pushed 2026-12-14) — fails traction and sustained-activity today, but mobile is untracked and the Maxclaw precedent weights novel pattern over stars. GPL-3.0 — license flag required at promotion. Sister project DLA (Apache-2.0, Kotlin, 1★) sits in the same niche. Q1 data: **10★** (2027-01-02), v1.3.0 (2026-12-23), 75 days old — still fails the bar | Q2 review; promote only at ~100★+ AND 90-day sustained code activity |
| **Frona** (fronalabs/frona) | Personal AI harness — security-first (policy-engine sandboxing) | **Tier 3. Q1 ruling: hold, cycle 2** — added 2026-12-16 (scan late verification) | Verified distinctive: one policy language drives both tool authorization and per-principal sandbox rules (syscall-filtered Linux sandboxes spawned on demand, no per-agent containers), dual-LLM inbound quarantine (prompt-injection defense), MCP bridge mode (single `mcpctl` advertised to the LLM), ontology-backed PKM memory. Monthly CalVer releases (v2026.12.0, 2026-12-15); 203★/9.5 months. **BSL 1.1 — source-available, not open source; license flag mandatory**, fails the scan's open-source scope. Positions itself against OpenClaw/Hermes upstream. Q1 data: **206★** (2027-01-02, +3 in 2½ weeks), v2026.12.0 shipped on the CalVer schedule (2026-12-15), license unchanged (NOASSERTION/BSL 1.1) | Q2: promote only if it relicenses or the catalog adds an explicit source-available lane |
| **OpenHands** (OpenHands/OpenHands, ex All-Hands-AI) | AI-driven development platform (Devin lineage) | **Q1 ruling: DROP — form check failed at execution** | The repo pivoted to **"Agent Canvas"** (verified 2027-01-02): an Electron/TypeScript control center running Claude Code, Codex, Pi, OpenCode and any ACP agent — a §8 fleet-manager lane. The Python event-stream runtime the Dec-16 scan verified is gone from the repo (~63KB Python left); the agent itself now lives in `OpenHands/software-agent-sdk` (1.6K★ — an SDK, also fails the form bar). 96.9K★, MIT, still pushed daily | — (removed; re-evaluate only if the SDK productizes into a standalone platform) |

**Tier-1 slot note (2027-01-02):** 31 after pi's admission (`95ee30e`, 2026-12-19); **29 after the Q1 2027 executions** — OpenFang archived (`a75a120`) and ClawTeam demoted (`a52b3ab`); no admissions (OpenHands dropped at form check). Composition: 9 claw + 15 external + 4 CLI + 1 personal AI harness. Freed slots are a budget, not an obligation (§1).

## 8. Intentionally Excluded Categories

Confirmed exclusions (do not re-evaluate without new evidence): observability/ops tooling (Langfuse), sandbox infrastructure (E2B), voice-first consumer assistants, robotics/embodied AI (robot-toolkit is a separate project), agent fleet managers/ADEs, IDE extensions, thin LLM SDK wrappers.

## 9. Checklists (enumerated 2026-12-03)

The August draft referred to a "14-file admission checklist" and a "12-file removal checklist" without listing either. The removal set was measured on kimi-cli (20 tracked files); the two checklists mirror each other. EN and ZH files are counted separately.

**Admission (Tier 1-S):** `.gitmodules` entry · submodule gitlink · `test_framework/config.json` · `architecture/platform_comparison.md` + ZH · the category doc + ZH (`external_frameworks.md`, `agent_harnesses.md` or `architecture_comparison.md`) · `README.md` + `README-zh_CN.md` · `docs/MISSION.md` + ZH · `docs/ROADMAP.md` + ZH · `docs/LATEST_UPDATES.md` + ZH — 15 tracked files plus the gitlink (the draft's "14" dated from August); add the benchmark driver when one exists. Tier 1-D skips the first three items.

**Removal:** everything in the admission set, plus the submodule directory and its gitlink · the `test_framework/benchmark/runtime.py` entry · `docs/PROJECT_STATUS.md` · this document's queue and watchlist tables — 20 tracked files for kimi-cli, plus `longrun/drivers/<driver>.py` unless the driver is being frozen (§5.0). A frozen driver's submodule stays with it — pinned and annotated in `.gitmodules` (Reasonix: `4d4700a`). Monthly tracker reports under `docs/reports/` stay in place as history. Every removal ends with one line in the historical appendix of `platform_comparison.md`: platform, final release, archival date, stated reason.

---

## Change Log

| Date | Change |
|------|--------|
| 2026-08-18 | Initial draft: 35-cap ruling (Tier-1 only), three-tier model, codified admission criteria, minimum viable analysis, archival criteria, quarterly process, 8-candidate watchlist |
| 2026-08-19 | Archival-candidate sweep (upstream-verified): GoClaw/ClawTeam removed from stale list (ROADMAP data was outdated); MaxClaw confirmed the only real candidate but under the 6-month bar — watched (2026-10-13 under the 4-month revision / 2026-12-13 under current rule); MetaGPT stale but held (2 report citations); **proposal: stale definition 6mo → 4mo, decided at the September 2026 monthly review** |
| 2026-10-06 | Pi watchlist refresh (upstream-verified): v1.0.0 shipped 2026-10-01 (4 patch releases in 5 days), 93K★→112.9K★, 14.3K forks, ecosystem forming (awesome-pi-agent 1.1K★, pi-book 336★, OpenPipal client, Java port, ZH deep-dive) — flagged **Tier-1 promotion candidate** for the Q4 review (~10-13), contesting the kimi-cli-freed slot against LangBot; `agent_harnesses.md` §Pi refreshed with the October data |
| 2026-10-06 | dsh watchlist refresh (upstream-verified): 158.8K★→244.5K★ / 29.3K forks since Aug 17; still prerelease-only (v0.2.1-alpha.1, Oct 3) — the 1.0 promotion trigger has NOT fired, stays Tier 3; new Q4-review evidence: experimental Claude Code Mods bridge (first inter-harness compat layer, Oct 2), "let the Agent create a plugin" self-extension (converging with Pi), automation-tasks → optional-plugin-package dogfooding in 0.2.0; `agent_harnesses.md` §dsh refreshed with the October data |
| 2026-12-03 | **Q4 2026 quarterly review — held late (due Oct 5, ran Dec 3; see the catch-up rule in §6).** Upstream-verified via the GitHub API. Queue rulings: **kimi-cli** archive (upstream archived Sep 21; still in 20 tracked files incl. a driver); **AutoGen** archive (upstream archived in October — unnoticed until this review; docs-backed); **Reasonix** archive from catalog with the driver FROZEN at the September 22 pin it was benchmarked on (upstream archived Nov 12; ranked 2nd in the November grid; v2.61.0 itself never benchmarked); **MaxClaw** archive; **MetaGPT** demote to Tier 2; **aider** hold (sole text-protocol harness, active driver); **Qwen-Agent** and **Claw-AI-Lab** hold; **IronClaw** no action; **ClawTeam** hold to Q1. Watchlist: **Pi** promote to Tier 1 (form check at execution; 125.4K★, v1.8.0); **dsh** hold, cycle 2 (still alpha); **LangBot** hold to Q1 (category-gap re-check); **Mem0 vs Letta** representative choice re-opened; **ChatDev** write-or-drop at Q1; **UI-TARS** drop (archived). Removals and the demotion are approved — executed the same day, see the Execution row below |
| 2026-12-03 | **Rule revisions from the review:** §5.0 upstream-archival rule and FROZEN driver status added (four archivals in one quarter had no rule to catch them); stale definition cut to **4 months** (the Aug 19 proposal, adopted) and restricted to *substantive* commits; archival criterion 2 reworded to "a report's conclusion depends on it", replacing the unsatisfiable "2+ report citations" (every candidate measured 4 or more); §6 step 1 moved from local checkouts to the GitHub API, a citation-check step added, a missed-review catch-up rule added, the trigger date corrected (first Monday = Oct 5, not "~13"); §9 enumerates the admission (15 files + gitlink) and removal (20 files) checklists the draft only referenced; Tier 1 split into 1-S (28, submodule-backed) and 1-D (7, docs-backed); platform count corrected 34 → 35 |
| 2026-12-03 | **Execution.** All five rulings applied, one commit each: kimi-cli `fa42ea1`, AutoGen `9e0a759`, MaxClaw `8b63b64` (weekly tracker 8 → 7 projects), MetaGPT demotion `27b3250`, Reasonix `2937936` — driver FROZEN at `4d4700a`, the build the November grids ran (`DriverBase.frozen` added; the runner records it and the report labels the platform). Tier 1 is now 30/35: 10 claw, 16 external, 3 CLI, 1 digital twin. A historical appendix was added to `platform_comparison.md` (EN + ZH) with one line per platform |
| 2026-12-13 | **Audit corrections (platform_comparison EN + ZH + overview docs).** The 2026-12-03 reconciliation had updated the Part headers and matrices but not the title/header/footer (which still said 34/35) — all counts now read 30 (10 claw + 16 external + 3 CLI + 1 personal AI harness). The Full comparison table and Deployment matrix were missing OpenWorker/Dify/Qwen-Agent rows (EN) and the ZH Full table was a stale 32-row pre-review set — both rebuilt. **openhuman reclassified**: the "Human Digital Twin / academic" label did not match the repository (it is tinyhumansai's local-first personal AI harness, MCP-first, Tauri, v0.63.31) — Part 4 retitled "Personal AI Harness", MISSION/ROADMAP/PROJECT_STATUS/LATEST_UPDATES aligned. Stale per-platform claims corrected against the submodule pins: ironclaw (Reborn crate architecture; engine v2 removed), HiClaw→AgentTeams rename, nanoclaw v2, agent-zero v2.14, praisonai three-tier nine-package model, dify v1.17.1 + Go runtime, copilot-cli v1.0.98 (ACP = Agent Client Protocol, no source in-repo), codex GPT-5-family defaults + MCP adapter, GoClaw root `main.go` entry, ClawTeam MCP server package, nanobot/agentscope scale figures. Historical changelog rows above are left as written |
| 2026-12-15 | **Candidate scan (December — web sweep + GitHub-API verified; report at `docs/reports/candidate-scan-2026-12.md`).** **Omnigent** (omnigent-ai/omnigent, 11.8K★ in 6 months, Apache-2.0) admitted as the 8th Tier-2 harness ecosystem — first representative of the post-August meta-harness wave (section in `agent_harnesses.md` EN+ZH; harness ecosystem count 7 → 8 in README and this doc's intro). **Heracles** (theohowie/Heracles, 7★, GPL-3.0, Android PRoot sandbox) added to §7 — first mobile-form-factor candidate. **QwenPaw** noted as already partially covered (HiClaw/AgentTeams' recommended local runtime since v1.2.3 — no action until it decouples). Skips documented in the report: clido-cli, sutra, cremind (traction/activity failures), microsoft/agent-framework (enterprise-automation category covered), sMind/PiChamber/Thryd (§8 fleet-manager or client-layer form factors), DLA (same niche as Heracles, less mature). **Pending:** Frona, Vesper (Kernel-Hunter), Ontheia, OpenHands unverified — GitHub API outage (EOF/TLS) at scan time; re-check at the next monthly cycle |
| 2026-12-16 | **Scan verification completed (GitHub API recovered; hourly retry automation + manual sweep; report § Late verification updated).** **Frona** (fronalabs/frona) — Tier 3 watchlist: policy-engine architecture verified real (one language for tool authorization + sandbox rules; per-principal syscall-filtered sandboxes without containers; dual-LLM inbound quarantine; MCP bridge mode) but **BSL 1.1 — source-available, not open source**; license flag mandatory, watched not admitted. **OpenHands** (OpenHands/OpenHands, ex All-Hands-AI) — Tier 3 watchlist, **Q1 admission candidate**: 95.6K★, MIT, active daily, never tracked (the org rename masked it from the Q4 sweep); Q1 must resolve the §8 ADE-scope question and the category check before any §9 admission run. Vesper and Ontheia verified and SKIPped (6★/1 month; 13★/8 months, AGPL, category covered). Watchlist +2 rows (EN+ZH). No harness-doc changes: Frona and OpenHands are platforms, not harnesses |
| 2026-12-19 | **Execution — pi admitted as Tier-1 platform #31 (`95ee30e`).** The Q4 promotion ruling executed at the December monthly cycle. Form check passed: one-command installer (`pi.dev`), interactive TUI, print/JSON automation modes, RPC and a TypeScript SDK make Pi a product, not a library — the §7 harness-only bar is cleared. Submodule added at `coding-agents/cli-agents/pi`, pinned **v1.10.0** (`23b38e6`); upstream ~127.7K★, MIT, v1.10.0 shipped 2026-12-11, MCP adapter via `packages/mcp`. Admission checklist (§9) applied minus the benchmark driver (deferred until one exists): platform entry + matrices (EN+ZH), README/MISSION/ROADMAP/LATEST_UPDATES (EN+ZH), config.json, submodule-branch-map.json. Harness ecosystem count returns to 7 — omnigent had taken it 7 → 8 (2026-12-15), pi's graduation takes it back to 7; the `agent_harnesses.md` §Pi section is retained as lineage record. CLI Coding Agents now 4: 10 claw + 16 external + 4 CLI + 1 personal AI harness = **31/35** |
| 2027-01-02 | **Off-cycle admission — opencode as Tier-1 platform #32 (user-directed).** The user runs pi, dsh and opencode daily; pi was already tracked and dsh entered Tier 2 at that morning's Q1 review, but opencode was never tracked. Form check passed at execution: client-server coding agent (TUI + CLI + server, provider-agnostic, npm `@opencode/cli`) — the pi/codex product class, §3 form factor clear. Upstream verified: **anomalyco/opencode** (`sst/opencode` redirects — org rename, the OpenHands pattern), ~238.9K★, MIT, created 2025-04-30, pushed daily, stable v2.7.0 (2026-12-29) + parallel `cli-rs` Rust-CLI preview train. Admission checklist (§9) applied minus the benchmark driver: submodule pinned **v2.7.0 (`0bca64a0`)** at `coding-agents/cli-agents/opencode` (branch `dev`), platform entry + matrices (EN+ZH), config.json, branch map. Weekly tracker extended: pi + opencode join `AGENT_PROJECTS` (6 → 8 git projects); dsh covered by a new API-tracked section (no submodule by Tier-2 design). CLI Coding Agents 4 → **5**; Tier 1: 29 → **30/35** |
| 2027-01-02 | **Q1 2027 quarterly review — held 2027-01-02, two days ahead of the Jan-4 trigger (recorded; not a slip).** 42 repos upstream-swept via the GitHub API; staleness = last substantive commit on the tracked branch, docs-only commits excluded. Queue: **OpenFang archive** (§5.0 — upstream archived, final v0.6.9; still in config.json + runtime benchmark despite docs-backed status — the AutoGen precedent); **ClawTeam demote to Tier 2** (no code 6 months; criterion 2 blocks archival — 10 citations, the coordination-engineering reference; tracker 7 → 6); **Claw-AI-Lab hold** (the Q4 staleness read was wrong — live line is `main`, substantive merge 2026-12-09; `master` is docs-only; branch map fixed preview-v1.1.0 → `main`); **IronClaw no action** (pre-stale annotation — crosses 4 months ~Jan 10; `release/*` branches deleted upstream, tracked line = tagged releases); **aider / Qwen-Agent hold**. Watchlist: **dsh → Tier 2** (1.0 trigger superseded by ecosystem scale — 304.1K★, org moved hermes/ → deepseek-ai/, third-party distros; still alpha v0.4.1-alpha.2); **ChatDev → Tier 2** (the Q4 write-or-drop deadline met by writing; dormancy on the record); **LangBot → Tier 2** (Q1 category re-check passed — WeChat still uncovered; gateway form factor keeps it out of Tier 1); **Mem0 → Tier 2, Letta dropped** (single memory representative: 71.3K★ daily vs 25.9K★ quiet 75+ days, no release since May); **OpenHands dropped** (form check failed at execution — the repo pivoted to "Agent Canvas", a §8 fleet-manager lane; the Dec-16 scan's runtime basis was stale before admission; the §8 ADE-scope question resolved as moot); **Heracles hold cycle 2** (10★, 75 days old — fails ~100★ + 90-day); **Frona hold cycle 2** (206★, still BSL 1.1). Executions: `a75a120` (OpenFang), `a52b3ab` (ClawTeam), `a0593df` (Tier-2 sections), `a658817` (count reconciliation), this commit (governance + branch map + status). Tier 1: 31 → **29/35**; harness ecosystems 7 → **8** |

*Part of: AllClaws Personal AI Agent Ecosystem Research. Companion docs: [ROADMAP.md](ROADMAP.md) (Q4-6, Q4-7), [MISSION.md](MISSION.md) (scope).*
