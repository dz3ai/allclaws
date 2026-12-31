# Emerging Paradigms Deep-Dive (Q4-8) — P2: Layered Memory Pipelines
**[中文](emerging-paradigms-memory-pipelines.zh-CN.md)** | English

**Report date:** 2026-12-26 · **ROADMAP item:** Q4-8 · **Seed:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五.2
**Verdict:** **Durable** · **Maturity:** **L3 — Consolidating**

> "Memory 分层化 — 抽取-固化-检索管道正在标准化" — 2026-09-08 weekly digest

## Definition

A memory pipeline separates **raw history** from **durable knowledge**: *extract* facts from sessions → *consolidate* (merge, rewrite, prune, route) → *retrieve* and inject them (bounded) back into a context. The September seed named three implementations: Codex Memory v2, IronClaw AfterTurn curation, NanoBot Dream two-phase.

## Data models (code-level)

### Codex — Memory v2 (SQLite + prompted phases)

Code: `coding-agents/cli-agents/codex` @ `8c07694` (2026-10-18 pin) · `codex-rs/state/memory_migrations/`, `protocol/src/memory_version.rs`, `memory_citation.rs`, `state/src/runtime/memory_readiness.rs`, `core/src/context/memory.rs`

- `0001_memories.sql` defines the pipeline's durable shape:
  - `stage1_outputs(thread_id PK, source_updated_at, raw_memory, rollout_summary, rollout_slug, generated_at, usage_count, last_usage, selected_for_phase2, selected_for_phase2_source_updated_at)` — **per-thread extraction** (stage 1), indexed by `source_updated_at DESC`.
  - `jobs(kind, job_key, status, worker_id, ownership_token, started_at, finished_at, lease_until, retry_at, retry_remaining, last_error, input_watermark, last_success_watermark)` — leased job queue with retries and watermarks.
- `0002_consolidation_progress.sql`: singleton progress row (`max_thread_count`) — "A successful consolidation is the readiness boundary for the version experiment." → **consolidation is a distinct stage**.
- Versioning: `memory_version.rs` + `state/src/runtime/memory_versions.rs` + `memory_readiness.rs` — versioned, isolated stores.
- Retrieval is **typed and bounded**: `core/src/context/memory.rs` — `MemoryContextFragment::{ReadInstructions, ExtractionEvidence}` (roles `developer`/`user`; content kinds `memories.instructions` / `memories.extraction_evidence`; each truncated at 8,900 bytes, "capped below 10k tokens even for byte-heavy text").
- Citations: `MemoryCitation` / `MemoryCitationEntry` (app-server protocol v2) — memories cite their source threads.
- API surface: `ThreadMemoryMode`, `memory_read`, `memory_reset`, `memory_status` (app-server request processors + tests).

### NanoBot — Dream (file-based, cursor-driven)

Code: `nanobot` @ `74942bd19` (2026-10-18 pin) · `nanobot/agent/memory.py`, `nanobot/templates/agent/dream.md`

- `MemoryStore` owns a small set of **canonical workspace files**: `SOUL.md`, `USER.md`, `memory/MEMORY.md`, `memory/.dream_cursor`; history is appended per session (`append_history`), cursors are monotonic (`_read_cursor_counter`, `_next_cursor`), `read_unprocessed_history(since_cursor)` feeds the consolidator, `compact_history()` respects `last_dream_cursor`; a `GitStore` backs writes.
- Dream consolidation prompt (`dream.md`): *"You are running Dream. Consolidate the conversation history below into concise, current memory."* It carries a **file routing table** (which facts go to SOUL/USER/MEMORY/skills) and **history attribute tags** (`[skip]` etc.) as retention rules — i.e. consolidation policy is prompt-level, routing is explicit.
- Durability signal: 2026-12-25 digest — "Dream run history survives gateway restarts (#7582)".

### IronClaw — AfterTurn curation (hook-point scheduled trigger)

Code: `ironclaw` @ `b0b999d96` (2026-09-10 pin) · `crates/loop/ironclaw_hooks/src/points/turn.rs`, `crates/contracts/ironclaw_extension_contracts/src/memory.rs`

- `AfterTurnHookContext` — "`AfterTurn` fires once after a turn's run reaches a terminal state"; an actorless run gets no `AfterTurn` dispatch (`user_id` is non-optional).
- `MemoryScheduledTrigger::AfterTurn` (the only scheduled memory trigger, `ALL = [AfterTurn]`) — memory curation is a **scheduled operation keyed to the turn lifecycle**, not an inline write.

### OpenClaw — a memory subsystem with its own index and trust boundary

Code: `openclaw` `origin/main` @ 2026-12-25 (1,168 commit subjects match "memory" since 2026-09-01)

- 2026-09-22 digest: memory keyword search SQL offloaded (#155719) — the memory subsystem is large enough to need its own query layer.
- Index lifecycle: "let the Gateway stop while a memory index build is running (#232463)", "rebuild the index when a Hugging Face embedding file changes (#232665)" — an embedding-backed index with build/restart coordination.
- A "Memory notes" / "Learn from Memory" surface: finish notes whose sentences wrap (#231867) or whose quotation changes case/punctuation (#231820); keep Learn-from-Memory instructions after a Gateway restart (#231893); keep Memory status accurate after a restarted import (#231314); memory-wiki frontmatter after a UTF-8 BOM (#227614).
- **Trust boundary**: "keep web text from Claude CLI chats out of trusted memory imports (#231628)" — imported memory is trust-classified.

### Other tracked signals

- **ZeroClaw** (2026-12-25 digest): `feat(memory): record which memories each turn injected (#13276)` — **injection provenance** recorded per turn.

## The common shape

| Stage | Codex Memory v2 | NanoBot Dream | IronClaw |
|---|---|---|---|
| Raw source | thread rollout | per-session history entries + cursor | turn events |
| Extract | `stage1_outputs` (`raw_memory` + `rollout_summary`) | `read_unprocessed_history(since_cursor)` | `AfterTurn` trigger |
| Consolidate | phase-2 job → `consolidation_progress` → versioned store | Dream prompt: routing table + retention tags | curation sweep (hooks/contracts) |
| Retrieve | `ReadInstructions` + `ExtractionEvidence` (byte-capped) | `get_memory_context()` / MEMORY.md | memory contracts |
| Provenance | `MemoryCitation` (source threads), usage counters | `.dream_cursor`, `[skip]` tags | trigger context (`user_id`) |

**Convergence:** all three converge on **extract → consolidate (with progress cursor/watermark) → bounded retrieval**, with provenance attached to injected memory. **Divergence:** storage substrate (SQLite + job queue vs Markdown files + cursor vs hook-triggered sweep); consolidation policy (prompt-level routing vs code-level); no shared schema.

## Durability re-check (09-08 → 12-25)

- **09-08** — seed: Codex Memory v2 (consolidation/read prompts, human-evidence priority, versioned isolated storage); IronClaw AfterTurn curation; NanoBot Dream two-phase.
- **09-22** — OpenClaw memory keyword search moved off SQL.
- **12-12** — ZeroClaw provider churn includes memory-adjacent work; NanoBot memory performance (`perf(memory): avoid quadratic token recounts when compacting an oversized chat`, 12-25 digest).
- **12-25** — NanoBot Dream history survives gateway restarts (#7582); ZeroClaw records per-turn memory injections (#13276); Codex `memory_read`/`memory_reset`/`memory_status` APIs in the app-server.
- **Verdict:** all three seed implementations active 15 weeks later; no fading platform.

## Maturity: L3 — Consolidating

Three independent implementations in three languages (Rust/SQLite, Python/files, Rust/hooks) share the pipeline shape; Codex is the most formalized (stages, leases, versioning, citations). No cross-platform spec.

## Open questions

- Do platforms converge on a **memory read API** (Codex's `memory_read`) vs automatic context injection (NanoBot's `get_memory_context`)?
- Provenance (`MemoryCitation`, ZeroClaw injection records) is emerging — is it used for evaluation or just debugging?
- How do memory pipelines interact with session logs (P1)? See `emerging-paradigms-synthesis.md`.
