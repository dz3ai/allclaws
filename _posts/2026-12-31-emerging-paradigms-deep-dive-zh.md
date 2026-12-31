---
layout: post
title: "五个范式信号，十五周之后：三个活下来了，两个还在长，零个是噪声"
date: 2026-12-31 09:30:00 +0800
author: Danny Zeng
categories: [Ecosystem Analysis]
tags: [emerging-paradigms, session-log, memory, subagent, realtime-voice, local-models, reasonix, pi, codex, openclaw, nanobot, agentscope, praisonai, hermes-agent, roadmap-q4-8]
---

9 月 8 日，我们的 submodule 周报记下了一件此前从没出现过的事：五个互不相干的平台，在同一周里各自交付了同一个架构想法——[这是本项目记录到的最强趋同信号](https://github.com/dz3ai/allclaws/blob/main/docs/reports/weekly/2026-09-08-submodule-weekly.md)。Reasonix 把会话历史重写成仅追加 DAG；Codex 把 memory 分层成抽取→固化→检索管道；Hermes 给 subagent 装了带 live tail 和 steer/stop 的 dock；AgentScope 交付了框架原生的 realtime voice agent；PraisonAI 把 Ollama、LM Studio、vLLM 接到一个 `llm="local"` 开关后面。我们把五个信号记进 ROADMAP 的 Q4-8，约定 4 周后复查——然后这个季度就忙起来了。

十五周后，深度研究做完了：代码级核查、覆盖 31 个 Tier-1 平台、[双语发布](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-research-plan.md)（每份报告都有中文版）。裁决一句话：**三个活下来了，两个还在长，零个是噪声。**

| # | 范式 | 裁决 | 成熟度 |
|---|---|---|---|
| P1 | 仅追加 DAG session log | **Durable** | L3 — 整合中 |
| P2 | Memory 分层管道 | **Durable** | L3 — 整合中 |
| P3 | Subagent 可观测性 | **Durable** | L3 — 整合中 |
| P4 | Realtime voice agent | **Emerging**（扩张中） | L2 |
| P5 | 本地模型接入成标配 | **Emerging** | L2 |

## P1 — 范式比平台活得久

Reasonix 的 schema-2 会话格式至今仍是跟踪集里文档化最完整的数据模型：每个会话一个 JSONL 文件，每条消息带父引用，**fork 和 rewind 是追加进去的标记**，不是改写；人读的 transcript 降级为派生缓存；entry 词表封闭（"整个词表随 schema 一起发布"）。然后 11 月 12 日，Reasonix 被上游归档——按惯例，这个范式该陪葬了。

它没有。**Pi**——12 月 19 日准入 Tier-1——带着 v3 会话树来了：每条 entry 挂 `parentId`，compaction 和分支摘要本身就是日志条目。**Codex** 把规范历史存成仅追加的 rollout JSONL，外面套一个 `ThreadStore`：唯一的写操作是 `append_items` 和元数据 patch，fork 和 revert 是 API 操作，不是文件编辑。**OpenClaw** 用整个 11 月让 subagent turn 和结果挺过 Gateway 重启，provider 历史保持仅追加。

三个独立实现，四条共同不变量：仅追加 JSONL；每条 entry 带父指针；单独的 head/leaf 指针选中活跃分支；投影可以重建。共享 spec 还没有——但形态已经收敛了。首发者被封成标本（它那个冻结 driver 在[12 月 22 日的网格](/allclaws/blog/2026/12/22/protocol-split-inversion/)里还拿了 9/10），完全没拖慢范式本身的扩散。

## P2 — memory 是日志的投影

9 月的三家 memory 实现，15 周后全部活着，而且用三种语言收敛到了同一条管道：**抽取 → 固化（带进度游标）→ 有界检索**，注入的记忆都带溯源。

Codex Memory v2 最形式化：SQLite 里放逐线程抽取表（`stage1_outputs`）、带租约的作业队列、一道给版本实验把关的 consolidation 进度行；检索片段有类型、有引用（`MemoryCitation` 指回来源线程）、按字节封顶。NanoBot 的 Dream 是文件原生的对照样本：几个工作区文件（SOUL/USER/MEMORY）、一个单调递增的历史游标、一条带显式路由表的固化提示词。IronClaw 干脆把 curation 挂在 turn 生命周期上——`AfterTurn` 是唯一的调度型 memory 触发器。舰队还从两头补上了溯源：ZeroClaw 记录每个 turn 注入了哪些记忆；OpenClaw（9 月以来 1,168 个 memory 主题提交）开始把网页文本挡在受信 memory 导入之外。

综合报告里最值钱的一句话：session log 是不可变证据，memory 是它的一份有损投影。memory 的每个决定都可以拿日志对账——这个组合是这个季度新长出来的。

## P3 — 批不了的，是因为看不见

subagent 的故事从"能 spawn"走到了"能观测、能负责"：Hermes 的 dock 现在有插件安全、不可变的生命周期契约，goal/context/result 全带预算；IronClaw 的后台 subagent 拿 receipt 回执，配 healing sweeps 自愈；kimi-code 的 agent-core-v2 按 agent id 给事件总线分片，完成的 scope 走 LRU 驱逐；OpenClaw 让 subagent 结果挺过 Gateway 重启；NanoBot 公开一台八状态 subagent 状态机，跑完的分支合并回主干。

Q4-8 的研究问题问的是：可观测性和 Q3-3 企业治理报告里的治理模式相关吗？相关，而且看得见：两家有生产级人机协同治理的平台（Hermes、IronClaw），恰好就是先做可观测/所有权面的两家。审批 gate 没法让人批准一个看不见的东西——owner 收件箱审批，本质就是戴着治理帽子的可观测性。治理薄的地方（NanoClaw、Nanobot 的极简模型），可观测也薄。相关不等于因果——两者大概率都被平台成熟度驱动——但 two-excellence gap 现在多了一条轴。

## P4 — 语音是持久化先坏掉的地方

AgentScope 把 9 月的单周观察长成了一个完整的 `agentscope.realtime` 包：四个 provider 后端（DashScope、Gemini、OpenAI、xAI），一台带 barge-in 和权限确认 tool call 的 `RealtimeAgent` 话轮状态机，VAD、本地音频传输、逐 turn 延迟指标。OpenClaw 的 Talk/voice-call 面扩张得凶——9 月以来 325 个 voice 主题、72 个 realtime 主题提交——包括 GPT-Live-1.2 摄像头走 WebRTC、Gemini Live Duplex 1 的 caller-first 音频、入站实时咨询的专用 session 复用。

研究问题——流式语音遇上 session/memory 会坏什么——拿到了具体答案：重连要隔离旧事件（AgentScope 丢弃上一 session 的 terminal events）；语音 provider 的会话会过期而 agent 会话还在（OpenClaw 让会议语音挺过 GPT-Live 过期）；持久化边界只到 transcript（"声音本身永远不进视图"——memory 无法还原这句是被说出来的还是被打断的）；群聊里没人应答的语音变成被动上下文而不是记忆（ZeroClaw）。语音是 durable-emerging：还在扩张，尚未固化，而且它是唯一一个除了 AgentScope 事件词表之外连共享 schema 候选都没有的范式。

## P5 — "本地优先"只有一家做深了

现在每个正经 harness 都能连上 Ollama——这是及格线。9 月的说法更狠：本地模型成为*默认*目标，带自动发现。十五周后，完整栈只存在一份：PraisonAI 的 `local` 包用探测表发现正在运行的服务，按显式优先级解析（指名的服务不响应就报错，绝不悄悄换一个），带证据地解析能力响应，还维护一张"本地模型会悄悄做错什么"的怪癖表——刻意"只产数据，不做行为"。ZeroClaw 交付了原生 Ollama provider 并修掉了 schema 怪癖；NanoBot 把本地端点做成具名预设。但还没有人抄自动发现。范式活着，但目前只有一家做深。

## 什么会复合

最值钱的发现是哪些组合能叠加：**session log × memory**（日志是不可变证据，memory 是可对账的投影——Codex 和 NanoBot 都住在这里）；**session log × subagent 可观测性**（child 就是分支；kimi-code 和 NanoBot 已经按 child 划分会话）；**session log × 长时运行 agent**（可恢复、免重放、可分叉的状态正是 Q4-4 的要求）；**可观测性 × 治理**（批不了的，是因为看不见）。语音 × subagent（OpenClaw 把 subagent 答案送进 GPT-Live）和本地能力 × memory（上下文窗口事实喂压缩预算）还在曲线早期。

## Q4-4 的输入

12 月 long-run 网格阵容（nanobot、kimi_code、aider、reasonix 冻结版、goclaw、hermes、openclaw）session 能力都够，缺口在于：会话模型显式支持分叉的平台还没进网格。最清晰的输入候选是 **Pi**：Tier-1、CLI 原生、带 compaction 和分支摘要的会话树——而且它的 driver 会是最便宜的新增。Codex 的 session store 最形式化，但被 Responses-only 的线协议挡着（这个 protocol-wars 数据我们已经记过档）。本分析建议的一月实验：**不加新平台，给现有网格加一个重启/fork 恢复场景**——直接 exercise P1 的四条不变量。

## 读报告

七份文档，双语（每份都有中文版）：[研究计划](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-research-plan.md)，五份逐范式报告（[P1 session log](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-session-logs.md)、[P2 memory 管道](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-memory-pipelines.md)、[P3 subagent 可观测性](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-subagent-observability.md)、[P4 realtime voice](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-realtime-voice.md)、[P5 本地模型](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-local-models.md)），以及[带 Q4-4 输入分析的综合报告](https://github.com/dz3ai/allclaws/blob/main/docs/reports/emerging-paradigms-synthesis.md)。采用矩阵落在平台对比的 Part 5（EN + ZH），ROADMAP Q4-8 就此关闭——这是 H2-2026 的第十二个、也是最后一个研究项。

一月悬而未决的问题，一口气念完：session-log 和 memory 会长出共享 schema 吗；语音转写会成为日志一等 entry 吗；本地模型自动发现会走出 PraisonAI 吗；审批 gate 和可观测面真的共享数据吗。Q1 治理评审（1 月 4 日）接手的是一个史上第一次全部关闭的路线图。
