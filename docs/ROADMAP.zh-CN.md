# AllClaws 研究路线图

**[中文](ROADMAP.zh-CN.md)** | English

> 2026 年下半年战略优先级和研究重点领域。

---

## 2026 年下半年优先事项

### 主题：从目录到理解

AllClaws 的初期阶段对 34 个平台进行了编目并分析了其架构。2026 年下半年剩余时间（7-12 月）的重点将从**"存在什么"转向"代理如何失败、互操作和在生产中成熟"**。

**关键问题：**
1. 代理在真实生产场景中如何失败？我们能否建立系统性的分类法？
2. 协议战争如何塑造代理互操作性（MCP vs A2A vs 专有协议）？
3. 运行代理系统的真实经济成本是什么——不仅是 API 成本，还有维护、审查和技术债务？
4. 超越当前跟踪的 31 个平台，中国 AI 代理生态系统的全貌是什么？

---

## 2026 年第三季度（7-9 月）

### 1. 完成统一平台比较

**状态：** 已完成 ✅
**目标：** 完成所有 31 个平台的架构文档（以 Q4 2026 治理评审对账及 pi 2026-12-19 准入后的口径为准；Q1 2027 评审后为 29 个——OpenFang 归档、ClawTeam 降级——同日 opencode 非周期准入（#32）后为 30 个；本阶段启动时目录为 34–35 个平台）

**交付成果：**
- [x] `architecture/platform_comparison.md` — 所有 31 个平台的统一比较
- [x] 每个平台的标准格式（分类、架构、图表）
- [x] 跨平台比较矩阵
- [x] 中文翻译（`platform_comparison.zh-CN.md`）

**范围：**
- **Claw 生态（9 个）：** OpenClaw、GoClaw、IronClaw、NanoClaw、Nanobot、ZeroClaw、HiClaw、Hermes-Agent、Claw-AI-Lab
- **CLI 编程代理（4 个）：** aider、copilot-cli、codex、pi
- **个人 AI Harness（1 个）：** openhuman
- **外部框架（15 个）：** SmolAgents、LangGraph、CrewAI、Swarms、OpenAgents、kimi-code、AgentScope、Eliza、Agent Zero、PraisonAI、Rocketride、OpenWorker、Dify、Qwen-Agent、browser-use

### 2. MCP 生态系统深度分析

**状态：** 已完成 ✅
**目标：** MCP 协议采用和抵制的综合分析

**研究问题：**
- MCP 在生产部署中的实际 token 开销是多少？
- 哪些 MCP 服务器被广泛采用？
- MCP 原生框架与 MCP 适配器方法有何不同？
- 34 个跟踪平台的 MCP 采用率是多少？

**交付成果：**
- MCP 采用报告（原生 vs 适配器 vs 抵制）
- Token 成本分析
- MCP 服务器生态系统目录
- MCP 评估建议

### 3. 企业治理框架分析

**状态：** 已完成 ✅
**目标：** 记录新兴的企业 AI 代理治理方法

**研究范围：**
- Okta 的 AI 代理身份框架
- 企业部署模式（HiClaw、GoClaw、LangGraph、Swarms）
- 人在环路工作流
- 凭证隔离模式

**交付成果：**
- 企业治理比较矩阵
- 最佳实践文档
- 风险分析框架

### 5. 代理失败模式分类法

**状态：** 已完成 ✅（2026 年 7 月）
**目标：** 建立 AI 代理在生产中如何出错的系统性分类法
**报告：** `docs/reports/failure-mode-taxonomy-2026.md`

不再是编目平台，而是聚焦于**失败模式**——代理在真实场景中出错的具体方式。每种失败模式在多个平台上进行研究。

**研究问题：**
- 重复出现的失败模式是什么？（幻觉循环、工具误用、上下文衰减、无限重试）
- 哪些失败是平台特有的 vs 通用的？
- 不同架构如何处理相同的失败类型？
- 哪些恢复模式效果最好？

**交付成果：**
- 失败模式分类法（10-15 个类别），包含平台特定示例
- 恢复模式目录
- 按失败韧性的平台比较
- 报告：`docs/reports/failure-mode-taxonomy-2026.md`

### 6. 中国 AI 代理生态系统深度调研

**状态：** 已完成 ✅（2026 年 7 月）
**目标：** 记录快速增长的中国 AI 代理生态系统
**报告：** `docs/reports/china-agent-ecosystem-2026.md`

当前 34 个跟踪平台中只有 AgentScope 代表中国生态系统。重要的活跃项目（Qwen-Agent、Dify、ModelScope、字节跳动的代理工具）和 GFW 的独特约束——限制访问 OpenAI API、依赖国产模型（GLM、Qwen、DeepSeek）——创造了一个值得研究的并行生态系统。

**研究范围：**
- 绘制 10-15 个活跃的中国 AI 代理项目（开源和值得关注的闭源）
- 分析 GFW 如何塑造架构决策（本地模型偏好、审查规避模式）
- 比较中国代理设计模式 vs 西方对应物
- 记录政府 AI 治理对代理开发的影响

**交付成果：**
- 中国生态系统格局报告
- 架构比较：中国 vs 西方代理模式
- AllClaws 跟踪的平台推荐（新增 3-5 个平台）
- 双语博客文章（中英文）

---

## 2026 年第四季度（10-12 月）

### 1. 个人力量倍增器案例研究

**状态：** 已完成 ✅（2026 年 7 月）
**目标：** 记录 1PC（一人公司）成功故事
**报告：** `docs/reports/1pc-case-studies-2026.md`

**研究范围：**
- 采访使用 AI 代理的独立创始人
- 记录工作流程和工具链
- 分析成本/收益与传统雇佣的对比
- 识别 1PC 环境中的平台偏好

**交付成果：**
- 5-10 个案例研究
- 共同模式分析
- 1PC 平台建议
- ROI 分析

### 2. 运行时性能基准测试

**状态：** 已完成 ✅（2026 年 5 月）

**当前状态：** 运行时基准测试全面运行
- 在 13+ 个平台真实环境中收集 59 个指标
- N=5 采样统计分析（均值、标准差、变异系数）
- 本地测试环境：Python venv、Node 模块、Go 工具链、Rust 目标
- CI 集成通过 `run_benchmarks.yml`（每周定时 + 手动触发）
- 基准结果已 gitignore（仅通过 CI artifacts 保存）

**已跟踪指标：**
- 冷启动时间（毫秒）
- 内存使用 — 活跃状态（MB）
- 响应延迟（p50、p95、p99）
- Token 效率（输出/输入比率）

**交付成果：**
- [x] 34 个平台的性能比较
- [x] 基准测试方法文档（中英文）
- [x] 性能回归检测（CI 集成）
- [x] 本地基准测试环境搭建

### 3. "自我改进"声明验证系列

**状态：** 已完成 ✅
**目标：** 自主学习声明的系统性验证

**继 Hermes 分析之后（2026 年 5 月）：**

**要验证的平台：**
- 任何声称"自我改进"能力的平台
- 基于强化学习的训练系统
- 自适应技能系统
- 性能优化声明

**方法论：**
- 源代码分析
- 文档与实现比较
- 随时间推移的实际性能改进证据

### 4. 长时间运行代理基准测试

**状态：** ✅ 已完成（2026-10-08）— [`docs/reports/long-running-benchmarks-2026.md`](reports/long-running-benchmarks-2026.md) —— 首轮实测网格：30 次运行、6 平台 × 4 场景、疲劳协议跑通、花费 ~$0.40；每周 CI 工作流已合并。引擎与驱动：[`test_framework/longrun/`](../test_framework/longrun/) · 执行计划：[`docs/reports/long-running-benchmark-research-plan.md`](reports/long-running-benchmark-research-plan.md)
**目标：** 将基准套件从微基准升级为端到端任务评估

当前基准测量启动时间和依赖项——有信息量但与实际工作脱节。下一阶段跟踪代理完成持续的、现实的任务。

**研究问题：**
- 代理在 30 分钟以上的任务中表现如何（GitHub Issue 解决、多文件重构）？
- Token 成本与结果质量曲线是怎样的？
- 跨代理会话技术债务如何累积？
- 能否检测到"代理疲劳"——长时间会话中的质量下降？

**交付成果：**
- 长时间运行基准套件（5+ 个现实任务场景）
- Token 成本建模工具（预估每种任务类型的 API 花费）
- 跨平台代理质量维护比较
- CI 集成，每周长时间运行基准测试

### 5. 协议战争：MCP vs A2A vs 专有协议

**状态：** ✅ 已完成（2026 年 8 月 18 日）——[`docs/reports/protocol-wars-2026.md`](reports/protocol-wars-2026.md)
**目标：** 分析代理通信标准新兴之战

**关键发现**：四个竞争者、三个层次、没有正面战争——MCP 占据工具层（13 实现）、ACP 占据客户端↔agent 层（5 实现，隐形赢家）、A2A 占据发现层（1 个生产实现——eliza Feed）、厂商 API 仍是默认（30+）。层次采用跟随 1PC/企业分叉；唯一活冲突是 MCP sampling 向 A2A 委派领域的扩张。

Google 的 Agent-to-Agent (A2A) 协议、Anthropic 的 MCP 以及 OpenAI/Cursor 的专有方案正在竞相成为代理之间如何通信和共享工具的标准。这是影响所有 34 个跟踪平台的基础设施决策。

**研究问题：**
- MCP、A2A 和专有协议在延迟、安全性和表达能力上有何不同？
- 哪些平台正在采用哪种协议？是否出现了分叉？
- 协议选择对代理可组合性意味着什么？
- 协议选择如何影响 2026 年上半年识别的 1PC vs 企业分叉？

**交付成果：**
- 协议比较矩阵（MCP vs A2A vs 专有协议）
- 34 个跟踪项目的平台采用调查
- 协议评估建议
- 报告：`docs/reports/protocol-wars-2026.md`

### 6. 平台治理与质量门槛

**状态：** ✅ 已完成（2026 年 8 月 18 日）——[`docs/governance.md`](governance.md)（+[中文](governance.zh-CN.md)）
**目标：** 为日渐成熟的平台目录建立治理规则

已交付裁决：35 上限仅适用 Tier-1；三档跟踪模型（正式平台/生态章节/观察名单）；准入标准正式化；最小可行分析定义；归档标准 + 季度复审流程；8 个 Q4-7 候选预裁决（Pi → Tier 2，dsh → Tier 3 至 1.0）。

**研究问题：**
- AllClaws 是否应该限制在 35 个平台？准入标准是什么？
- 如何处理停滞的平台（最后一次提交 > 6 个月）？
- 什么是最小可行平台分析？
- 平台何时"值得"拥有自己的架构文档 vs 脚注？

**交付成果：**
- 平台准入策略（记录的标准）
- 季度停滞平台审查流程
- 平台分析质量检查清单
- 停滞项目归档标准和时限

### 7. 类别覆盖缺口闭合（2026 年 8 月新增）

**状态：** ✅ 已完成（2026 年 8 月 18 日）——browser-use 准入为第 35 平台（首个计算机操作代表）；Pi → Tier 2；dsh → Tier 3 至 1.0；UI-TARS 核实停滞（保留）；ChatDev/Letta → Tier-2 候选待议；Mem0 保留。完整裁决见 [`docs/governance.zh-CN.md`](governance.zh-CN.md) §7。
**目标：** 闭合自身研究报告已识别但尚未跟踪的生态系统类别缺口

2026 年 8 月的覆盖审计将跟踪集与自身研究报告交叉比对，发现若干类别被描述过但从未进入跟踪。本项正式评估它们，并与 Q4-6 治理工作（准入标准、35 上限）协同执行。

**研究问题：**
- 计算机操作（computer-use / GUI）代理是否值得作为一等类别跟踪？UI-TARS（字节跳动，11.2K 星）和 browser-use（约 60K 星）是否代表 2026 年的第三大范式？
- 智能体记忆基础设施（Letta/MemGPT、Mem0）是独立一层，还是所有平台的功能？
- 哪些中国生态剩余项目（ChatDev 2.0 33.8K 星、LangBot 17.1K 星）值得进入跟踪集？
- A2A 原生平台是否存在且足够成熟可跟踪（Q4-5 协议战争的输入）？

**候选评估列表：**
- UI-TARS（bytedance/UI-TARS）— GUI 自动化，中国
- browser-use — 浏览器操作，西方
- ChatDev（OpenBMB/ChatDev）— 多代理软件公司，中国
- LangBot（langbot-app/langbot）— WeChat 一等公民的消息桥，中国
- Letta（前身为 MemGPT）— 记忆层
- Mem0 — 记忆层

**交付成果：**
- 每个类别的 TRACK/SKIP/MONITOR 建议（使用平台评估标准）
- 跟踪集的类别覆盖矩阵（新增"类别"维度）
- 若达到准入标准：新增 1-3 个平台（须符合 Q4-6 治理决策）

**有意排除的类别（已确认，无需重新评估）：** 可观测性/运维（Langfuse）、沙箱基础设施（E2B）、语音优先消费助手、机器人/具身智能（robot-toolkit 为独立项目）。

### 8. 新范式深度研究（2026 年 9 月新增）

**状态：** ✅ 已完成（2026-12-26 研究，commit `24d3617`；2026-12-31 评审通过并双语发布）—— 计划：[`docs/reports/emerging-paradigms-research-plan.md`](reports/emerging-paradigms-research-plan.md)（[English](reports/emerging-paradigms-research-plan.md)）；五份 mini-report 与综合分析见 `docs/reports/emerging-paradigms-*.md`（EN + ZH）；采用矩阵已加入 `architecture/platform_comparison.md` 第五部分（EN + ZH）
**目标：** 将 9 月 8 日周报（[`docs/reports/weekly/2026-09-08-submodule-weekly.md`](reports/weekly/2026-09-08-submodule-weekly.md)）发现的五个跨平台范式信号，从单周观察升级为结构化研究

五个范式在同一周内于多个被跟踪平台独立出现——这是迄今记录到的最强趋同信号：

1. **Append-only DAG session log** —— Reasonix schema-2（fork/rewind 即 heads、投影免重放）。Q4-4 长时运行基准测试的直接基础设施前提。
2. **Memory 分层管道** —— Codex Memory v2（consolidation/read prompts、版本化隔离存储）、IronClaw AfterTurn curation、NanoBot Dream 两阶段。抽取→固化→检索管道正在标准化。
3. **Subagent 可观测性** —— Hermes subagent dock（live tail、通过 parent steer/stop）、IronClaw 后台 receipt spawns + healing sweeps。重心从"能 spawn"转向"能观测、能负责"。
4. **Realtime voice agent** —— AgentScope realtime voice agent（DashScope + 本地传输），首个被跟踪的代表性实现。
5. **本地模型接入成标配** —— PraisonAI desktop 打通 Ollama/LM Studio/vLLM，`Agent(llm="local")` 自动发现。

**研究问题：**
- 五个范式中有哪些是持久架构转变、哪些是发布周期噪声？（4 周后复查）
- session log 与 memory 的实现在数据模型上有何差异——会收敛到共同形态吗？
- subagent 可观测性与企业治理报告（Q3-3）记录的审批/治理模式是否相关？
- realtime voice（流式）与 session/memory（持久化）范式相遇时，什么会先坏掉？

**交付成果：**
- 每范式一份 mini-report（数据模型、平台实现、成熟度），存放于 `docs/reports/`
- 跨范式综合分析：哪些组合会产生复合效应（session log × memory 分层 × 长时运行 agent）
- 范式落地时同步更新平台对比矩阵（architecture pattern 行）
- 为 Q4-4 提供输入：哪些平台的 session 基础设施成熟到可以跑长时运行基准

---

## 持续活动

### 月度生态系统报告

**频率：** 每月第一个星期一
**范围：**
- 平台更新（版本、CVE、功能）
- 跨平台趋势
- 测试框架结果
- 新兴模式

**即将发布的报告：**
- 2026 年 7 月：MCP 深度分析初步发现
- 2026 年 8 月：企业治理框架
- 2026 年 9 月：第三季度综合
- 2026 年 10 月：1PC 案例研究启动
- 2026 年 11 月：性能基准测试预览
- 2026 年 12 月：2026 年年度回顾

### 测试框架维护

**频率：** 每周
**活动：**
- 在所有 13 个 claw 生态平台上运行测试套件
- CLI 编程代理（aider、copilot-cli、codex）通过文档审查进行跟踪，而非自动化测试，因为它们是没有本地测试目标的外部框架
- 跟踪测试通过/失败率
- 调查失败原因
- 随平台演进更新测试用例

**当前状态：** 165/177 通过（93% 通过率）

### 声明验证

**频率：** 临时，由营销声明触发
**方法论：**
- 识别声明
- 分析源代码
- 比较文档与实现
- 发布发现

---

## 未来方向（2027 年及以后）

### 潜在重点领域

1. **移动优先代理** — 针对移动部署优化的 AI 代理
2. **边缘计算代理** — 资源受限的代理部署
3. **区块链集成代理** — 具有区块链身份/协调的代理
4. **垂直特定分析** — 医疗保健、金融、法律 AI 代理
5. **代理互操作性** — 跨平台代理通信协议

### 扩展标准

新平台可能会根据以下条件添加：
- 活跃开发（当年有提交）
- 战略意义（新颖模式、参考实现）
- 社区吸引力（stars、forks、讨论）
- 架构独特性（代表不同方法）

---

## 过期/不活跃项目

以下项目近期没有活动，可能会被归档或重新评估：

| 项目 | 最近活动 | 备注 |
|------|----------|------|
| Claw-AI-Lab | — | 未发布任何标签 |
| ClawTeam | 2026 年 4 月 14 日 | 自 4 月 14 日以来无提交 |
| GoClaw | 2026 年 4 月 27 日 | 自 4 月 27 日以来无提交 |

这些项目仍被跟踪用于历史比较，但可能不会在架构文档中收到主动更新。

---

## 非目标

为了保持专注，AllClaws 明确**不**计划：

1. **对平台进行评级** — 没有"最佳平台"排名
2. **提供教程** — 其他来源涵盖操作指南
3. **提供咨询** — 我们研究，不提供建议部署
4. **预测市场** — 我们分析技术，而不是投资潜力

---

## 贡献指南

我们欢迎以下方面的贡献：

- 平台架构分析
- 测试用例开发
- 文档改进
- 声明验证研究
- 翻译（英文/中文）

详情请参阅 [CONTRIBUTING.md](../CONTRIBUTING.md)。

---

## 联系方式

如需讨论、问题或合作机会：
- GitHub: [github.com/dz3ai/allclaws](https://github.com/dz3ai/allclaws)
- Issues: [github.com/dz3ai/allclaws/issues](https://github.com/dz3ai/allclaws)

---

*最后更新：2026 年 9 月 8 日*
