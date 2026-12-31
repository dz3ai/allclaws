# 新范式综合分析（Q4-8）

**Report date:** 2026-12-26 · **ROADMAP 项:** Q4-8 · **输入:** 五份 mini-report `emerging-paradigms-{session-logs,memory-pipelines,subagent-observability,realtime-voice,local-models}.md` + 周报 2026-09-08 → 2026-12-25

**[English](emerging-paradigms-synthesis.md)** | 中文

---

## 1. 15 周后的裁决

| # | 范式 | 裁决 | 成熟度 | 种子实现（09-08） | 12-25 状态 |
|---|---|---|---|---|---|
| P1 | 仅追加 DAG session log | **Durable** | **L3 — Consolidating** | Reasonix schema-2 | Reasonix 冻结/归档；范式由 **Pi v3 会话树**、**Codex rollout + ThreadStore**、OpenClaw turn 持久性接棒 |
| P2 | Memory 分层管道 | **Durable** | **L3 — Consolidating** | Codex Memory v2、IronClaw AfterTurn、NanoBot Dream | 三者全部活跃；ZeroClaw 加注入溯源 |
| P3 | Subagent 可观测性 | **Durable** | **L3 — Consolidating** | Hermes dock、IronClaw receipt spawns | 5+ 平台（hermes、ironclaw、kimi-code、openclaw、nanobot）+ ZeroClaw/HiClaw 的面 |
| P4 | Realtime voice agent | **Emerging**（扩张中） | **L2 — Emerging** | AgentScope realtime | AgentScope realtime 包（4 provider）；OpenClaw voice-call/Talk 扩张；ZeroClaw/NanoBot 频道语音 |
| P5 | 本地模型接入成标配 | **Emerging** | **L2 — Emerging** | PraisonAI `llm="local"` | provider 层 Ollama 普及；自动发现/能力/怪癖仍是 PraisonAI 独有 |

**RQ1 答案（持久转变 vs 发布周期噪声？）：** 五个里三个 durable（P1–P3），两个 emerging 且仍在扩张（P4–P5），**没有一个是噪声**。4 周复查（09-15/09-22 digest）已显示每条线在延续而非回退；15 周快照显示 P1–P3 在跨平台固化。

## 2. Session log 与 memory 的数据模型（RQ2）

**它们是同一个设计的两层，不是竞争对手。** session log 是**溯源记录**（仅追加、父链接、可分叉）；memory 管道是架在它上面的**派生知识层**（抽取 → 固化 → 检索）。

| | Session log（P1） | Memory 管道（P2） |
|---|---|---|
| 单元 | 带父指针的 message/entry | 抽出的事实 / 整理后的文档 |
| 不变量 | 仅追加；派生投影可重建 | 有界注入；溯源（`MemoryCitation`、游标） |
| 分叉 | heads / leaf / fork / rewind | 固化是单向的（修剪/合并） |
| 参考实现 | Reasonix schema-2、Pi 树 v3、Codex rollout+ThreadStore | Codex Memory v2、NanoBot Dream、IronClaw AfterTurn |

**交汇点：** Codex 是最清晰的样本——thread rollout 是 session log；`stage1_outputs(thread_id, …, rollout_summary)` + `MemoryCitation` 从 thread 读出。NanoBot：历史 JSONL + 游标 → Dream 读未处理历史。两者都收敛到**"仅追加的原始历史是固化 memory 的证据源"**。

**收敛裁决：** 两个范式各自内部收敛（P1 四不变量；P2 抽取→固化→检索带进度游标），但**都还没有跨平台 schema**。

## 3. Subagent 可观测性 ↔ 治理（RQ3）

Q3-3 报告的结论：治理是双峰的——GoClaw/IronClaw/Hermes 生产级，NanoClaw/Nanobot 隔离够用但治理极薄（"two-excellence gap"）。15 周的证据显示**正相关**：

- 治理领先者中做 subagent 的两家（Hermes、IronClaw）**先建了可观测/所有权面**——Hermes dock 的 steer/stop + 插件安全生命周期契约；IronClaw 的 receipt spawns + healing sweeps。
- **可观测是审批的前提**：gate 没法批准/拒绝看不见的东西；owner 侧的 subagent 结果审批（收件箱）正是两个范式的交点。
- 治理薄的平台可观测也薄（NanoBot：状态枚举 + 结果合并；NanoClaw：无证据）。
- **身份与操舵在合流**：OpenClaw 的"受信 coordinator 带 profile 发 worker 修订"、Hermes 的插件安全生命周期契约，都在管"谁可以 steer"。

注意：是相关不是因果——两者可能都被平台成熟度/体量驱动。

## 4. 流式语音 × 持久化（RQ4）

realtime voice 遇上 session/memory 会坏什么（详见 P4 报告）：

1. **重连 vs 会话身份** — AgentScope 09-15 的修复：重连前发文本、丢弃上一 session 的 terminal events、caller-committed turn 后再请求 response。
2. **语音 provider 会话过期 vs harness 会话寿命** — OpenClaw：GPT-Live 会话过期后保持会议语音在线（#212659）；入站实时咨询复用专用 session（#229278）。
3. **持久化边界只到 transcript** — AgentScope："The audio itself never reaches the view; the transport plays it"——memory/session log 无法还原音频的投递方式或 barge-in。
4. **无人应答的语音变成被动上下文** — ZeroClaw #12201；活跃上下文与持久记忆的边界要显式画。
5. **语音遇上 subagent** — OpenClaw 把 subagent 答案送进 GPT-Live（#230111）：可观测性喂给流。

## 5. 什么会复合

| 组合 | 证据 | 为什么复合 |
|---|---|---|
| **Session log × memory 分层** | Codex（rollout → stage1_outputs → consolidation）；NanoBot（历史游标 → Dream） | 日志是不可变证据；memory 是有损投影。memory 决策可以对照日志审计 |
| **Session log × 长时运行 agent（Q4-4）** | Pi 树会话 + compaction；OpenClaw turn 持久性；Codex thread store | 长跑需要可恢复、免重放、可分叉的状态——正是 P1 的不变量 |
| **Session log × subagent 可观测性** | kimi-code 按 agent 分片的事件总线；NanoBot `subagent_sessions`；Hermes 生命周期契约 | child agent 是分支/子日志；观测它们需要逐 scope 的会话状态 |
| **可观测性 × 治理** | Hermes dock ↔ 两级 HITL；IronClaw receipt spawns ↔ gate pipeline | 看不见的东西批不了 |
| **Realtime voice × subagent 可观测性** | OpenClaw #230111（subagent 答案 → GPT-Live） | 流式界面消费异步 child 结果 |
| **本地模型 × memory** | PraisonAI 能力探测；NanoBot Ollama prompt-cache 指南 | 上下文窗口/tool 能力事实决定 memory 能注入什么 |

## 6. Q4-4 输入分析 — session 基础设施成熟度

**当前 long-run 网格阵容**（2026-12-21/22 网格，70 runs，7 harness × 5 任务 × 2 轮）：`nanobot`、`kimi_code`、`aider`、`reasonix`（frozen）、`goclaw`、`hermes`、`openclaw` —— 另有 `opencode` 作未跟踪参考。`codex` 被排除出网格是 provider 协议原因（只讲 Responses API、不讲 chat-completions），不是 session 基础设施原因。

**各平台 session 基础设施成熟度**（依据：P1 报告）：

| 平台 | Session log | Compaction / 重启存活 | Long-run 契合度 | 建议 |
|---|---|---|---|---|
| **Pi** | 会话树 v3（`parentId`、`leafId`、`parentSession`、`branch_summary`、`compaction`） | compaction 与分支摘要是日志 entry；v1.10.0（12-11） | CLI 编码 agent；12-19 起 Tier-1 | **加入 long-run 网格——价值最高的输入候选** |
| **Codex** | `codex-rollout` JSONL + `ThreadStore`（append_items、fork/revert API） | thread fork/revert/resume 一等；SQLite 元数据 | 被排除（Responses-only）；session 基础设施强 | **只在有 Responses-API 模型档时重进** |
| **OpenClaw** | turn 持久性；subagent 结果挺过 Gateway 重启 | subagent/后台 turn 挺过配置编辑 | 已在网格 | 保留；做重启/疲劳场景 |
| **NanoBot** | 历史日志 + 游标 + Dream；`SubagentStatus` | Dream 历史挺过 gateway 重启（12-25） | 已在网格（12-22 得 10/10） | 保留 |
| **kimi-code** | agent-core-v2 scope + 按 agent 事件总线 | scope LRU 驱逐；session 缓存 | 已在网格（12-22 得 10/10） | 保留 |
| **ZeroClaw** | session UX（`/load-session`）；Rust 二进制 | — | 计划中的可选延伸（未构建） | Q1 观望 |
| **Reasonix** | schema-2 DAG（参考） | 冻结构建；12-22 网格 9/10 | FROZEN driver | 保留为冻结参考 |

**输入裁决：** Q4-4 网格的缺口不在现有 driver 的 session 能力——而在**会话模型显式支持 DAG/分叉的平台的覆盖**。**Pi** 是唯一清晰的输入候选（Tier-1、CLI、会话树 + compaction）。Codex 的 session store 最形式化但被 provider 线协议挡住（这已是 Q4-4 报告里记录的 protocol-wars 数据）。本分析建议的 Q1 实验：**加一个重启/fork-恢复场景**（而非新平台），直接 exercise P1 的不变量。

## 7. Q1 2027 的开放问题

- 会出现共享的 session-log 或 memory schema 吗，还是继续各玩各的？
- 语音转写会成为 session log 的一等 entry 吗？
- 本地模型自动发现会走出 PraisonAI 吗？
- 审批 gate（Q3-3）与可观测面真的共享数据吗（steer/stop 落进日志）？
