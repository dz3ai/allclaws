# Agent 框架与工具链

**[English](agent_harnesses.md)** | [中文](agent_harnesses.zh-CN.md)

> 用于大规模运行基于 CLI 的 AI 代理的基础设施和工具。与提供 AI 能力的代理平台不同，框架提供执行、协调和可观测性层。

---

## 概述

Agent 框架位于代理平台的**下方**：

```
┌─────────────────────────────────────────────────────────────┐
│  Agent Platforms (OpenClaw, ClawTeam, SmolAgents, etc.)    │
│  - 提供 AI 能力、工具和代理逻辑                              │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  Agent Harnesses & Toolchains (本文档)                      │
│  - 执行运行时、协调、可观测性                                │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  Foundation (LLM APIs, MCP, Docker, Git)                   │
└─────────────────────────────────────────────────────────────┘
```

**跟踪的生态系统（9 个条目；计 8 个——Pi 作为 Tier-1 谱系保留）：**
- **UltraWorkers 工具链** — Rust + Node.js 自主开发系统
- **Darwin Agent HarnessX** — Python agent harness foundry，具有可组合处理器和进化引擎
- **OmniCoreAgent** — Python 生产级 agent harness，MCP + memory + subagents
- **Harmonist** — Python 便携式多 agent 编排，机械化协议强制执行
- **SIA** — Python 自改进 AI 框架，harness + 权重双重改进
- **DeepSeek Harness (dsh)** — DeepSeek 官方 TypeScript 插件树 harness，基于 Cordis 组合框架（2026 年 8 月新增；**2027-01-02 准入 Tier 2**）
- **Pi** — Earendil Works 的 TypeScript 自扩展编程 agent harness（2026 年 8 月新增；**2026-12-19 晋升为 Tier-1 平台 #31**——完整条目见 platform_comparison.md）
- **Omnigent** — Python meta-harness，在统一策略/协作层下编排 Claude Code、Codex、Cursor、Pi、OpenCode、Goose 及自定义 agent（2026 年 12 月新增）
- **ChatDev** — OpenBMB 的 Python 多代理 SOP 角色扮演框架：「虚拟软件公司」模式（2027 年 1 月新增；**Tier 2——2027-01-02 准入**）

---

## DeepSeek Harness (dsh) 与 Pi — 2026 年 8 月新增

两大 2026 年 8 月评估的 harness 候选（Q4-7 类别缺口闭合），代表组合哲学的两个极端：

| 维度 | **DeepSeek Harness (dsh)** | **Pi** |
|------|------|------|
| 出品方 | DeepSeek 官方（模型厂商第一方 harness） | Earendil Works（badlogic 主导，mitsuhiko 为第二贡献者） |
| 发布 | 2026-08-13，4 天 158.8K 星；v0.1.0-rc.7 | 2025-08，一年 93.0K 星；正式 npm 多包发布 |
| 哲学 | *「一切皆插件」*——Cordis 组合框架（时空可组合性论文），无特权核心 | *「自扩展编程 agent」*——稳定核心 + TS 扩展模块在边缘生长 |
| 扩展模型 | 插件树 + 三类事件域（session/agent/capability），waterfall 事件强制 `next()` 委托 | `pi.registerTool()` / 事件订阅 / `ctx.ui` 自定义 TUI / `pi.appendEntry()` 持久化 |
| 状态管理 | append-only SessionEvent log，「model-visible means logged」运行时不变式；turn/step 显式状态机 | appendEntry + session-manager，tree 分支导航 |
| 护栏 | sandbox backend 缝隙 + approval policy（base bundle 内置） | **刻意不内置权限系统**——三种容器化模式外置隔离（Gondolin micro-VM / Docker / OpenShell） |
| 上下文 | prompt 分段装配 + `agent/pre-step` 可重写/拒绝输入 | 结构化压缩 + 分支摘要；**压缩请求禁用 prompt-cache 写**（cache 意识最细） |
| 遥测 | telemetry 插件 | pi-telemetry 包——vendor-neutral 契约 + 一致性测试 |
| 成熟度风险 | rc 版本，官方承诺破坏性变更 | 一年生产打磨，供应链加固（依赖钉死精确版本） |

**对 AllClaws 的意义**：dsh 是「harness 成为独立学科」的最强证据——前沿模型厂商断定差异化在 harness 层而非模型层；其组合代数把 HarnessX 理论化的替换属性工程化。Pi 代表应用极：在生产打磨最薄弱处（压缩细节、遥测契约、自扩展）恰好最深。两者的权限立场（缝隙内置 vs 刻意外置）恰好张开了 A2 护栏设计空间。**均为 Q4-7 harness 类别候选**：dsh 为组合形式化（MONITOR 级，rc 未稳），Pi 为扩展实用主义（可直接 TRACK）。（2027-01-02 更新：dsh 已以 Tier 2 准入，见下方准入注记，MONITOR 级措辞就此作废。）

> **2026 年 10 月刷新（dsh）**：上线七周，dsh 达 **244.5K★ / 29.3K fork**（较 8 月 17 日评估 +85.7K★），但 1.0 门槛仍未过——全部发布皆为预发布：v0.1.3-alpha（9-04）→ v0.1.7-rc.2（9-24）→ **v0.2.0-rc.1/rc.2**（9-28/29）→ v0.2.1-alpha.1（10-03）。窗口内两个架构级动作：**(1)** 实验性 **Claude Code Mods 桥**（10-02/03）——首个跨 rival harness 生态的直接兼容层，官方定位为「验证 Mods API 大致是 dsh 插件能力子集」；**(2)** 插件管理新增**「让 Agent 创建插件」**——dsh 采纳了 Pi 的核心命题（自扩展），两大 harness 候选正在趋同。0.2.0 还把自动化任务改为可选插件包（自证「一切皆插件」）、新增 Windows 沙箱权限诊断技能与「重试先核实副作用」的工具调度语义。治理：**维持 Tier 3，等 1.0**；以上数据交 Q4 评审（约 2026-10-13）。八月快照保留于英文版存档。

> **2027-01-02：dsh 以 Tier 2 准入（Q1 2027 评审）。** 既定的「1.0 时 Tier 3 → Tier 2」触发器被超越：1.0 门槛本为防范预发布波动而设，但生态规模已压过它——**304,068★**（2027-01-02 核实；2026-12-03 评审时为 290.5K）、MIT、每日推送，且第三方生态成形：`awesome-dsh-plugin`（27.4K★）、`dataelement/dsh-desktop`（19.4K★，第三方桌面版）、`dsh-tauri/deepseek-harness-desktop`（3.8K★）。无稳定版的告诫如实保留：最新为 dsh-v0.4.1-alpha.2（2027-01-01），此前 v0.4.0-rc.1/rc.2（12-26/29）、v0.3.0-rc.5（12-23）——发布列车已加速至近乎每日。仓库已换组织：hermes/deepseek-harness → **deepseek-ai/deepseek-harness**（旧 URL 404）。本节自 2026 年 10 月起持续维护，准入是对既有覆盖的正式化而非新增。下方 2026 年 10 月刷新保留存档。

> **2026 年 10 月刷新**：Pi 越过 8 月评估观察的两道门槛——**v1.0.0 于 2026-10-01 发布**（本文件既定的晋升触发器，参照 dsh「1.0 时 Tier 3 → Tier 2」规则），随后 5 天内 v1.0.1–1.0.4、每日推送；星标 **93.0K → 112.9K**（约 7 周 +19.9K）、fork 14.3K，下游生态成形（`awesome-pi-agent` 1.1K★、`pi-book` 336★、OpenPipal 可视化客户端、Java 移植、中文源码深读）。据 [governance.zh-CN.md §7](../docs/governance.zh-CN.md)，Pi 现列为 **Q4 评审（约 2026-10-13）Tier-1 晋升候选**，与 LangBot 竞争 Tier-1 席位（kimi-cli 归档已于 2026-12-03 执行）——悬而未决的问题是：TUI + coding-agent CLI 是否已越过完整平台门槛，还是仍属 harness 形态（Tier 2）。八月快照保留于英文版以存档。

> **2026-12-19：Pi 以 Tier-1 平台 #31 准入。** 形态核查通过——Pi 具备完整产品形态（`pi.dev` 一键安装器、交互 TUI、print/JSON 自动化模式、RPC、TypeScript SDK），越过 harness-only 门槛（[governance.zh-CN.md §7](../docs/governance.zh-CN.md)）。完整平台条目见 [platform_comparison.zh-CN.md §pi](platform_comparison.zh-CN.md)。子模块钉在 `coding-agents/cli-agents/pi`（v1.10.0）。上游现状：**~127.7K★**、v1.10.0（12-11）、每日推送；包集已增长至约 10 个（agent、ai、coding-agent、mcp、schema、durable、evals、env、codemode、chord）。本节保留为 harness 谱系记录。

详见英文版完整章节：[agent_harnesses.md](agent_harnesses.md)

## Omnigent — 2026 年 12 月新增

**仓库**：[omnigent-ai/omnigent](https://github.com/omnigent-ai/omnigent) · Python · Apache-2.0 · **11,804★**（2026-12-15 经 GitHub API 核实；创建于 2026-06-11，扫描当日仍有推送）

**哲学**：*「harness 是可替换的基础设施——不重写工作流即可编排任何编程 agent。」*

### 概述

Omnigent 是开源 **meta-harness**：公共编排层位于各编程 agent harness *之上*，而非取而代之。同一接口驱动 Claude Code、Codex、Cursor、Pi、OpenCode、Goose 及自定义 agent——工作流、策略集、协作面在 harness 更换后原样保留。2026 年 12 月准入，作为 8 月目录冻结之后「meta-harness 浪潮」（Omnigent、Tierwyn、sMind、PiChamber）的首个代表（见 [12 月候选扫描](../docs/reports/candidate-scan-2026-12.md)）。

### 架构要点（据上游 README；更深的源码阅读留待下次 harness 刷新）

- **跨 harness 编排**——主流编程 agent 经公共编排层统一调度，更换 harness 无需重写工作流
- **策略与沙箱强制执行**——权限、沙箱、护栏由 Omnigent 执行，而非下放给底层 harness
- **实时协作**——会话可从任意设备共享与驱动
- **形态界定**——编排的是跨 harness 的单 agent 工作流，不是 fleet manager，不触发 §8 排除项——这是它落在 Tier 2 而非不跟踪的原因

### 关键数据（2026 年 12 月）

- 创建 6 个月即 11,804★（2026-12-15 GitHub API 核实），扫描当日仍有推送
- Apache-2.0，Python
- 新兴 meta-harness 类别中规模最大者

### 对 AllClaws 的意义

Omnigent 是上文各 harness 的编排极补充：dsh 形式化「harness 是什么」，Pi 打磨单个 harness，Omnigent 在所有 harness 之上抽象。它直接佐证协议分层论——harness 调用正在成为独立协议层，正如 MCP 之于工具。其「边界是编排层关切」的立场，与 dsh（沙箱缝隙内置）和 Pi（无权限系统）构成护栏三角。观察点：harness 厂商与适配层的合作或对抗。

---

## ChatDev — 2027 年 1 月新增

**仓库**：[OpenBMB/ChatDev](https://github.com/OpenBMB/ChatDev) · Python · Apache-2.0 · **35,020★**（2027-01-02 核实；创建于 2023-08-28）

**哲学**：*「虚拟软件公司：遵循标准操作流程的角色扮演代理。」* 可靠性押注在流程纪律——用固定的 SOP 角色链替代自由协作。

> **2027-01-02：以 Tier 2 准入（Q1 2027 评审）。** 了结 2026 年 8 月的候选资格——Q4 2026 预承诺原文为「Q1：agent_harnesses.md 章节落笔，或放弃」，期限以落笔兑现。休眠状态如实记录：存活但缓慢——最后实质性提交 2026-10-30（PR #701，websocket 所有权修复），2026-11-06 推送，最后发布 v2.2.0（2026-03-23，已 9 个多月），137 个开放 issue。

### 概述

ChatDev 是中国 SOP 类别代表：将软件开发建模为一家虚拟公司——CEO、CTO、程序员、评审、测试等角色——由标准操作流程驱动。MetaGPT（同一模式）现为休眠的 Tier-2，ChatDev 是 SOP 双子中仍在呼吸的一半。

### 架构要点

- **入口**：`run.py` CLI——一句任务描述进去，一个生成的软件项目出来（默认与公司配置在 `CompanyConfig/` 下）
- **模式**：双代理聊天链——每个 SOP 阶段是一次 instructor/implementer 对话，串接成公司角色序列
- **开发环路**：沟通链 + 版本控制（Git 集成）+ 基于 Docker 的生成代码执行环境
- **MCP 状态**：无文档记录——ChatDev 早于 MCP；工具内建于角色，而非插件接入
- **部署**：本地 CLI（Docker 支撑），附可视化 web 应用观察「公司」运转

### 对 AllClaws 的意义

ChatDev 与 MetaGPT 回答同一研究问题：结构化 SOP 角色层级能把多代理工作带多远，又在哪里断裂（上游决策无法中途修正）。作为 SOP 双子中仍在维护的一半，它锚定 Tier 2 中的中国 SOP 类别，休眠告诫继续留档。核实数据点：35,020★，Apache-2.0，创建于 2023-08-28（核实日期 2027-01-02）。

---

## UltraWorkers 工具链

**哲学：** *"人类设定方向；claws 执行工作。"*

### 三部分系统

```
┌──────────────────────────────────────────────────────────────┐
│                     Discord Chat Interface                    │
│  (人类从手机输入指令，然后离开)                              │
└──────────────────────────────────────────────────────────────┘
                            ↓
┌──────────────┬──────────────┬────────────────────────────────┐
│   OmX        │   clawhip    │            OmO                 │
│ (oh-my-codex) │              │   (oh-my-openagent)            │
│              │              │                                │
│  Workflow    │   Event      │   Multi-Agent                  │
│    Layer     │   Router     │   Coordination                 │
│              │              │                                │
│  Planning →  │  Git/GitHub/ │   Architect → Executor →        │
│  Execution   │  tmux/Agent  │   Reviewer convergence         │
│    modes     │   events     │                                │
└──────────────┴──────────────┴────────────────────────────────┘
                            ↓
┌──────────────────────────────────────────────────────────────┐
│                    claw-code (Rust CLI)                      │
│              实际的 agent harness                            │
└──────────────────────────────────────────────────────────────┘
```

### 1. claw-code

**仓库：** [ultraworkers/claw-code](https://github.com/ultraworkers/claw-code)
**语言：** Rust
**状态：** 活跃（声称约 100K stars）

**概述：**
"claw CLI agent harness" 的公共 Rust 实现 —— Claude Code agent harness 架构的 clean-room 重写。

**关键数据（2026 年 4 月）：**
- main 分支 292 次提交 / 所有分支 293 次
- 9 个 crates，48,599 行跟踪的 Rust 代码
- 2,568 行测试代码
- 3 位作者（2026 年 3 月 31 日 - 4 月 3 日开发爆发）

**架构：**

```rust
// 核心组件
rust/
├── crates/
│   ├── rusty-claude-cli/     // 主 CLI 二进制
│   ├── runtime/              // Bash、沙箱、任务注册表
│   ├── tools/                // 40 个暴露的工具规范
│   ├── mock-anthropic-service/  // 测试框架
│   └── ... (5 个更多 crates)
```

**关键特性：**
- **9 车道 parity 检查点**与 Claude Code 架构
- **40 个工具规范**包括 bash、文件操作、MCP、LSP、team/cron
- **Mock parity 框架**用于确定性测试
- **权限执行**层与工作区边界
- **MCP 生命周期桥**用于工具表面集成

**"Clawable" 哲学：**

一个 clawable 的框架是：
- 启动时确定性
- 状态和失败模式机器可读
- 无需人类监视终端即可恢复
- 分支/测试/worktree 感知
- 插件/MCP 生命周期感知
- 事件优先，而非日志优先
- 能够自主执行下一步

**路线图亮点：**

| 阶段 | 重点 | 状态 |
|------|------|--------|
| 1 | 可靠 Worker 启动 | 🔄 进行中 |
| 2 | 事件原生 clawhip 集成 | 🔄 进行中 |
| 3 | 分支/测试感知 | 计划中 |
| 4 | Claws 优先任务执行 | 计划中 |
| 5 | 插件/MCP 生命周期成熟 | 计划中 |

**隶属关系：** 明确**不隶属于** Anthropic —— 包含所有权免责声明。

---

### 2. oh-my-codex (OMX)

**仓库：** [Yeachan-Heo/oh-my-codex](https://github.com/Yeachan-Heo/oh-my-codex)
**语言：** Node.js (TypeScript)
**角色：** 工作流层

**概述：**
OMX 是 OpenAI Codex CLI 的工作流层。它保持 Codex 作为执行引擎，并添加：
- 更强的默认会话启动
- 规范工作流（`$deep-interview`、`$ralplan`、`$team`、`$ralph`）
- 通过作用域 `AGENTS.md` 的项目指导
- `.omx/` 下的持久状态

**规范工作流：**

```bash
# 强力启动 OMX
omx --madmax --high

# 然后使用规范工作流：
$deep-interview "clarify the authentication change"
$ralplan "approve the safest implementation path"
$ralph "carry the approved plan to completion"
$team 3:executor "execute in parallel"
```

**OMX 的作用：**
- 将短指令转换为结构化执行
- 规划关键词、执行模式、持久验证循环
- 并行多代理工作流
- 基于角色的专家调用

**设计哲学：**
OMX **不**替代 Codex。它添加：
- 更好的任务路由
- 更好的工作流
- 更好的运行时

---

### 3. clawhip

**仓库：** [Yeachan-Heo/clawhip](https://github.com/Yeachan-Heo/clawhip)
**语言：** Rust
**角色：** 事件和通知路由器

**概述：**
守护进程优先的 Discord 通知路由器，具有类型化事件管道、提取的源和干净的渲染器/接收器分离。

**系统模型：**

```
[CLI / webhook / git / GitHub / tmux]
           ↓
    [sources]
           ↓
    [mpsc queue]
           ↓
   [dispatcher]
           ↓
[router → renderer → Discord/Slack sink]
           ↓
[Discord REST / Slack webhook delivery]
```

**关键特性 (v0.3.0)：**
- **类型化事件模型** — 标准化和验证的信封
- **多交付路由器** — 一个事件 → 零个、一个或多个交付
- **源提取** — git、GitHub、tmux 作为显式源
- **接收器/渲染分离** — 渲染与传输分离

**提供者原生挂钩：**

Codex + Claude 的共享 v1 挂钩事件：
- `SessionStart`
- `PreToolUse`
- `PostToolUse`
- `UserPromptSubmit`
- `Stop`

**哲学：**
Clawhip 将监控和交付保持在编码代理的上下文窗口**之外**，以便代理可以专注于实现，而不是状态格式化和通知路由。

---

### 4. oh-my-openagent (OmO)

**仓库：** [code-yeongyu/oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent)
**角色：** 多代理协调

**概述：**
处理代理之间的规划、交接、分歧解决和验证循环。

**当 Architect、Executor 和 Reviewer 不同意时，OmO 为该循环提供收敛而不是崩溃的结构。**

---

## 与代理平台的比较

| 方面 | Agent Platforms | Agent Harnesses |
|------|----------------|-----------------|
| **目的** | 提供 AI 能力 | 提供执行/协调 |
| **核心价值** | 智能、工具、技能 | 可靠性、可观测性、自动化 |
| **用户界面** | 聊天、CLI、API | 事件、挂钩、API |
| **典型用户** | 最终用户、开发者 | 代理、编排器、运维 |
| **示例** | OpenClaw、SmolAgents | claw-code、clawhip |
| **类比** | 引擎 | 变速箱、仪表板、维修团队 |

---

## 关键模式

### 1. 事件优先架构

框架发出类型化事件，而不是日志文本：
- `lane.started`、`lane.ready`、`lane.blocked`
- `agent.started`、`agent.blocked`、`agent.finished`
- `git.commit`、`github.pr-opened`

这实现了机器可读状态，而不是扫描散文。

### 2. 升级前恢复

已知的失败模式应该在请求帮助之前自动恢复一次：
- 信任提示解决
- 提示传递错误检测
- 陈旧分支检测
- MCP 启动失败

### 3. Discord 作为人类界面

重要的界面不是 tmux、Vim 或 SSH。它是一个 Discord 频道：
- 从手机输入一句话
- 走开、睡觉或做其他事情
- Claws 读取指令，分解任务，分配角色
- 编写代码，运行测试，争论失败
- 恢复并在工作通过时推送

### 4. 三部分协调

1. **OmX** — 指令 → 结构化工作协议
2. **clawhip** — 代理上下文之外的事件路由
3. **OmO** — 多代理收敛

---

## 新兴趋势

### 1. Rust 采用

claw-code (48K+ LOC) 展示了 Rust 作为代理框架语言的严肃性：
- 长时间运行守护进程的内存安全
- 事件路由的性能
- 事件模式的类型安全

### 2. Clean-Room 重新实现

claw-code 是 "Claude Code agent harness 架构的 clean-room 重写" —— 表明：
- 对开放替代方案的强烈需求
- 值得复制的架构模式
- 社区基础设施所有权

### 3. Discord 作为运营中心

将人类监督从终端转移到聊天：
- 异步通知
- 多设备访问（手机、桌面）
- 机器人友好的 API
- 持久上下文

### 4. 机器可读状态

从人类可读日志转移到结构化事件：
- 启用代理到代理通信
- 自动恢复
- 仪表板层与数据分离

---

## 未来方向

### 开放问题

1. **标准化：** agent framework 协议会标准化吗（类似于 MCP）？
2. **多框架：** 一个平台可以与多个框架一起工作吗？
3. **平台收敛：** agent 平台会直接构建框架功能吗？
4. **企业与 1PC：** 企业和个人使用之间的框架需求有何不同？

### 潜在添加

新的框架生态系统可能会根据以下条件添加：
- 活跃开发（当年有提交）
- 独特的架构模式
- 社区采用
- 与跟踪的代理平台的相关性

---

## 相关文档

- [平台比较](../architecture/platform_comparison.md) — 完整的代理平台覆盖
- [外部框架](../architecture/external_frameworks.md) — LangGraph、SmolAgents 等
- [最新更新](../docs/LATEST_UPDATES.md) — 月度生态系统跟踪

---

*最后更新：2027 年 1 月 2 日*
*属于：AllClaws 个人 AI 代理生态系统研究*
