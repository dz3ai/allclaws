# Emerging Paradigm Deep-Dives (Q4-8): Research Plan
**[中文](emerging-paradigms-research-plan.zh-CN.md)** | English

**Status:** ✅ Completed (research 2026-12-26, commit `24d3617`; reviewed and published bilingually 2026-12-31)
**Plan written:** 2026-12-26
**Origin:** the five cross-platform paradigm shifts surfaced by the 2026-09-08 weekly submodule report (`docs/reports/weekly/2026-09-08-submodule-weekly.md`, §五), elevated to a Q4 research item in September 2026.

---

## Research Questions (from ROADMAP Q4-8)

1. Which of the five are durable architecture shifts vs release-cycle noise? (re-check at 4 weeks)
2. How do the session-log and memory implementations differ in data model — do they converge on a common shape?
3. Does subagent observability correlate with the approval/governance patterns documented in the enterprise governance report (Q3-3)?
4. What breaks when realtime voice (streaming) meets the session/memory paradigms (persistence)?

## The five paradigms

| # | Paradigm | September seed observation (2026-09-08) |
|---|---|---|
| P1 | **Append-only DAG session logs** | Reasonix schema-2 (fork/rewind as heads, replay-free projections). Infrastructure prerequisite for Q4-4 long-running benchmarks |
| P2 | **Layered memory pipelines** | Codex Memory v2 (consolidation/read prompts, versioned isolated storage), IronClaw AfterTurn curation, NanoBot Dream two-phase. The extract→consolidate→retrieve pipeline is standardizing |
| P3 | **Subagent observability** | Hermes subagent dock (live tail, steer/stop via parent), IronClaw background receipt spawns + healing sweeps. Focus shifts from "can spawn" to "can observe and own" |
| P4 | **Realtime voice agents** | AgentScope realtime voice agent (DashScope + local transport), first tracked representative |
| P5 | **Local model integration as default** | PraisonAI desktop bridging Ollama/LM Studio/vLLM with `Agent(llm="local")` auto-discovery |

## Scope ruling

- **Tracked set:** 31 Tier-1 platforms (after the Q4 2026 governance review and pi's admission, 2026-12-19).
- **Reasonix is included as a historical reference.** It exited the catalog at the Q4 review (upstream archived 2026-11-12; submodule frozen at `4d4700a`, the 2026-09-22 pin). Its schema-2 session log remains the cleanest documented DAG data model in the tracked set, so the session-log report uses it as the reference design and marks it **frozen**.
- **Evidence window:** 2026-09-08 (seed) → 2026-12-25 (15 weeks). The ROADMAP's "re-check at 4 weeks" was due 2026-10-06; the September 15/22 weekly reports plus the November–December reports serve as the re-check evidence.
- **Out of scope:** the governance §7 excluded categories (observability/ops, sandbox infra, voice-first consumer assistants, robotics).

## Deliverables

| Deliverable | Path | Status |
|---|---|---|
| Per-paradigm mini-report P1 — session logs | `docs/reports/emerging-paradigms-session-logs.md` ([中文](emerging-paradigms-session-logs.zh-CN.md)) | ✅ published |
| Per-paradigm mini-report P2 — memory pipelines | `docs/reports/emerging-paradigms-memory-pipelines.md` ([中文](emerging-paradigms-memory-pipelines.zh-CN.md)) | ✅ published |
| Per-paradigm mini-report P3 — subagent observability | `docs/reports/emerging-paradigms-subagent-observability.md` ([中文](emerging-paradigms-subagent-observability.zh-CN.md)) | ✅ published |
| Per-paradigm mini-report P4 — realtime voice | `docs/reports/emerging-paradigms-realtime-voice.md` ([中文](emerging-paradigms-realtime-voice.zh-CN.md)) | ✅ published |
| Per-paradigm mini-report P5 — local models | `docs/reports/emerging-paradigms-local-models.md` ([中文](emerging-paradigms-local-models.zh-CN.md)) | ✅ published |
| Cross-paradigm synthesis + Q4-4 feeder analysis | `docs/reports/emerging-paradigms-synthesis.md` ([中文](emerging-paradigms-synthesis.zh-CN.md)) | ✅ published |
| Matrix update | `architecture/platform_comparison.md` §Part 5 (+ `.zh-CN.md`) | ✅ published |

Each mini-report carries: definition, data model, platform implementations, maturity rating, durability verdict, open questions.

## Method

**Evidence tiers** (every claim cites one):

1. **Code at the pinned submodule commit** — file paths and symbols quoted; the checkout pins are Sept–Dec 2026 (the 7 tracker projects carry 2026-12-25 refs; the others carry their submodule pins).
2. **Weekly submodule digests** (2026-09-08 → 2026-12-25) — movement between pins, release-level facts.
3. **Monthly per-project reports / `docs/LATEST_UPDATES.md`** — month-level narrative.

**Maturity rubric** (applied per paradigm, across the tracked set):

| Level | Definition |
|---|---|
| **L1 — Experimental** | One implementation; new, beta, or flagged |
| **L2 — Emerging** | 2+ platforms ship implementations; data models vary; optional |
| **L3 — Consolidating** | ≥2 independent implementations converge on a shared data-model shape; default-on in at least one platform |
| **L4 — Standard** | Default across the majority of platforms |

**Durability verdict:** **Durable** (survived the 4-week re-check and kept growing through December) · **Emerging** (present and growing, not yet settled) · **Fading** (present but stalling) · **Noise** (did not survive).

## Phases

- [x] **Phase 0 — Source recovery and scope** (2026-12-26): 09-08 seed report, ROADMAP Q4-8, governance §7, matrix structure.
- [x] **Phase 1 — Durability re-check** (2026-12-26): September 15/22 reports + November–December digests.
- [x] **Phase 2 — Per-paradigm mini-reports** (2026-12-26): `emerging-paradigms-{session-logs,memory-pipelines,subagent-observability,realtime-voice,local-models}.md`.
- [x] **Phase 3 — Cross-paradigm synthesis + Q4-4 feeder** (2026-12-26): `emerging-paradigms-synthesis.md`.
- [x] **Phase 4 — Matrix rows** (2026-12-26): adoption matrix in `platform_comparison.md` §Part 5 (EN + ZH); ROADMAP Q4-8 → Completed (reviewed 2026-12-31).

**Commits:** `24d3617` + `cf4f824` (2026-12-26) — research, 12 files. Bilingual publication (`.zh-CN.md` × 7 + status flip): 2026-12-31.

## Constraints and notes

- Submodule worktrees are pinned at older commits (Sept/Oct 2026) for platforms outside the 7-project weekly tracker — code evidence is cited at that pin; later movement comes from digests.
- The 7 tracker projects have fresh 2026-12-25 `origin/*` refs and can be checked directly at `origin/main` / `origin/master` / `origin/dev`.
- Reasonix's local submodule is FROZEN at `4d4700a` by governance §5.0; do not bump its pin.
- `architecture/platform_comparison.zh-CN.md` lags the English in places (December audit); matrix edits must be mirrored in both.
