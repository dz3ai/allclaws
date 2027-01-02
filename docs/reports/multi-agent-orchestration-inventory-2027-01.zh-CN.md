# 多智能体编排特性盘点 — 2027 年 1 月

**日期：** 2027-01-03 · **范围：** 31 个 Tier-1 平台 + Tier-2 条目（MetaGPT、Omnigent、harness 生态）
**目的：** 2026 年 4 月版 [`multi_agent_coordination_research.md`](../../architecture/multi_agent_coordination_research.md) 的刷新——那份文档的平台事实已经过期（MaxClaw/AutoGen 已归档、MetaGPT 已降级、kimi-code 2.0 和 codex 的多智能体完全缺席）。供 1 月 4 日 Q1 评审和 ROADMAP H1-2027 方向 #2 使用。
**[English](multi-agent-orchestration-inventory-2027-01.md)** | 中文

**方法：** 架构文档 + 模式矩阵（`platform_comparison.md` §Part 5）+ 测试框架 agent 模板 + 钉选代码（codex @`8c07694`、zeroclaw `origin/master` 12-25、nanobot @`74942bd19`、agentscope @`976e2ff`、pi @`23b38e6`）+ 周报 2026-09-08 → 2026-12-25。

---

## 1. 谁声称有编排能力，按声明强度分组

### Tier A — 专职编排框架（11 个）

| 平台 | 模式 | 关键机制 | 状态 |
|---|---|---|---|
| **ClawTeam** | 领导者-工作者 swarm | TOML 看板 + `blocked-by` 依赖链自动解锁；文件收件箱 + 广播；可选 ZeroMQ P2P；git worktree 隔离；web 看板 | 休眠（head 12-01）——Q1 评审的 keep-or-cut 对象；**2.7× 并行加速**的声明记录在 `virtual-team/clawteam-lead/S1-T2-multi-task-coordination.md` |
| **HiClaw** | Matrix 上的管理者-工作者 | Docker/K8s 隔离；**subagent 模型路由**——declare → team default → hot-apply → L1-only API（#1294） | 活跃 |
| **GoClaw** | 网关/团队（多租户） | 团队任务只有 owner 或 team lead 能完成（#1693）；agent-v3 开关要 tenant admin；PostgreSQL 工作区 | 活跃（12-25 窗口 25 commits / 27 betas） |
| **CrewAI** | 角色制 crew | 角色/目标/背景故事式任务分配 | 活跃 |
| **LangGraph** | 图编排 | 状态机图、checkpoint | 活跃 |
| **Swarms** | 异步编排 | 并发 agent swarm | 活跃 |
| **OpenAgents** | 分布式网络 | 对等网络 agent | 活跃 |
| **AgentScope** | 事件驱动、流式 | 消息中心总线；`A2AAgent` 一等公民；**chat 模型路由中间件**（+ Jev 分类器） | 活跃（09-08 窗口 31 commits；mcp 2.x 解钉） |
| **praisonai** | Workforce | 多 agent workforce + 层级 crew | 活跃 |
| **Dify** | 可视化工作流 | 画布工作流 + agent 策略、RBAC | 活跃 |
| **rocketride-server** | 节点图管道 | agent/工具节点图、pgvector 状态 | 活跃 |

接近 Tier A 但安静：**MetaGPT**（12-03 起 Tier 2；SOP"软件公司"角色）、**Claw-AI-Lab**（研究管道；休眠）、**Qwen-Agent**（核心带 multi-agent 辅助；休眠观察）。

### Tier B — 单 agent 产品内的 subagent 编排（8 个）——主流模式

| 平台 | 机制（代码级） | 状态 |
|---|---|---|
| **OpenClaw** | coordinator 在项目里启动 worker（#230914）；受信 coordinator 带你的 profile 发 worker 修订（#228350）；带 recheck 控件的 task desktop；subagent turn/结果挺过配置编辑与 Gateway 重启；subagent 答案喂 GPT-Live（#230111） | 活跃，约 400 commits/天 |
| **codex** | 完整的 child-agent 架构：`core/src/agent/` —— spawn/reload 子配置、**角色覆写只减权不扩权**（`role.rs`）、`MultiAgentVersion` 协议类型、逐 agent 的 control/budget；**共享 agent-message-board**（`ext/agent-message-board`，SQLite 频道） | 活跃 |
| **NanoBot** | 八状态 `SubagentStatus` 状态机；私有 child session；后台分支合并回主干（#7604）；未完成结果明确标记（#7595） | 活跃 |
| **Hermes-Agent** | 插件安全的不可变生命周期契约（`subagent_lifecycle.py`，`PUBLIC_CONTRACT_VERSION = 1`，goal/context/result 全带预算）；`delegate_task`；dock steer/stop | 活跃 |
| **IronClaw** | 后台 **receipt spawns + healing sweeps**（v1.4.0）；挂在 turn 生命周期上的 hook | 休眠（release 线） |
| **kimi-code** | agent-core-v2 **scope**：DI × scope 引擎、按 agent id 分片的 session 事件总线、完成 scope 的 LRU 驱逐 | 活跃 |
| **ZeroClaw** | 前台 delegate 的 tool call 进 parent turn（#11730）；**A2A 客户端 crate**（`crates/zeroclaw-a2a` —— wire/client/config），进程外 agent 互调 | 活跃 |
| **agent-zero** | 下属 agent："The superior gives tasks and receives reports; subagents keep their own contexts"（README:236） | 活跃 |

**矩阵修正候选：** 模式矩阵把 IronClaw 和 agent-zero 列为"单代理"——两家的 subagent 特征都被低估（IronClaw 的 receipt spawns；agent-zero 的下属委托）。下次 `platform_comparison.md` 梳理时修。

### Tier C — meta-harness：对 *harness* 的编排（12 月出现的新类别）

- **Omnigent**（Tier 2，2026-12-15 准入）："横跨 Claude Code、Codex、Cursor、Pi、OpenCode、Goose 和自定义 agent 的公共编排层——换 harness 不用重写、在顶层强制策略与沙箱、任意设备实时协作"（六个月 11.8K★）。**meta-harness 浪潮**（12-15/16 扫描观察到 Tierwyn、sMind、PiChamber）的第一个正式代表。治理 §8 的 agent-fleet-manager 排除条款写在这形态出现之前——Tier-2 harness 生态轨道正是为它准备的。

### Tier D — 无编排声明（对照组）

**pi**（刻意极简：只有 session，没有 subagent 原语，没有权限系统）、**aider**、**copilot-cli**、**browser-use**、**SmolAgents**（单 CodeAgent 循环）、**openhuman**（内部有 orchestrator + deep researcher，但不是暴露的多智能体面）、**reasonix**（frozen；单 agent CLI）、**NanoClaw**（单 agent + 容器；治理 §7 排除类别）。

---

## 2. 机制维度（刷新版）

| 平台 | 拓扑 | 任务模型 | 通信 | 隔离 | 控制/可观测 |
|---|---|---|---|---|---|
| ClawTeam | leader → N workers | 看板 + `blocked-by` 链 | 文件收件箱 + 广播；ZeroMQ P2P | git worktree | 看板 + tmux 平铺 + web UI |
| HiClaw | manager → workers（Matrix） | 路由式任务分配 | Matrix 房间 | Docker/K8s | + 逐 agent 模型路由 |
| GoClaw | 网关 → 团队（租户） | 共享任务板，owner/lead 完成 | PostgreSQL + WebSocket | 逐用户工作区 | RBAC、tenant admin |
| OpenClaw | coordinator → workers | task desktop、recheck | 通道/session 路由 | 逐任务 session | turn 持久、重启存活 |
| codex | parent → 角色受限 children | 带 budget 的 steps | agent-message-board（SQLite） | rollout 线程、角色层 | control API（resume/完成/预算） |
| NanoBot | parent ⇄ 后台分支 | task observations | 私有 child session | subagent session | 八状态机、主干合并 |
| Hermes | parent → 委托契约 | 带预算的契约 | dock 快照/事件 | 上下文上限 | 不可变契约、steer/stop |
| IronClaw | parent → 带 receipt 的后台 | healing sweeps | receipt/trace | WASM 沙箱 | turn 级 hook |
| kimi-code | parent → scope | 有界 subagent | 按 agent id 的事件总线 | scope LRU 驱逐 | TUI 批量进度 |
| ZeroClaw | 进程内 delegate + A2A 对端 | delegate 调用 | delegate 事件浮出；**A2A wire** | read policy / grants | parent-turn 可见性 |
| agent-zero | 上级 → 下属 | 任务分解 | 进程内汇报 | 逐下属上下文 | 上级收报告 |
| LangGraph/Dify/rocketride | 图/画布 | 图节点/steps | 图边/状态 | 容器/无 | 节点级检查 |
| AgentScope | 事件总线对等 | 消息驱动 | 消息中心总线 | Docker/E2B | 流式事件 |
| Omnigent | 编排器 → harness | harness 会话 | 实时协作层 | harness 之上的策略 + 沙箱 | 跨 harness 控制台 |

**4 月版之后新增的横切维度：** **逐 agent 模型路由**——HiClaw（declare/team-default/hot-apply）、AgentScope（路由中间件）、kimi-code（scope 内逐 agent 模型）；OpenClaw 把 subagent 答案路由给实时语音模型。"哪个 agent 跑哪个模型"正在变成声明式配置面（09-22 首次标记）。

---

## 3. 相对 4 月基线的变化

1. **Pattern B（spawn-and-delegate）取代 Pattern A 成为主流。** 4 月版 Pattern B 的样板 MaxClaw 已于 2026-12-03 归档；经典编排框架 AutoGen 10 月被上游归档；MetaGPT 降为 Tier 2。与此同时 spawn-and-delegate 已被**八个**产品落地（OpenClaw、codex、NanoBot、Hermes、IronClaw、kimi-code、ZeroClaw、agent-zero）——其中 4 月文档完全没覆盖的最大 CLI 编码 agent（codex）也入场了。
2. **长出了新类别：** meta-harness（Omnigent）——执行单元是*别的 agent 的 harness* 的编排层。治理 §8 的 agent-fleet-manager 排除条款写在这形态出现之前；Tier-2 harness 生态轨道把它吸收了。
3. **agent 间协议走出进程。** AgentScope 把 `A2AAgent` 升为一等公民；ZeroClaw 加了 A2A 客户端 crate。这与 protocol-wars 的结论挂钩（ACP 管 client↔agent、A2A 管 discovery）——多智能体流量开始走同一条轨。
4. **模型路由成为多智能体的一等关注点**（HiClaw、AgentScope、kimi-code）。
5. **pi 以"刻意反例"身份进目录**（12-19）：政策上就不提供任何编排原语。
6. **矩阵行需要修正：** IronClaw 和 agent-zero 的 subagent 特征被低估（见 Tier B）。
7. **验证欠账没变：** 我们唯一一次跨平台多智能体实测是 8 月的 virtual-team 实验；ClawTeam 的 2.7× 是书面声明、未被独立复现；long-run 基准量的是单 harness——`test_framework` 里**不存在编排基准**。

## 4. 去向

- **Q1 评审（2027-01-04）：** ClawTeam 的 keep-or-cut 现在的题面是"保留目录里唯一经实测验证的 leader-worker 标本" vs "裁掉一个范式已被八个活跃产品重新实现的休眠仓库"——无论怎么裁，这份盘点都是证据基础。
- **H1-2027 方向 #2（多智能体编排模式）：** §3(7) 直接给出首批实验：(a) 在 `test_framework` 里加多智能体场景（orchestrator + 2 worker 分工任务），(b) 在当前机台上复现 ClawTeam 的并行加速声明，(c) 若 meta-harness 浪潮持续，把 Omnigent 的 harness 编排作为元层持续跟踪。
- **`platform_comparison.md` 梳理：** 修正 IronClaw/agent-zero 的模式行（EN + ZH）。
