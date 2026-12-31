# Emerging Paradigms Deep-Dive (Q4-8) — P3: Subagent Observability
**[中文](emerging-paradigms-subagent-observability.zh-CN.md)** | English

**Report date:** 2026-12-26 · **ROADMAP item:** Q4-8 · **Seed:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五.3
**Verdict:** **Durable** · **Maturity:** **L3 — Consolidating**

> "Subagent 从能 spawn 到可观测 — dock/live tail/steer、后台 receipt spawns、owner 收件箱审批" — 2026-09-08 weekly digest

## Definition

The unit of progress is no longer "can spawn a subagent" but **can observe and own it**: live state/transcript for a running subagent, the ability to **steer or stop** it from the parent/user, durable results that survive restarts, and a lifecycle state machine. Observability here means *both* telemetry (snapshot/event stream) and control (steer/stop/cancel) over child agents.

## Implementations (code-level)

### Hermes-Agent — subagent dock, lifecycle contracts, monitors

Code: `hermes-agent` @ `e2f8a07` (2026-09-22 pin)

- `agent/subagent_lifecycle.py` — public, plugin-safe lifecycle API for delegated subagents: **immutable contracts** (not `AIAgent` objects), `PUBLIC_CONTRACT_VERSION = 1`, bounded goal/context/result budgets, terminal retention, hard-interrupt plumbing.
- `hermes_cli/cli_subagent_monitor.py` — CLI monitor for subagent runs.
- Desktop status stack: `apps/desktop/src/app/chat/composer/status-stack/` — `subagent-section.tsx`, `subagent-controls.tsx`, `subagent-transcript.tsx`, `use-subagent-snapshot.ts` (+ their tests), store at `apps/desktop/src/store/subagents.ts`.
- Seed (09-08): CLI/TUI/Desktop three-end **subagent dock** with live tail, steer/stop through the parent, grouped completion returns.

### IronClaw — background receipt spawns + healing sweeps

Code: `ironclaw` @ `b0b999d96` (2026-09-10 pin); 2026-09-08 digest (v1.4.0)

- Subagents moved to the background with **receipt spawns** and **healing sweeps**; `AfterTurn`-style turn lifecycle hooks and durable receipts (`ironclaw_trace_commons` contribution/notice/trace records).
- Reborn event-sourced architecture continued converging through the window.

### kimi-code — agent-core-v2 scopes + per-agent event bus

Code: `coding-agents/kimi-code` @ `4a82a07` (2026-10-18 pin)

- `agent-core-v2` scope engine: completed subagent scopes are **LRU-evicted**; session event bus is **sharded by agent id**; disposed scopes leave the DI graph; swarm cancel no longer crashes the CLI.
- TUI: `apps/kimi-code` subagent event handler / `subagent-activity-store` (tests: `subagent-event-handler.test.ts`, `subagent-activity-store.test.ts`), batched swarm progress rendering (09-15 digest).

### OpenClaw — durable subagent turns

Code: `openclaw` `origin/main` @ 2026-12-25

- 2026-11-20 digest: subagent and background turns survive configuration edits; **subagent results survive Gateway restarts without replaying consumed results**; append-only provider history through long turns.
- 2026-12-25 digest: a coordinator can start workers in a project; trusted coordinators send worker revisions with your profile; task desktops open with explicit recheck controls.

### NanoBot — observable subagent status machine

Code: `nanobot` @ `74942bd19` (2026-10-18 pin) · `nanobot/agent/subagent_status.py`, `subagent_sessions.py`

- `SubagentStatus` dataclass — `state: Literal["queued","running","stopping","done","incomplete","error","cancelled","interrupted"]`, phase checkpoints, owner, timestamps, usage; "Task observations shared by execution and private child sessions".
- 2026-12-25 digest: completed background subagent branches merge back into the trunk (#7604); synchronously-waited subagent results marked when incomplete (#7595).

### Others

- **ZeroClaw** (12-12 digest): a foreground delegate's tool calls are shown in the parent turn (#11730).
- **HiClaw** (09-22 digest): subagent **model routing** — declare → team default → hot-apply → L1-only API (#1294), i.e. subagent configuration as a first-class surface.

## Correlation with governance (Q3-3 research question)

The Q3-3 report (`docs/reports/enterprise-governance-analysis.md`) found a **two-excellence gap**: GoClaw, IronClaw, and Hermes have production-grade governance (credential isolation, HITL approvals, RBAC, identity); NanoClaw and Nanobot have adequate isolation but minimal governance.

The 15-week evidence shows a consistent **correlation between observability and governance**:

- **The governance leaders built the observability surfaces first.** Hermes (two-tier dangerous/hardline + staged write approval) is the subagent-dock platform; IronClaw (composable gate pipeline) built receipt spawns + healing sweeps; both are the two platforms whose subagent work is about *owning* state, not starting it.
- **Observability is the precondition for approval.** A gate cannot ask a human to allow/deny what it cannot show; the "owner inbox" approval pattern in the 09-08 seed is literally subagent output surfaced to the owner.
- **Where governance is thinner, observability is thinner too.** NanoBot's `SubagentStatus` is a status enum and a result-merge path (no steer/stop surface documented); NanoClaw has none in evidence. That matches the two-excellence gap: observability and governance mature together.
- **Identity + steering converge.** OpenClaw's "trusted coordinators send worker revisions with your profile" and Hermes's plugin-safe lifecycle contract both gate *who may steer* — observability work is growing into authorization work.

Caveat: correlation, not causation — both may be driven by platform maturity (same platforms are the oldest/largest codebases).

## Maturity: L3 — Consolidating

Five+ platforms ship some form of durable/observable subagent state (hermes, ironclaw, kimi-code, openclaw, nanobot, plus ZeroClaw/HiClaw surfaces). Shared shape: lifecycle state machine + per-child transcript/event view + parent-side control (steer/stop/terminal-result). No cross-platform standard.

## Durability re-check

- **09-08** — seed: Hermes dock/live-tail/steer; IronClaw receipt spawns + healing sweeps.
- **09-15** — kimi-code agent-core-v2 scope LRU eviction + session event bus sharded by agent id; TUI swarm progress caching.
- **09-22** — HiClaw subagent model routing (declare/team default/hot-apply).
- **11-20** — OpenClaw subagent turns/results survive config edits and Gateway restarts.
- **12-25** — NanoBot subagent branches + incomplete-result marking; ZeroClaw delegate tool calls in parent turn; OpenClaw coordinator workers.
- **Verdict:** growing in breadth every month; durable.

## Open questions

- Will a shared "subagent snapshot" schema appear, or stay per-platform?
- How does steering interact with the session log (P1) — are steer commands log entries?
