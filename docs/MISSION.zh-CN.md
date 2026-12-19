# AllClaws 研究使命

English | **[中文](MISSION.zh-CN.md)**

---

## 使命声明

AllClaws 针对 AI 代理架构和部署模式进行独立研究，重点关注理解**个人力量倍增器**和**企业自动化**范式之间正在出现的区别。我们跟踪 claw 生态和外部框架的 31 个平台，提供真实能力与营销声明对比的客观分析。

---

## 愿景

一个 AI 代理平台被其实际能力而非营销声明所理解的世界。开发者在个人力量倍增器和企业自动化范式之间选择时，能够清楚了解其权衡。社区拥有对这些系统能力和局限性的诚实分析。

---

## 我们的工作

### 核心活动

1. **架构分析** — AI 代理平台的深度技术分析，记录设计决策、权衡和实现模式。

2. **基准测试** — 通过自动化测试框架对平台间的功能、性能和安全进行系统性比较。

3. **生态系统跟踪** — 平台开发、新兴趋势和跨平台创新的月度更新。

4. **声明验证** — 针对源代码和实际实现独立验证营销声明。

### 范围

**跟踪的 31 个平台 + 7 个 Agent Harness 生态：**
- **Claw 生态（10 个）：** OpenClaw、ClawTeam、GoClaw、IronClaw、NanoClaw、Nanobot、ZeroClaw、HiClaw、Hermes-Agent、Claw-AI-Lab
- **外部框架（16 个）：** SmolAgents、LangGraph、CrewAI、Swarms、OpenAgents、OpenFang、Kimi Code、AgentScope、Eliza、Agent Zero、PraisonAI、Rocketride、OpenWorker、Dify、Qwen-Agent、browser-use
- **CLI 编程代理（4 个）：** aider、copilot-cli、codex、pi
- **个人 AI Harness（1 个）：** openhuman（tinyhumansai；本地优先的桌面 harness——2026 年 12 月审计中由原先的"人类数字孪生"分类更正而来）
- **Agent Harnesses & Toolchains（7 个）：** UltraWorkers（claw-code 等）、HarnessX（Darwin Agent）、OmniCoreAgent、Harmonist（GammaLab）、SIA（hexo-ai）、DeepSeek Harness（dsh）、Omnigent（pi 已于 2026-12-19 毕业为 Tier-1 平台 #31；谱系章节保留于 agent_harnesses.md）

**我们涵盖的内容：**
- 架构和设计模式
- 安全和安全机制
- 性能和资源使用
- 多代理协调方法
- 记忆和上下文管理
- 工具/能力集成

**我们不涵盖的内容：**
- 认可或推荐
- 商业合作伙伴关系
- 供应商特定培训
- 非技术比较（定价层级、支持计划）

---

## 立场声明

### 关于平台覆盖

我们同时跟踪 claw 生态平台（10 个）和重要的外部框架（16 个），加上 CLI 编程代理（3 个）、个人 AI Harness 平台（1 个）和 7 个 agent harness & toolchain 生态（UltraWorkers、HarnessX、OmniCoreAgent、Harmonist、SIA、DeepSeek Harness、Pi），以提供全面的生态系统覆盖。我们的重点是理解架构模式，而不是推广任何特定实现。

**理由：** "claw" 和 "外部" 之间的区别是历史性的，而非质量上的。LangGraph 和 CrewAI 等外部框架代表行业标准，必须理解这些标准才能进行完整的生态系统分析。

### 关于外部框架

LangGraph、CrewAI、SmolAgents、Swarms、OpenAgents、OpenFang、AgentScope、Eliza、Agent Zero、PraisonAI 和 Rocketride 代表行业标准和参考实现。我们分析它们是为了了解更广泛的生态系统模式，并与 claw 生态创新进行比较。

**理由：** 仅跟踪 claw 生态平台会产生盲点。外部框架经常开创模式（MCP 原生、图编排），这些模式后来会影响或与 claw 平台竞争。

### 关于 MCP 协议

MCP 代表了一个岔路口：标准化 vs 本地控制。我们跟踪两种方法（IronClaw、GoClaw、ZeroClaw 采用 MCP；NanoClaw、本地优先代理抵制 MCP），而不偏袒任何一方。

**我们的分析：**
- **MCP 采用**在企业/云环境中获得关注，其中互操作性很重要
- **MCP 抵制**在本地优先代理中持续存在，这些代理优先考虑 CLI 工具和直接执行
- **Token 开销**（MCP 元数据的 20-30%）仍然是资源受限部署的顾虑

### 关于"自我改进"声明

我们根据实际实现验证营销声明。"上下文管理"不是"自主学习"——我们通过源代码分析明确区分这些。

**示例：** Hermes-Agent 声称"具有内置学习循环的自我改进 AI 代理"。我们的分析发现：
- ✅ 技能策展和提示存在
- ✅ 跨会话记忆有效
- ❌ 没有自主技能改进
- ❌ 没有基于强化学习的训练

**立场：** 我们区分"程序记忆"（保存的工作流）和"自主学习"（从经验中改进性能）。

### 关于个人与企业

我们认为个人力量倍增器（1PC）和企业自动化代理之间的分叉是 2026 年最重要的趋势。Allclaws 的存在是为了记录和分析这种分歧。

**个人力量倍增器模式：**
- 单用户或小团队
- 直接工具/CLI 访问
- 本地数据偏好
- 最小的治理开销
- 示例：OpenClaw、Nanobot、SmolAgents

**企业自动化模式：**
- 多用户环境
- 基于协议的工具访问（MCP）
- 云部署基础设施
- 治理和合规重点
- 示例：LangGraph、Swarms、HiClaw、GoClaw

### 关于 Agent Harness

我们将 agent harness 和 toolchain 作为代理平台下方的独立层级进行跟踪。Harness 提供执行运行时、协调、可观测性和结构化事件路由——它们是代理平台引擎的变速箱、仪表盘和维修团队。

**跟踪的 Harness 生态：**
- **UltraWorkers** — Rust + Node.js 自主开发系统（claw-code、oh-my-codex、clawhip、oh-my-openagent）
- **HarnessX** — Python agent harness foundry，具有可组合的 9 维度流水线、基于执行轨迹的进化和模型-harness 协同进化
- **OmniCoreAgent** — Python 生产级 agent harness，提供 MCP、memory、subagents、REST 服务
- **Harmonist** — Python 便携式多 agent 编排，机械化协议强制执行（2,292 ⭐）
- **SIA** — Python 自改进 AI 框架，harness + 权重双重改进（2,018 ⭐）

**理由：** Harness 层是一个独立的优化表面。HarnessX（arXiv:2606.14249，2026 年 7 月）展示了在不扩展模型的情况下，仅通过 harness 进化就在 5 个基准测试中平均提升 +14.5%。理解 harness 设计模式对于完整的代理生态系统分析至关重要，特别是在 1PC vs 企业的分叉中，harness 的经济性差异显著。

---

## 研究原则

### 独立性

我们与所有跟踪的平台保持独立。在我们的分析中，任何平台都不会获得优惠待遇。声明根据源代码和可观察的行为进行验证，而不是根据营销材料。

### 基于证据

所有结论都有以下支持：
- 源代码分析
- 测试框架结果
- Git 提交历史
- 官方文档
- 可重现的基准测试

### 透明度

我们的方法、测试框架和分析过程是开源的。读者可以验证我们的结论并贡献改进。

---

## AllClaws 的独特之处

### 1. 分叉分析

我们明确跟踪个人与企业代理开发之间的分叉。大多数研究只涵盖其中一个；我们涵盖两者及其相互作用。

### 2. 声明验证

我们不重复营销声明。我们根据实现验证声明，并指出夸大的功能（例如，没有自主学习的"自我改进"）。

### 3. 源代码深入研究

我们的架构分析来自阅读实际源代码，而不是 README 文件。这揭示了文档中忽略的真实权衡。

### 4. 全面覆盖

跨专业 claw 生态和主要外部框架的 31 个平台，加上 CLI 编程代理和个人 AI Harness 平台，提供了无与伦比的生态系统可见性。

---

## 成功指标

我们通过以下指标衡量成功：

1. **准确性** — 我们的分析正确预测平台能力和限制
2. **独立性** — 对任何平台没有感知或实际偏见
3. **影响力** — 开发者根据我们的研究做出更好的平台选择
4. **透明度** — 我们的方法可重现，数据可验证

---

## 非目标

为了保持专注，AllClaws 明确**不**计划：

1. **对平台进行评级** — 没有"最佳平台"排名
2. **提供教程** — 其他来源涵盖操作指南
3. **提供咨询** — 我们研究，不提供建议部署
4. **预测市场** — 我们分析技术，而不是投资潜力

---

## 联系方式

AllClaws 是一个独立研究项目。如需讨论、问题或合作机会，请参考 GitHub 仓库：[github.com/dz3ai/allclaws](https://github.com/dz3ai/allclaws)

---

*最后更新: 2026年7月15日*
