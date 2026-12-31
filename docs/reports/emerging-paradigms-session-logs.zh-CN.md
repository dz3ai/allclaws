# 新范式深度研究（Q4-8）— P1：仅追加 DAG Session Log

**Report date:** 2026-12-26 · **ROADMAP 项:** Q4-8 · **种子:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五.1
**裁决:** **Durable** — 范式活过了它的首发者 · **成熟度:** **L3 — Consolidating**

**[English](emerging-paradigms-session-logs.md)** | 中文

> "Session 成为有版本的数据结构" — 2026-09-08 周报

## 定义

一段对话被存成**条目带父引用的仅追加日志**——消息构成的 DAG/树。*heads*（指向图的命名指针）选中一条分支；rewind、fork、compaction、redaction、turn 边界都是**追加在**其所指内容之后的标记，从不改写。UI 读到的 transcript 是**派生投影**，不是事实源。动机正是 Q4-4 所度量的问题：没有可免重放、可分叉的会话模型的长时运行 agent，会积累无法审计、无法恢复、无法分叉的状态。

## 数据模型（代码级）

### Reasonix — schema-2 `<id>.events.jsonl`（参考设计，frozen）

代码：`coding-agents/cli-agents/reasonix` @ `4d4700a`（2026-09-22 钉选；上游 2026-11-12 归档；治理 §5.0 FROZEN）· `internal/agent/session_dag.go`、`docs/SESSION_OWNERSHIP.md`

- `sessionDAGSchemaVersion = 2`；每条 entry 占一行 JSONL。
- Entry 词表封闭：`log · message · patch · system · fork · rewind · select · rename · retire · turn_begin · turn_end · compaction · redact · writer · checkpoint` — 未知 entry 类型是**硬错误**（"整个词表随 schema 一起发布"）。
- 每条 message 带父引用。日志从唯一 head `SessionMainHead = "main"` 开始；fork、rewind、并发写者铸造 `main | fork | rewind | concurrent` 四种 head。
- `HeadRef {HeadID, LeafID, LogGeneration, LogOffset}` — 写者在日志中的位置（它延伸的 head、该 head 的叶子消息、上次观察到的 generation/offset）。
- `SessionHead {ID, Kind, Name, ParentHead, ForkFrom, Writer, LeafID, CreatedAt, LastActivity, Retired, Selected, Covered, MessageCount, Turns, Preview}` — 免重放的目录/版本视图。
- 选中 head = 指向存活 head 的最后一个 `select` 标记，否则取最新活动。`<id>.jsonl`（transcript）是**派生缓存**；`.event-index.json` 镜像 heads 供目录免重放读取。
- 并发：写者只追加，除"单写者证明下的 generation 轮换"外从不改写/截断。有界 `.jsonl.lock` flock 保护保存；`.lease.lock` 只管派生文件，第二个窗口可以加入。`turn_begin` 与 `turn_end` 之间的崩溃在下次打开时被发现，未完成尾部以 `rewind` 标记收尾，从不截断。关机保存拿不到锁时，把未保存尾部追加到新的 `concurrent` head 上。
- 迁移：format-1 会话在单写者可证明时首次保存即原地升级；旧二进制拒开 format 2；`reasonix doctor session <id> --export-v1 PATH.jsonl` 支持回滚导出。

### Pi — 会话树 JSONL（v3）

代码：`coding-agents/cli-agents/pi` @ `23b38e6`（v1.10.0，2026-12-11；2026-12-19 准入 Tier-1）· `packages/coding-agent/src/core/session-manager.ts`

- `SessionHeader {type:"session", version, id, timestamp, cwd, parentSession?}`；`CURRENT_SESSION_VERSION = 3`。
- `SessionEntryBase {type, id, parentId, timestamp}` — 每条 entry 都链到父节点。
- Entry 类型：`message`、`thinking_level_change`、`model_change`、`usage`、`compaction`、`branch_summary`、`custom`、`label`、`session_info`。
- 活跃上下文 = 从 `leafId` 沿 `parentId` 上溯的路径（`buildSessionPath(entries, leafId, byId)`）；fork 经 `parentSession` 关联；`branch_summary` entry 在分叉时摘要分支。compaction 与分支摘要本身也是日志 entry——历史从不被改写。

### Codex — rollout JSONL + ThreadStore

代码：`coding-agents/cli-agents/codex` @ `8c07694`（2026-10-18 钉选）· `codex-rs/thread-store/README.md`、`codex-rs/core/src/session/rollout_reconstruction.rs`、`thread_rollout_truncation.rs`、`app-server-protocol` v2 rollout 端点

- `ThreadStore::append_items` 是**原始规范历史的追加 API**（不从 item 内容推断元数据）；`update_thread_metadata` 是唯一的元数据写入（单一字面 patch 形态）。
- `LiveThread` 执行 rollout 持久化策略并追加规范历史；`ThreadManager` 把加载/冷线程统一到一个入口；`LocalThreadStore` 经 **`codex-rollout` JSONL 文件**持久化历史、经 SQLite 持久化可查询元数据；`RolloutRecorder` 是本地 JSONL 写者。
- Fork/revert/resume 是一等 app-server 线程操作（`ThreadForkResponse`、`ThreadRevertResponse`、`ThreadResumeResponse`）——分支操作是 API 而非文件编辑。

### 佐证较轻 — OpenClaw、kimi-code

- **OpenClaw**（`origin/main` 2026-12-25 refs）：turn 持久性——subagent/后台 turn 挺过配置编辑；subagent 结果挺过 Gateway 重启且不重放已消费结果；长 turn 中保留仅追加 provider 历史（2026-11-20 digest）。
- **kimi-code** @ `4a82a07`：agent-core-v2 会话事件总线按 agent id 分片；完成态 subagent scope 走 LRU 驱逐（2026-09-15 digest）。

## 共同形态

| 维度 | Reasonix（schema 2） | Pi（v3） | Codex（ThreadStore） |
|---|---|---|---|
| 存储单元 | JSONL events（`<id>.events.jsonl`） | JSONL entries | `codex-rollout` JSONL + SQLite 元数据 |
| 父链接 | message → parent message | 每条 entry 的 `parentId` | thread item 列表 + thread 元数据 |
| 分支指针 | 命名 heads（`main`/`fork`/`rewind`/`concurrent`）+ `select` 标记 | `leafId`；fork 经 `parentSession` | thread id + fork/revert API |
| 变更方式 | 追加标记 entry | 追加 entry（`compaction`、`branch_summary`） | 只允许规范追加；元数据 patch 分离 |
| 投影 | `.jsonl` 缓存 + `.event-index.json` | `buildSessionPath(leafId)` | rollout 重建 / `read_head_for_summary` |
| 并发 | 单写者证明、generation 轮换、`concurrent` head | （未见披露） | Store trait；local + in-memory 后端 |

**收敛：** 三者独立收敛到四个不变量——(1) 仅追加 JSONL；(2) 每条 entry 显式父指针；(3) 独立的 head/leaf 指针选中活跃分支；(4) 可重建的派生投影。**分歧：** head 表示（命名 head DAG vs 叶子指针 vs thread id + 元数据）与并发语义（只有 Reasonix 文档化了多写者证明）。

## 持久性复查（09-08 → 12-25）

- **09-08** — 种子：Reasonix schema-2 上 `main-v2`；当日 pin 前进到 `main-v2`（`7a3faaf`）。
- **09-15** — Reasonix v1.38.9："Adopt SessionID-only Desktop persistence"、从持久化日志分叉。周报裁决："会话持久化与分叉成为 CLI agent 的竞争焦点"——Reasonix SessionID-only persistence、kimi-code subagent scope LRU、Codex thread attachments 跨 fork。
- **09-22** — Reasonix 冻结在 `4d4700a`；Codex thread attachments 跨 fork 保留。
- **11-20** — OpenClaw turn 持久性；长 Claude CLI turn 中保留仅追加 provider 历史；subagent 结果挺过 Gateway 重启。
- **12-11** — Pi v1.10.0（会话树 v3）；2026-12-19 准入 Tier-1。
- **12-25** — Pi 与 Codex thread store 活跃；Reasonix 保留为冻结参考实现。
- **注意：** 首发者（Reasonix）2026-11-12 被上游归档并在 Q4 评审中退出目录。存活的是*范式*而非平台——经由 Pi、Codex、OpenClaw 的 turn 持久性延续。

## 成熟度：L3 — Consolidating

三个独立实现共享数据模型形态；其中两个（Pi、Codex）是 Tier-1 活跃平台且该日志是唯一会话格式（默认开启）。仍**没有共享 spec 或跨工具格式**。

## 开放问题

- 并发写者的 head 语义只有 Reasonix（已冻结）解决；Pi/Codex 会走向多写者还是锁或分叉？
- 有平台把日志开放给外部重放（评测、审计）吗？Codex 的 fork/revert API 最接近。
- 输入 Q4-4：哪些会话基础设施成熟到可以跑长时运行基准 → 见 `emerging-paradigms-synthesis.md`。
