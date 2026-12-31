---
layout: post
title: "Five Paradigm Signals, Fifteen Weeks Later: Three Durable, Two Emerging, Zero Noise"
date: 2026-12-31 09:30:00 +0800
author: Danny Zeng
categories: [Ecosystem Analysis]
tags: [emerging-paradigms, session-log, memory, subagent, realtime-voice, local-models, reasonix, pi, codex, openclaw, nanobot, agentscope, praisonai, hermes-agent, roadmap-q4-8]
---

On September 8, our weekly submodule report recorded something we had never seen before: five unrelated platforms shipped the same architectural ideas in the same week — [the strongest convergence signal the project has recorded](https://github.com/dz3ai/allclaws/blob/main/docs/reports/weekly/2026-09-08-submodule-weekly.md). Reasonix rebuilt its session history as an append-only DAG. Codex layered its memory into an extract→consolidate→retrieve pipeline. Hermes gave subagents a dock with live tail and steer/stop. AgentScope shipped a framework-native realtime voice agent. PraisonAI wired Ollama, LM Studio and vLLM behind one `llm="local"` switch. We parked the five as ROADMAP item Q4-8 with a 4-week recheck — and then the quarter got busy.

Fifteen weeks later the deep-dive is done: code-level, across the 31-platform tracked set, [published bilingually](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-research-plan.md) (every report has a zh-CN twin). The verdict in one line: **three durable, two emerging, zero noise.**

| # | Paradigm | Verdict | Maturity |
|---|---|---|---|
| P1 | Append-only DAG session logs | **Durable** | L3 — consolidating |
| P2 | Layered memory pipelines | **Durable** | L3 — consolidating |
| P3 | Subagent observability | **Durable** | L3 — consolidating |
| P4 | Realtime voice agents | **Emerging** (expanding) | L2 |
| P5 | Local model integration as default | **Emerging** | L2 |

## P1 — the session log outlived its maker

Reasonix's schema-2 session format is still the cleanest documented data model in the tracked set: one JSONL file per session, every message naming its parent, **forks and rewinds appended as markers** rather than rewrites, the human-readable transcript demoted to a derived cache, and a closed entry vocabulary ("the whole vocabulary ships with the schema"). Then Reasonix was archived upstream on November 12, and the pattern was expected to die with it.

It did the opposite. **Pi** — admitted Tier-1 on December 19 — carries a version-3 session tree where every entry links to a `parentId` and compaction and branch summaries are themselves log entries. **Codex** stores canonical history as append-only rollout JSONL behind a `ThreadStore` whose only mutation APIs are `append_items` and a metadata patch — fork and revert are API operations, not file edits. **OpenClaw** spent November making subagent turns and results survive Gateway restarts with append-only provider history intact.

Three independent implementations, four shared invariants: append-only JSONL, a parent pointer per entry, a separate head/leaf pointer selecting the active branch, a rebuildable projection. No shared spec yet — but the shape has converged, and the first mover being a sealed specimen (its frozen driver still scored 9/10 in [the December 22 grid](/allclaws/blog/2026/12/22/protocol-split-inversion/)) did not slow the pattern down at all.

## P2 — memory is a projection of the log

All three September memory implementations are alive, and they converged on the same pipeline from three languages: **extract → consolidate (with a progress cursor) → bounded retrieve**, with provenance attached.

Codex Memory v2 is the most formalized: SQLite tables for per-thread extraction (`stage1_outputs`), a leased job queue, a consolidation-progress row that gates the version experiment, and retrieval fragments that are typed, cited (`MemoryCitation` points back at source threads) and byte-capped. NanoBot's Dream is the file-native counterpoint: a handful of workspace files (SOUL/USER/MEMORY), a monotonic history cursor, and a consolidation prompt with an explicit routing table. IronClaw keys memory curation to the turn lifecycle itself — `AfterTurn` is the only scheduled memory trigger. And the fleet added provenance from both ends: ZeroClaw records which memories each turn injected, while OpenClaw (1,168 memory-topic commits since September) now keeps web text out of trusted memory imports.

The synthesis point: the session log is the immutable evidence; memory is a lossy projection of it. You can audit a memory decision against the log — that combination is new this quarter.

## P3 — you can't approve what you can't see

The subagent story moved from "can spawn" to "can observe and own": Hermes's dock now has plugin-safe, immutable lifecycle contracts with goal/context/result budgets; IronClaw spawns background subagents with receipts and healing sweeps; kimi-code's agent-core-v2 shards its session event bus per agent id and LRU-evicts finished scopes; OpenClaw made subagent results survive Gateway restarts; NanoBot publishes an eight-state subagent status machine and merges finished branches back into the trunk.

The Q4-8 research question asked whether observability correlates with the governance patterns from our Q3-3 enterprise report. It does, visibly: the two platforms with production-grade human-in-the-loop governance (Hermes, IronClaw) are exactly the two that built observability-and-ownership surfaces first. An approval gate cannot ask a human to allow or deny what it cannot show — the owner-inbox approval pattern is observability wearing a governance hat. Where governance is thin (NanoClaw, Nanobot's minimal model), observability is thin too. Correlation, not proven causation — both probably track platform maturity — but the two-excellence gap now has a second axis.

## P4 — voice is where persistence breaks

AgentScope turned its September one-week observation into a full `agentscope.realtime` package: four provider backends (DashScope, Gemini, OpenAI, xAI), a `RealtimeAgent` turn-taking state machine with barge-in and permission-prompted tool calls, VAD, local audio transport, and per-turn latency metrics. OpenClaw expanded its Talk/voice-call surface relentlessly — 325 voice-topic and 72 realtime-topic commits since September — including GPT-Live-1.2 camera input over WebRTC, Gemini Live Duplex 1 caller-first audio, and dedicated-session reuse for inbound realtime consults.

The research question — what breaks when streaming voice meets session/memory — got concrete answers: reconnects need stale-event fencing (AgentScope discards the previous session's terminal events); voice-provider sessions expire while the agent session persists (OpenClaw keeps meeting voice alive across GPT-Live expiry); the persistence boundary is transcript-only ("the audio itself never reaches the view" — so memory cannot reconstruct delivery or interruption); and unaddressed voice in listened groups becomes passive context rather than memory (ZeroClaw). Voice is durable-emerging: still expanding, not yet consolidated, and it is the one paradigm with no shared schema candidate beyond AgentScope's event vocabulary.

## P5 — "local-first" is one platform deep

Every serious harness can now talk to an Ollama endpoint — that is table stakes. The September claim was stronger: local models as a *default* target, with auto-discovery. Fifteen weeks later the full stack exists exactly once: PraisonAI's `local` package discovers running servers via a probe table, resolves with an explicit precedence (a named server that does not answer raises rather than silently substituting), parses capability responses with evidence, and maintains a quirks table for what local models silently get wrong — deliberately "data, never behaviour". ZeroClaw ships a native Ollama provider and fixed its schema quirks; NanoBot makes local endpoints named presets. Nobody copied auto-discovery yet. The paradigm is alive but one platform deep.

## What compounds

The most valuable finding is which combinations stack: **session log × memory** (the log is immutable evidence, memory is an auditable projection of it — Codex and NanoBot both live here); **session log × subagent observability** (children are branches; kimi-code and NanoBot already scope sessions per child); **session log × long-running agents** (resumable, replay-free, forkable state is precisely Q4-4's requirement); and **observability × governance** (you cannot approve what you cannot see). Voice × subagents (OpenClaw routing subagent answers into GPT-Live) and local-capability × memory (context-window facts feed compaction budgets) are earlier on the curve.

## The Q4-4 feeder

The December long-run grid cohort (nanobot, kimi_code, aider, reasonix-frozen, goclaw, hermes, openclaw) is session-capable, but the gap is coverage of platforms whose session model is explicitly branching-aware. The clear feeder candidate is **Pi**: Tier-1, CLI-native, session tree with compaction and branch summaries — and its harness would be the cheapest new driver. Codex has the most formalized session store but stays blocked by its Responses-only wire protocol (a protocol-wars datum we have already recorded). Recommended January experiment from this analysis: **add a restart/fork-resume scenario** to the existing grid rather than a new platform — it exercises the P1 invariants directly.

## Read the reports

Seven documents, bilingual (each has a zh-CN twin): the [research plan](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-research-plan.md), the five per-paradigm reports ([P1 session logs](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-session-logs.md), [P2 memory pipelines](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-memory-pipelines.md), [P3 subagent observability](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-subagent-observability.md), [P4 realtime voice](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-realtime-voice.md), [P5 local models](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-local-models.md)), and the [synthesis with the Q4-4 feeder analysis](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-synthesis.md). The adoption matrix landed in the platform comparison (Part 5, EN + ZH), and ROADMAP Q4-8 is now closed — the twelfth and last H2-2026 research item.

January's open questions, in one breath each: does a shared session-log or memory schema emerge, do voice transcripts become first-class log entries, does local-model discovery escape PraisonAI, and do approval gates and observability surfaces actually share data. The Q1 governance review (January 4) inherits a fully-closed roadmap for the first time in the project's history.
