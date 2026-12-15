# Open-Source Agent Candidate Scan — December 2026

> 2026-12-15 — Web sweep + GitHub-API verification of new open-source agent
> projects, judged against the governance admission criteria
> ([governance.md §3](../governance.md)). Companion edits executed the same
> day: Omnigent Tier-2 section in [agent_harnesses.md](../../architecture/agent_harnesses.md)
> (EN+ZH), Heracles Tier-3 watchlist row in governance §7 (EN+ZH).

---

## Executive Summary

- Roughly 24 candidate names surfaced from the sweep; 7 were API-verified in full. **2 acted on** (Omnigent → Tier 2 harness ecosystem, Heracles → Tier 3 watchlist), 1 already partially covered (QwenPaw), the rest skipped or deferred with documented reasons.
- The structural finding: a **meta-harness wave** (Omnigent 11.8K★, Tierwyn, sMind, PiChamber) has emerged since the August catalog freeze — orchestration layers that sit *above* coding-agent harnesses. Omnigent is admitted as its first representative.
- **Mobile** surfaced as a form factor AllClaws has never tracked (Heracles, DLA) — too immature to admit today, watched at Tier 3.
- A GitHub API outage (EOF / TLS handshake failures) blocked final verification of Frona, Vesper, Ontheia and OpenHands at scan time — re-check queued for the next monthly cycle.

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

### Pending re-check (GitHub API outage — next monthly cycle)

- **fronalabs/frona** — self-hosted personal agent platform, single Rust engine + **single policy language**, v2026.5.0 released 2026-05-10. The policy-language angle could be architecturally distinctive (declarative governance for a personal agent). Priority 1 of the pending set.
- **Kernel-Hunter/vesper** — MIT terminal + desktop coding agent, Show HN 2026-12-08 ("plans, edits, checks its work, undoes, reviews diffs; MCP, skills, 17 providers or offline with Ollama"). The CLI-agent category already holds 3 slots (aider, copilot-cli, codex) with Pi's promotion pending — likely skip unless the API reveals a distinctive pattern.
- **Ontheia/ontheia** — self-hosted, multi-user, MCP-native, skills/artifacts, GDPR-by-design. Enterprise/hybrid posture; category covered — likely skip.
- **OpenHands** (org formerly All-Hands-AI; first spelling 404s, retry hit the outage) — long-running major dev-agent platform, absent from the catalog entirely. Worth one verification: if alive and active, it is a candidate for the CLI/dev-agent category discussion at Q1, not an emergency admission.

## The meta-harness wave (context)

Four independent projects in this shape appeared within the scan window: Omnigent (11.8K★), Tierwyn (HN, MIT, "meta-harness/command-centre"), sMind (orchestration of coding CLIs), PiChamber (session surface across devices). All postdate the August 2026 catalog freeze. AllClaws already formalized the harness as a first-class evolvable object (HarnessX, arXiv:2606.14249 — README insight #5); the wave is the ecosystem converging on the same conclusion from the tooling side. Omnigent is tracked as the representative; the others sit below the traction bar or behind the §8 form-factor exclusions.

---

*Part of: AllClaws Personal AI Agent Ecosystem Research. Criteria and tier rules: [docs/governance.md](../governance.md) §2, §3, §8.*
