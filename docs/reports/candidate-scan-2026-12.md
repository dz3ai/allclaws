# Open-Source Agent Candidate Scan — December 2026

> 2026-12-15 — Web sweep + GitHub-API verification of new open-source agent
> projects, judged against the governance admission criteria
> ([governance.md §3](../governance.md)). Companion edits executed the same
> day: Omnigent Tier-2 section in [agent_harnesses.md](../../architecture/agent_harnesses.md)
> (EN+ZH), Heracles Tier-3 watchlist row in governance §7 (EN+ZH).
> 2026-12-16: scan-day API outage cleared — Frona and OpenHands verified and
> added to the §7 watchlist; Vesper/Ontheia verified and skipped.

---

## Executive Summary

- Roughly 24 candidate names surfaced from the sweep. **4 acted on**: Omnigent → Tier 2 harness ecosystem; Heracles, Frona, OpenHands → Tier 3 watchlist (OpenHands flagged a Q1 admission candidate). 1 already partially covered (QwenPaw); the rest skipped with documented reasons. Verification of the scan-day deferrals completed 2026-12-16.
- The structural finding: a **meta-harness wave** (Omnigent 11.8K★, Tierwyn, sMind, PiChamber) has emerged since the August catalog freeze — orchestration layers that sit *above* coding-agent harnesses. Omnigent is admitted as its first representative.
- **Mobile** surfaced as a form factor AllClaws has never tracked (Heracles, DLA) — too immature to admit today, watched at Tier 3.
- The GitHub API outage at scan time (2026-12-15) was cleared on 2026-12-16 by an hourly retry automation plus a manual sweep — all four deferred candidates verified and ruled (§ Late verification below). The biggest late find: **OpenHands, 95.6K★, MIT — never tracked**, masked by the All-Hands-AI → OpenHands org rename.

## Method

1. Web sweep (English + Chinese queries): new open-source CLI coding agents 2026, Show HN threads (Nov–Dec 2026), self-hosted personal agent platforms, 中文开源智能体 (Nov–Dec 2026).
2. GitHub API verification per candidate: `full_name`, stars, `created_at`, `pushed_at`, license, language (`gh api repos/<owner>/<repo>`).
3. Ruling per [governance §3](../governance.md): the three high-weight criteria (architectural distinctiveness, sustained active development, form-factor fit) plus the §8 exclusion list.

## Rulings

### Omnigent — TIER 2 (harness ecosystem), admitted

| Field | Value (verified 2026-12-15 via GitHub API) |
|---|---|
| Repository | [omnigent-ai/omnigent](https://github.com/omnigent-ai/omnigent) |
| Stars | **11,804** — created 2026-06-11, pushed 2026-12-15 (scan day) |
| License / Language | Apache-2.0 / Python |

Open-source **meta-harness**: a common orchestration layer over Claude Code, Codex, Cursor, Pi, OpenCode, Goose and custom agents — swap harnesses without rewriting, enforce policies and sandboxing, collaborate in real time from any device (upstream README description).

**Why Tier 2, not Tier 1:** §8 excludes agent-fleet managers from full-platform tracking, and Omnigent's form is orchestration-of-harnesses rather than an independent agent runtime. The Tier-2 harness-ecosystem track exists for exactly this shape, and Omnigent is the largest and fastest-moving entry of the new meta-harness category (11.8K★ within six months of creation). Section added to `agent_harnesses.md` (EN+ZH); harness ecosystem count 7 → 8 (README, governance intro, EN+ZH).

**Research value:** a third stance in the guardrail design space — dsh embeds a sandbox seam in-bundle, Pi deliberately ships no permission system, Omnigent enforces policies *above* the harness. Also direct evidence for the protocol-layering thesis (README insight #4): harness invocation is becoming its own protocol layer, exactly as MCP did for tools.

### Heracles — TIER 3 watchlist (MONITOR)

| Field | Value (verified 2026-12-15 via GitHub API) |
|---|---|
| Repository | [theohowie/Heracles](https://github.com/theohowie/Heracles) |
| Stars | 7 — created 2026-10-19, pushed 2026-12-14 |
| License / Language | GPL-3.0 (license flag required at promotion) / Dart |

Android-native AI coding & execution agent: BYOK, root-free PRoot Linux sandbox, multi-model group-chat arena, MCP support, WeChat/Feishu/QQ bot channels.

**Why watch, not skip:** fails traction (7★) and sustained-activity (<2 months old) today, but mobile is an untracked form factor for AllClaws, and the Maxclaw precedent (§3, "a 189-star platform with a novel pattern outranks a dormant 69K-star one") explicitly weights pattern over stars. Watch row added to governance §7; promote only with ~100★+ and 90-day sustained *code* activity.

### QwenPaw — no action (already partially covered)

agentscope-ai/QwenPaw (AgentScope team; v2.3.1-beta, active) is already referenced in `platform_comparison.md` and the weekly reports as HiClaw/AgentTeams' recommended local runtime (since v1.2.3, alongside hermes/deepseek-harness/openhuman worker harnesses). It graduates to a watchlist row only if it decouples from the HiClaw runtime role into an independent platform with its own community.

### Skips (with criterion)

| Candidate | Verified facts | Skip reason |
|---|---|---|
| clido-ai/clido-cli | 7★; created 2026-04-03, last push 2026-05-05 | Dormant 7+ months — fails sustained active development |
| cneuralnetwork/sutra | 10★; created *and* last push 2026-11-05 | Single-day burst — the burst-then-silence red flag (§3) |
| cremind-ai/cremind | 1★; MIT, Python; multi-profile self-hosted personal assistant, MCP, skills | Form fits, but no pattern not already covered by the tracked personal-harness set (openhuman et al.) |
| microsoft/agent-framework | 353★; MIT; pushed 2026-12-15 | Enterprise-automation category already covered (LangGraph, CrewAI, Swarms, AgentScope, Dify…) |
| sMind | self-hosted orchestrator running Claude Code/Codex/Kimi/GLM/OpenCode side by side | §8 exclusion: agent fleet manager |
| PiChamber | desktop/browser/phone session surface for Pi (SDK client) | Client layer, not a standalone platform — form-factor criterion; Pi itself is already queued for Tier-1 promotion |
| Thryd | TUI over Claude Code/OpenCode/Pi/Agy sessions | Frontend layer, same form-factor criterion |
| wuy489934-svg/DLA | 1★; Apache-2.0, Kotlin; Android local-first agent (LLM companion + screen-driving agent) | Same mobile niche as Heracles, less mature — covered by the Heracles watch row |
| agentscope-ai/AgentTeams | API 404 at this org/repo | Resolves to the already-tracked HiClaw upstream (AgentTeams rename) — not a new candidate |

### Dead ends (search-snippet names that 404)

cniska/acolyte · timwuhaotian/killi · makushingu/maxxing-code · avala-ai/agent-code · replit/amuse · future-agi/omega · RISE-X-Lab/OpenCollab · wanxingai/LightAgent — renamed, private, or hallucinated in secondary sources; none verifiable.

### Late verification (2026-12-16 — API recovered via hourly retry job + manual sweep)

**Frona — TIER 3 watchlist (MONITOR), BSL license flag**

| Field | Value (verified 2026-12-16 via GitHub API + README) |
|---|---|
| Repository | [fronalabs/frona](https://github.com/fronalabs/frona) |
| Stars | 203 — created 2026-02-28, pushed 2026-12-12; monthly CalVer releases (v2026.12.0 shipped 2026-12-15) |
| License / Language | **BSL 1.1 (Business Source License — source-available, NOT open source)** / Rust |

Self-hosted personal AI assistant whose README verifies several patterns absent from the tracked claw set: **one policy language drives both tool authorization and sandbox rules** (per-principal Linux sandboxes with policy-driven syscall filtering, spawned/reaped on demand — no per-agent containers, no daemon); **dual-LLM dispatch on inbound** (untrusted channel messages routed to a quarantined LLM with a restricted tool registry — prompt-injection defense); **MCP bridge mode** (a single `mcpctl` CLI advertised to the LLM instead of every MCP tool — a token-saving adapter worth tracking regardless of admission); ontology-backed PKM memory with an inspectable knowledge graph. It ships an upstream comparison page against OpenClaw and Hermes — it positions itself directly in the claw-ecosystem space.

**Ruling:** architecturally significant and actively developed, but BSL 1.1 fails this scan's *open-source* scope, and 203★/9.5 months is modest traction. Tier 3 with the license flag mandatory (§3 license criterion); re-evaluate at Q1 on traction trajectory and any license change (BSL conversion date / relicense). The policy-engine stance completes the guardrail map alongside dsh (in-bundle seam), Pi (no permission system) and Omnigent (orchestration-level enforcement): Frona is the first tracked-candidate example of *authorization and isolation in one language*.

**OpenHands — TIER 3 watchlist, Q1 admission candidate**

| Field | Value (verified 2026-12-16 via GitHub API) |
|---|---|
| Repository | [OpenHands/OpenHands](https://github.com/OpenHands/OpenHands) (formerly All-Hands-AI — the org rename is why the Q4 review's sweep 404'd past it) |
| Stars | **95,599** — created 2024-03-13, pushed 2026-12-15 |
| License / Language | MIT / TypeScript |

The Devin-lineage AI-driven development platform — absent from the catalog entirely until this scan. Independent agent runtime (event-stream architecture, sandboxed execution runtime, browser control; GUI + CLI + cloud). Traction exceeds every tracked platform except Pi and dsh.

**Ruling:** not admitted from a scan — two governance questions must resolve first, both queued for Q1 via a §7 watchlist row: (1) the **§8 scope question** — is a Devin-style dev platform an excluded "ADE" or a standalone agent platform with an independent runtime?; (2) the **category check** — CLI coding agents (3 slots; aider held; Pi's promotion already queued), external frameworks, or a new dev-agent-platform lane. If both resolve favorably, run the §9 admission checklist.

**Vesper — SKIP (now verified).** 6★, created 2026-11-10, MIT, Python — one month old; fails traction and sustained activity; generic coding-agent form in a covered category.

**Ontheia — SKIP (now verified).** 13★ over 8 months (created 2026-04-09, pushed 2026-12-08), AGPL-3.0, TypeScript — multi-user enterprise/hybrid posture, category covered; AGPL would have required a license flag regardless.

## The meta-harness wave (context)

Four independent projects in this shape appeared within the scan window: Omnigent (11.8K★), Tierwyn (HN, MIT, "meta-harness/command-centre"), sMind (orchestration of coding CLIs), PiChamber (session surface across devices). All postdate the August 2026 catalog freeze. AllClaws already formalized the harness as a first-class evolvable object (HarnessX, arXiv:2606.14249 — README insight #5); the wave is the ecosystem converging on the same conclusion from the tooling side. Omnigent is tracked as the representative; the others sit below the traction bar or behind the §8 form-factor exclusions.

---

*Part of: AllClaws Personal AI Agent Ecosystem Research. Criteria and tier rules: [docs/governance.md](../governance.md) §2, §3, §8.*
