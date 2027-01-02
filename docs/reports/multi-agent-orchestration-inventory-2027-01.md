# Multi-Agent Orchestration Feature Inventory — January 2027

**Date:** 2027-01-03 · **Scope:** 31 Tier-1 platforms + Tier-2 entries (MetaGPT, Omnigent, harness ecosystems)
**Purpose:** refresh of the April 2026 [`multi_agent_coordination_research.md`](../../architecture/multi_agent_coordination_research.md) baseline — that document's platform facts are stale (MaxClaw/AutoGen archived, MetaGPT demoted, kimi-code 2.0 and codex multi-agent absent). Feeds the Q1 review (2027-01-04) and ROADMAP H1-2027 direction #2.
**[中文](multi-agent-orchestration-inventory-2027-01.zh-CN.md)** | English

**Method:** architecture docs + the pattern matrix (`platform_comparison.md` §Part 5) + test-framework agent templates + pinned code (codex @`8c07694`, zeroclaw `origin/master` 12-25, nanobot @`74942bd19`, agentscope @`976e2ff`, pi @`23b38e6`) + weekly digests 2026-09-08 → 2026-12-25.

---

## 1. Who claims orchestration, grouped by claim strength

### Tier A — dedicated orchestration frameworks (11)

| Platform | Pattern | Key mechanisms | Status |
|---|---|---|---|
| **ClawTeam** | Leader-worker swarm | TOML kanban with `blocked-by` auto-unblock; file inboxes + broadcast; ZeroMQ P2P optional; git-worktree isolation; web board | dormant (head 12-01) — keep-or-cut at the Q1 review; claim of **2.7× parallel speedup** documented in `virtual-team/clawteam-lead/S1-T2-multi-task-coordination.md` |
| **HiClaw** | Manager-workers on Matrix | Docker/K8s isolation; **subagent model routing** — declare → team default → hot-apply → L1-only API (#1294) | active |
| **GoClaw** | Gateway/teams (multi-tenant) | Team tasks where only the owner or team lead can complete (#1693); tenant-admin gates for agent-v3 flags; PostgreSQL workspaces | active (25 commits / 27 betas in the 12-25 window) |
| **CrewAI** | Role-based crews | Role/goal/backstory task assignment | active |
| **LangGraph** | Graph orchestration | State-machine graphs, checkpoints | active |
| **Swarms** | Async orchestration | Concurrent agent swarms | active |
| **OpenAgents** | Distributed network | Peer-network agents | active |
| **AgentScope** | Event-driven, streaming | Message-center buses; `A2AAgent` first-class; **chat model-routing middleware** (+ Jev classifier) | active (31 commits in the 09-08 window; mcp 2.x unpinned) |
| **praisonai** | Workforce | Multi-agent workforce + hierarchical crews | active |
| **Dify** | Visual workflow | Canvas workflows + agent strategies, RBAC | active |
| **rocketride-server** | Node-graph pipeline | Graph of agent/tool nodes, pgvector state | active |

Near-Tier-A, catalogued but quiet: **MetaGPT** (Tier 2 since 12-03; SOP "software company" roles), **Claw-AI-Lab** (research pipeline; dormant), **Qwen-Agent** (multi-agent helpers in core; dormant watch).

### Tier B — subagent orchestration inside a single-agent product (8) — the dominant pattern

| Platform | Mechanisms (code-level) | Status |
|---|---|---|
| **OpenClaw** | Coordinator starts workers in a project (#230914); trusted coordinators send worker revisions with your profile (#228350); task desktops with recheck controls; subagent turns/results survive config edits and Gateway restarts; subagent answers feed GPT-Live (#230111) | active, ~400 commits/day |
| **codex** | Full child-agent architecture: `core/src/agent/` — spawn/reload child configs, **role overrides that reduce but never extend parent authority** (`role.rs`), `MultiAgentVersion` protocol type, per-agent control/budgets; **shared agent-message-board** (`ext/agent-message-board`, SQLite channels) | active |
| **NanoBot** | 8-state `SubagentStatus` machine; private child sessions; background branches merge back to trunk (#7604); incomplete results marked (#7595) | active |
| **Hermes-Agent** | Plugin-safe immutable lifecycle contracts (`subagent_lifecycle.py`, `PUBLIC_CONTRACT_VERSION = 1`, goal/context/result budgets); `delegate_task`; dock steer/stop | active |
| **IronClaw** | Background **receipt spawns + healing sweeps** (v1.4.0); turn-keyed hooks | dormant (release line) |
| **kimi-code** | agent-core-v2 **scopes**: DI × scope engine, session event bus sharded per agent id, LRU eviction of finished scopes | active |
| **ZeroClaw** | Foreground delegate tool calls shown in the parent turn (#11730); **A2A client crate** (`crates/zeroclaw-a2a` — wire/client/config) for out-of-process inter-agent calls | active |
| **agent-zero** | Subordinate agents: "The superior gives tasks and receives reports; subagents keep their own contexts" (README:236) | active |

**Matrix correction candidates:** the pattern matrix lists IronClaw and agent-zero as "Single-agent" — both understate shipped subagent features (IronClaw receipt spawns; agent-zero subordination). Fix in the next `platform_comparison.md` pass.

### Tier C — meta-harness: orchestration *of* harnesses (new category, December)

- **Omnigent** (Tier 2, admitted 2026-12-15): "a common orchestration layer over Claude Code, Codex, Cursor, Pi, OpenCode, Goose and custom agents — swap harnesses without rewriting, enforce policies and sandboxing, collaborate in real time" (11.8K★ in six months). First representative of the **meta-harness wave** (Tierwyn, sMind, PiChamber observed at the 12-15/16 scan). Governance §8 excluded agent-fleet managers from Tier 1 — this Tier-2 track exists for exactly this shape.

### Tier D — no orchestration claims (control group)

**pi** (deliberately minimal: sessions only, no subagent primitive, no permission system), **aider**, **copilot-cli**, **browser-use**, **SmolAgents** (single CodeAgent loop), **openhuman** (internal orchestrator + deep researcher, not an exposed multi-agent surface), **reasonix** (frozen; single-agent CLI), **NanoClaw** (single + containers; excluded categories per governance §7).

---

## 2. Mechanism dimensions (refreshed)

| Platform | Topology | Task model | Communication | Isolation | Control/observability |
|---|---|---|---|---|---|
| ClawTeam | leader → N workers | kanban, `blocked-by` chains | file inboxes + broadcast; ZeroMQ P2P | git worktrees | board + tmux tiled view + web UI |
| HiClaw | manager → workers (Matrix) | routed task assignments | Matrix rooms | Docker/K8s | + per-agent model routing |
| GoClaw | gateway → teams (tenants) | shared task boards, owner/lead completion | PostgreSQL + WebSocket | per-user workspaces | RBAC, tenant admin |
| OpenClaw | coordinator → workers | task desktops, rechecks | channel/session routing | session-per-task | durable turns, restart survival |
| codex | parent → role-constrained children | steps w/ budgets | agent-message-board (SQLite) | rollout threads, role layers | control API (resume/completion/budget) |
| NanoBot | parent ⇄ background branches | task observations | private child sessions | subagent sessions | 8-state machine, trunk merge |
| Hermes | parent → delegated contracts | contract w/ budgets | dock snapshot/events | context caps | immutable contracts, steer/stop |
| IronClaw | parent → receipted background | healing sweeps | receipts/trace | WASM sandbox | turn-keyed hooks |
| kimi-code | parent → scopes | scoped subagents | event bus per agent id | scope LRU eviction | batched TUI progress |
| ZeroClaw | in-process delegate + A2A peers | delegate calls | delegate event surfacing; **A2A wire** | read policy / grants | parent-turn visibility |
| agent-zero | superior → subordinates | task decompositions | in-process reports | per-subagent context | superior reports back |
| LangGraph/Dify/rocketride | graph/canvas | graph nodes/steps | graph edges/state | container/None | node-level inspection |
| AgentScope | event bus peers | message-driven | message-center buses | Docker/E2B | streaming events |
| Omnigent | orchestrator → harnesses | harness sessions | real-time collab layer | policies + sandboxing above harness | cross-harness console |

**New cross-cutting dimension since April:** **per-agent model routing** — HiClaw (declare/team-default/hot-apply), AgentScope (routing middleware), kimi-code (per-agent model in scopes); OpenClaw routes subagent answers to a live voice model. "Which agent runs which model" is becoming a declarative surface (first flagged 09-22).

---

## 3. What changed since the April baseline

1. **Pattern B (spawn-and-delegate) took over from Pattern A.** MaxClaw — the April Pattern-B exemplar — was archived 2026-12-03; AutoGen (the classic orchestration framework) was archived upstream in October; MetaGPT was demoted to Tier 2. Meanwhile spawn-and-delegate is now shipped by **eight** products (OpenClaw, codex, NanoBot, Hermes, IronClaw, kimi-code, ZeroClaw, agent-zero), including — new since April — the largest CLI coding agent (codex), which the April document did not cover at all.
2. **A new category exists:** meta-harness (Omnigent) — orchestration whose execution units are *other agents' harnesses*, not agents. Governance §8's agent-fleet-manager exclusion was written before this shape; the Tier-2 harness-ecosystem track absorbed it.
3. **Inter-agent protocols went out-of-process.** AgentScope made `A2AAgent` first-class; ZeroClaw added an A2A client crate. Ties into the protocol-wars finding (ACP owns client↔agent; A2A owns discovery) — multi-agent traffic is starting to ride the same rails.
4. **Model routing became a first-class multi-agent concern** (HiClaw, AgentScope, kimi-code).
5. **pi entered the catalog as the designed counter-example** (12-19): no orchestration primitive at all, by policy.
6. **Matrix rows need fixing:** IronClaw and agent-zero understate their subagent features (see Tier B).
7. **Verification debt unchanged:** the only cross-platform multi-agent run we have is the August virtual-team experiment; ClawTeam's 2.7× claim is documented, not reproduced; the long-run benchmark measures single harnesses — there is **no orchestration benchmark** in `test_framework`.

## 4. Feeds

- **Q1 review (2027-01-04):** the ClawTeam keep-or-cut ruling is now "keep the only verified leader-worker specimen in the catalog" vs "cut a dormant repo whose paradigm has been re-implemented by eight active products" — this inventory is the evidence base either way.
- **H1-2027 direction #2 (Multi-Agent Orchestration Patterns):** concrete first experiments fall out of §3(7): (a) a multi-agent scenario in `test_framework` (orchestrator + 2 workers on a split task), (b) reproduce the ClawTeam parallel-speedup claim on the current rig, (c) track Omnigent's orchestration-of-harnesses as the meta layer if the wave holds.
- **`platform_comparison.md` pass:** correct the IronClaw/agent-zero pattern rows (EN + ZH).
