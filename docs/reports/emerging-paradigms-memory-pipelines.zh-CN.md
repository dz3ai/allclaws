# 新范式深度研究（Q4-8）— P2：Memory 分层管道

**Report date:** 2026-12-26 · **ROADMAP 项:** Q4-8 · **种子:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五.2
**裁决:** **Durable** · **成熟度:** **L3 — Consolidating**

**[English](emerging-paradigms-memory-pipelines.md)** | 中文

> "Memory 分层化 — 抽取-固化-检索管道正在标准化" — 2026-09-08 周报

## 定义

Memory 管道把**原始历史**与**固化知识**分开：从 session 抽取事实（extract）→ 固化/合并/重写/修剪（consolidate）→ 有界检索并注入（retrieve）。09-08 种子点名三个实现：Codex Memory v2、IronClaw AfterTurn curation、NanoBot Dream 两阶段。

## 数据模型（代码级）

### Codex — Memory v2（SQLite + 提示词分阶段）

代码：`coding-agents/cli-agents/codex` @ `8c07694`（2026-10-18 钉选）· `codex-rs/state/memory_migrations/`、`protocol/src/memory_version.rs`、`memory_citation.rs`、`state/src/runtime/memory_readiness.rs`、`core/src/context/memory.rs`

- `0001_memories.sql` 定义管道的持久形态：
  - `stage1_outputs(thread_id PK, source_updated_at, raw_memory, rollout_summary, rollout_slug, generated_at, usage_count, last_usage, selected_for_phase2, selected_for_phase2_source_updated_at)` — **逐线程抽取**（stage 1），按 `source_updated_at DESC` 建索引。
  - `jobs(kind, job_key, status, worker_id, ownership_token, started_at, finished_at, lease_until, retry_at, retry_remaining, last_error, input_watermark, last_success_watermark)` — 带租约、重试、水位线的作业队列。
- `0002_consolidation_progress.sql`：单行进度（`max_thread_count`）——"一次成功的 consolidation 是版本实验的 readiness 边界。" → **consolidation 是独立阶段**。
- 版本化：`memory_version.rs` + `state/src/runtime/memory_versions.rs` + `memory_readiness.rs` — 版本化隔离存储。
- 检索**有类型、有上界**：`core/src/context/memory.rs` — `MemoryContextFragment::{ReadInstructions, ExtractionEvidence}`（角色 `developer`/`user`；content kind `memories.instructions` / `memories.extraction_evidence`；各截断至 8,900 字节，"即便字节很重也压在 10k token 以下"）。
- 引用：`MemoryCitation` / `MemoryCitationEntry`（app-server protocol v2）— 记忆引用其来源线程。
- API 面：`ThreadMemoryMode`、`memory_read`、`memory_reset`、`memory_status`（app-server request processors + 测试）。

### NanoBot — Dream（文件形态、游标驱动）

代码：`nanobot` @ `74942bd19`（2026-10-18 钉选）· `nanobot/agent/memory.py`、`nanobot/templates/agent/dream.md`

- `MemoryStore` 持有少量**规范工作区文件**：`SOUL.md`、`USER.md`、`memory/MEMORY.md`、`memory/.dream_cursor`；历史按 session 追加（`append_history`），游标单调（`_read_cursor_counter`、`_next_cursor`），`read_unprocessed_history(since_cursor)` 喂给固化器，`compact_history()` 尊重 `last_dream_cursor`；写入由 `GitStore` 背书。
- Dream 固化提示词（`dream.md`）：*"You are running Dream. Consolidate the conversation history below into concise, current memory."* 带有**文件路由表**（事实去 SOUL/USER/MEMORY/skills 哪个文件）与**历史属性标签**（`[skip]` 等）作为保留规则——固化策略在提示词层，路由是显式的。
- 持久性信号：2026-12-25 digest — "Dream run history survives gateway restarts (#7582)"。

### IronClaw — AfterTurn curation（挂到 turn 生命周期的调度触发器）

代码：`ironclaw` @ `b0b999d96`（2026-09-10 钉选）· `crates/loop/ironclaw_hooks/src/points/turn.rs`、`crates/contracts/ironclaw_extension_contracts/src/memory.rs`

- `AfterTurnHookContext` — "`AfterTurn` 在一次 turn 的运行到达终态后触发一次"；无主体的运行不会派发 `AfterTurn`（`user_id` 非可选）。
- `MemoryScheduledTrigger::AfterTurn`（唯一的调度型 memory 触发器，`ALL = [AfterTurn]`）——memory curation 是** keyed 到 turn 生命周期的调度操作**，不是内联写入。

### OpenClaw — 自带索引与信任边界的 memory 子系统

代码：`openclaw` `origin/main` @ 2026-12-25（2026-09-01 以来 1,168 个 commit 主题命中 "memory"）

- 2026-09-22 digest：memory 关键词检索 SQL 卸载（#155719）——memory 子系统大到需要自己的查询层。
- 索引生命周期："let the Gateway stop while a memory index build is running (#232463)"、"rebuild the index when a Hugging Face embedding file changes (#232665)" — 有 embedding 支撑的索引，构建与重启相互协调。
- "Memory notes" / "Learn from Memory" 面：修复跨行句子（#231867）与仅大小写/标点变化的引文（#231820）；Gateway 重启后保住 Learn-from-Memory 指令（#231893）；重启导入后 Memory status 保持准确（#231314）；memory-wiki 处理 UTF-8 BOM 后的 frontmatter（#227614）。
- **信任边界**："keep web text from Claude CLI chats out of trusted memory imports (#231628)" — 导入的 memory 按信任分级。

### 其他信号

- **ZeroClaw**（2026-12-25 digest）：`feat(memory): record which memories each turn injected (#13276)` — **注入溯源**逐 turn 记录。

## 共同形态

| 阶段 | Codex Memory v2 | NanoBot Dream | IronClaw |
|---|---|---|---|
| 原始源 | thread rollout | 逐 session 历史 entry + 游标 | turn events |
| 抽取 | `stage1_outputs`（`raw_memory` + `rollout_summary`） | `read_unprocessed_history(since_cursor)` | `AfterTurn` 触发器 |
| 固化 | phase-2 作业 → `consolidation_progress` → 版本化存储 | Dream 提示词：路由表 + 保留标签 | curation sweep（hooks/contracts） |
| 检索 | `ReadInstructions` + `ExtractionEvidence`（字节上界） | `get_memory_context()` / MEMORY.md | memory contracts |
| 溯源 | `MemoryCitation`（来源线程）、usage 计数 | `.dream_cursor`、`[skip]` 标签 | 触发上下文（`user_id`） |

**收敛：** 三者都收敛到**抽取 → 固化（带进度游标/水位线）→ 有界检索**，且注入的 memory 附带溯源。**分歧：** 存储基底（SQLite + 作业队列 vs Markdown 文件 + 游标 vs hook 触发的 sweep）；固化策略（提示词级路由 vs 代码级）；没有共享 schema。

## 持久性复查（09-08 → 12-25）

- **09-08** — 种子：Codex Memory v2（consolidation/read prompts、human-evidence 优先、版本化隔离存储）；IronClaw AfterTurn curation；NanoBot Dream 两阶段。
- **09-22** — OpenClaw memory 关键词检索移出 SQL。
- **12-12** — ZeroClaw provider churn 含 memory 相邻工作；NanoBot memory 性能（`perf(memory): avoid quadratic token recounts when compacting an oversized chat`，12-25 digest）。
- **12-25** — NanoBot Dream 历史挺过 gateway 重启（#7582）；ZeroClaw 记录逐 turn memory 注入（#13276）；Codex app-server 有 `memory_read`/`memory_reset`/`memory_status` API。
- **裁决：** 三个种子实现 15 周后全部活跃；没有平台淡出。

## 成熟度：L3 — Consolidating

三种语言（Rust/SQLite、Python/文件、Rust/hooks）的独立实现共享管道形态；Codex 最形式化（阶段、租约、版本化、引用）。没有跨平台 spec。

## 开放问题

- 各平台会收敛到 **memory read API**（Codex 的 `memory_read`）还是自动上下文注入（NanoBot 的 `get_memory_context`）？
- 溯源（`MemoryCitation`、ZeroClaw 注入记录）是用来评测还是只做调试？
- memory 管道与 session log（P1）如何互动？见 `emerging-paradigms-synthesis.md`。
