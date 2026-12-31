# Emerging Paradigms Deep-Dive (Q4-8) — P1: Append-Only DAG Session Logs
**[中文](emerging-paradigms-session-logs.zh-CN.md)** | English

**Report date:** 2026-12-26 · **ROADMAP item:** Q4-8 · **Seed:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五.1
**Verdict:** **Durable** — the pattern outlived its first mover · **Maturity:** **L3 — Consolidating**

> "Session 成为有版本的数据结构" — 2026-09-08 weekly digest

## Definition

A conversation is stored as an **append-only log whose entries carry parent references** — a DAG/tree of messages. *Heads* (named pointers into the graph) select a branch; rewind, fork, compaction, redaction and turn boundaries are markers **appended after** the content they refer to, never rewrites. The transcript a UI reads is a **derived projection**, not the source of truth. The motivating problem is the one Q4-4 measures: long-running agents without a replay-free, forking-capable session model accumulate state that cannot be audited, resumed, or branched.

## Data models (code-level)

### Reasonix — schema-2 `<id>.events.jsonl` (reference design, frozen)

Code: `coding-agents/cli-agents/reasonix` @ `4d4700a` (2026-09-22 pin; upstream archived 2026-11-12; governance §5.0 FROZEN pin) · `internal/agent/session_dag.go`, `docs/SESSION_OWNERSHIP.md`

- `sessionDAGSchemaVersion = 2`; one JSONL line per entry.
- Entry vocabulary is closed: `log · message · patch · system · fork · rewind · select · rename · retire · turn_begin · turn_end · compaction · redact · writer · checkpoint` — unknown entry types are a **hard error** ("the whole vocabulary ships with the schema").
- Every message names its parent. The log starts with one head, `SessionMainHead = "main"`; forks, rewinds and concurrent writers mint head kinds `main | fork | rewind | concurrent`.
- `HeadRef {HeadID, LeafID, LogGeneration, LogOffset}` — a writer's position in the log (the head it extends, that head's leaf message, and the generation/offset it last observed).
- `SessionHead {ID, Kind, Name, ParentHead, ForkFrom, Writer, LeafID, CreatedAt, LastActivity, Retired, Selected, Covered, MessageCount, Turns, Preview}` — the catalog/versions view without replay.
- The selected head is the last `select` marker over a live head, else newest activity. `<id>.jsonl` (transcript) is a **derived cache**; `.event-index.json` mirrors heads for the session catalog without replaying the log.
- Concurrency: writers append, never rewrite/truncate except a **generation rotation under single-writer proof**. A bounded `.jsonl.lock` flock covers saves; `.lease.lock` gates only derived files so a second window can join. A crash between `turn_begin` and `turn_end` is noticed on next open and the incomplete tail is closed with a `rewind` marker, never truncated. A shutdown save that cannot take the lock appends its unsaved tail on a fresh `concurrent` head.
- Migration: format-1 sessions upgrade in place on first save when single-writer is provable; older binaries refuse format 2; `reasonix doctor session <id> --export-v1 PATH.jsonl` rolls back.

### Pi — session tree JSONL (v3)

Code: `coding-agents/cli-agents/pi` @ `23b38e6` (v1.10.0, 2026-12-11; admitted Tier-1 2026-12-19) · `packages/coding-agent/src/core/session-manager.ts`

- `SessionHeader {type:"session", version, id, timestamp, cwd, parentSession?}`; `CURRENT_SESSION_VERSION = 3`.
- `SessionEntryBase {type, id, parentId, timestamp}` — every entry links to its parent.
- Entry types: `message`, `thinking_level_change`, `model_change`, `usage`, `compaction`, `branch_summary`, `custom`, `label`, `session_info`.
- Active context = the path from a `leafId` up `parentId` (`buildSessionPath(entries, leafId, byId)`); forked sessions link via `parentSession`; a `branch_summary` entry summarizes a branch at fork time. Compaction and branch summaries are themselves log entries — history is never rewritten.

### Codex — rollout JSONL + ThreadStore

Code: `coding-agents/cli-agents/codex` @ `8c07694` (2026-10-18 pin) · `codex-rs/thread-store/README.md`, `codex-rs/core/src/session/rollout_reconstruction.rs`, `thread_rollout_truncation.rs`, `app-server-protocol` v2 rollout endpoints

- `ThreadStore::append_items` is the **raw canonical history append API** (it does not infer metadata from item contents); `update_thread_metadata` is the only metadata write (a single literal patch shape).
- `LiveThread` applies the rollout persistence policy and appends canonical history; `ThreadManager` routes loaded/cold threads through one entrypoint; `LocalThreadStore` persists history through **`codex-rollout` JSONL files** and queryable metadata through SQLite; `RolloutRecorder` is the local JSONL writer.
- Fork/revert/resume are first-class app-server thread operations (`ThreadForkResponse`, `ThreadRevertResponse`, `ThreadResumeResponse`), i.e. branch manipulation is an API, not a file edit.

### Lighter evidence — OpenClaw, kimi-code

- **OpenClaw** (`origin/main` 2026-12-25 refs): turn durability work — subagent/background turns survive configuration edits; subagent results survive Gateway restarts without replaying consumed results; append-only provider history preserved through long tool-heavy turns (2026-11-20 digest).
- **kimi-code** @ `4a82a07`: agent-core-v2 session event bus sharded by agent id; completed subagent scopes LRU-evicted (2026-09-15 digest).

## The common shape

| Axis | Reasonix (schema 2) | Pi (v3) | Codex (ThreadStore) |
|---|---|---|---|
| Storage unit | JSONL events (`<id>.events.jsonl`) | JSONL entries | `codex-rollout` JSONL + SQLite metadata |
| Parent link | message → parent message | `parentId` per entry | thread item list + thread metadata |
| Branch pointer | named heads (`main`/`fork`/`rewind`/`concurrent`) + `select` marker | `leafId`; fork via `parentSession` | thread id + fork/revert APIs |
| Mutation | marker entries appended | entries appended (`compaction`, `branch_summary`) | canonical append only; metadata patches separate |
| Projection | `.jsonl` cache + `.event-index.json` | `buildSessionPath(leafId)` | rollout reconstruction / `read_head_for_summary` |
| Concurrency | single-writer proof, generation rotation, `concurrent` head | (not surfaced) | Store trait; local + in-memory backends |

**Convergence:** all three independently converge on four invariants — (1) append-only JSONL, (2) an explicit parent pointer per entry, (3) a separate head/leaf pointer selecting the active branch, (4) a derived, rebuildable projection. **Divergence:** the head representation (named-head DAG vs leaf pointer vs thread id + metadata), and concurrency semantics (Reasonix is the only one documenting multi-writer proof).

## Durability re-check (09-08 → 12-25)

- **09-08** — seed: Reasonix schema-2 on `main-v2`; pin moved to `main-v2` same day (`7a3faaf`).
- **09-15** — Reasonix v1.38.9: "Adopt SessionID-only Desktop persistence", fork from the persisted log. Weekly verdict: "会话持久化与分叉成为 CLI agent 的竞争焦点" — Reasonix SessionID-only persistence, kimi-code subagent scope LRU, Codex thread attachments across fork.
- **09-22** — Reasonix frozen at `4d4700a`; Codex thread attachments retained across forks.
- **11-20** — OpenClaw turn durability; append-only provider history preserved across long Claude CLI turns; subagent results survive Gateway restarts.
- **12-11** — Pi v1.10.0 (session tree v3); admitted Tier-1 2026-12-19.
- **12-25** — Pi and Codex thread stores active; Reasonix kept as the frozen reference implementation.
- **Caveat:** the first mover (Reasonix) was archived upstream 2026-11-12 and exited the catalog at the Q4 review. The *pattern*, not the platform, is what survived — through Pi, Codex, and OpenClaw's turn durability.

## Maturity: L3 — Consolidating

Three independent implementations share the data-model shape; two of them (Pi, Codex) are Tier-1 active platforms where the log is the only session format (default-on). There is still **no shared spec or cross-tool format**.

## Open questions

- Head semantics for concurrent writers are solved only by Reasonix (frozen); will Pi/Codex adopt multi-writer instead of lock-or-fork?
- Does any platform expose the log for external replay (evaluation, audit)? Codex's fork/revert API is the closest.
- Feeds Q4-4: which session infrastructures are mature enough for long-running benchmarks → see `emerging-paradigms-synthesis.md`.
