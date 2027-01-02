# 统一平台比较：全部 30 个 AI 代理平台

**[English](platform_comparison.md)** | 中文

> AllClaws 跟踪的全部 30 个 Tier-1 平台的标准化架构比较 — 9 个 claw 生态平台、15 个外部框架、5 个 CLI 编程代理和 1 个个人 AI harness 平台。2027 年 1 月更新（计数已与 Q1 2027 治理评审及 opencode 同日非周期准入对账：OpenFang 归档 §5.0、ClawTeam 降级为 Tier 2、opencode 准入 #32）。

---

## 概述

本文档以标准化格式并排比较 AllClaws 研究项目跟踪的全部 30 个 AI 代理平台的架构。每个平台条目遵循统一格式，涵盖分类、设计原则、核心架构和架构图（如有）。

30 个平台分为四组：

- **Claw 生态（10 个）：** 起源于 Claw/OpenClaw 生态或与之紧密关联的平台。
- **外部框架（16 个）：** 用于生态比较的行业参考框架。
- **CLI 编程代理（5 个）：** 基于终端的 AI 编程助手（aider、copilot-cli、codex、pi、opencode）。
- **个人 AI Harness（1 个）：** 桌面原生个人代理 harness（openhuman）。

### 关键跨平台模式（2026 年 8 月）

**趋同 — 所有平台的共识：**
1. 流式响应已成为基本要求
2. 多 LLM 提供商支持是常态（单一提供商时代正在终结）
3. 安全沙箱是必需品（容器、WASM 或隔离层）
4. 跨会话记忆/持久化是通用的

**分歧 — 生态系统的分裂点：**
1. **MCP** — 原生 vs. 适配器 vs. 抵制
2. **部署** — 本地优先 vs. 云端
3. **用例** — 个人力量倍增器 vs. 企业自动化
4. **架构** — 单代理 vs. 多代理

**2026 年的决定性趋势：** 个人力量倍增器与企业自动化范式之间的分叉。

---

## 分类法

### 按领域（用例）

| 领域 | 描述 | 示例 |
|------|------|------|
| **个人力量倍增器** | 单用户或小团队；CLI 优先；本地部署 | OpenClaw、Nanobot、SmolAgents、ZeroClaw、NanoClaw、aider、copilot-cli、codex、openhuman |
| **企业自动化** | 多用户；云端部署；治理和合规；基于协议的工具访问 | GoClaw、LangGraph、Swarms、HiClaw、CrewAI |
| **个人/企业（混合）** | 跨越两种范式 | IronClaw |
| **学术** | 研究和教育重点 | Claw-AI-Lab |

### 按 MCP 关系

| 状态 | 含义 | 示例 |
|------|------|------|
| **原生** | 框架围绕 MCP 协议构建 | Hermes-Agent, AgentScope, OpenWorker, openhuman |
| **适配器** | MCP 作为集成层支持 | OpenClaw, GoClaw, IronClaw, ZeroClaw, HiClaw |
| **抵制** | 明确避免 MCP 开销 | NanoClaw |
| **无** | 无 MCP 集成 | Nanobot |
| **N/A** | 领域特定；MCP 不相关 | Claw-AI-Lab |

---

## 第一部分：Claw 生态（9 个平台）

---

## OpenClaw

**分类：** TypeScript | ~340K stars | 个人力量倍增器
**仓库：** [github.com/openclaw/openclaw](https://github.com/openclaw/openclaw)
**状态：** 活跃

### 概述

OpenClaw 是自主 AI 代理的基础 TypeScript CLI 应用程序。支持 37+ 消息频道、广泛的插件生态和跨平台部署（包括 iOS/Android 移动端）。治理已由 OpenClaw 基金会（501(c)(3)）确定；上游将 OpenAI 描述为"捐助者而非所有者"。

### 关键原则

- TypeScript (ESM)，严格类型化，无 `any`
- 函数式数组方法，早期返回，`const` 优于 `let`
- 通过 Oxlint/Oxfmt 格式化
- 类行为无原型突变
- 简洁文件（~700 LOC），提取助手函数

### 核心架构

- **语言：** TypeScript (ESM)
- **入口点：** CLI 通过 `src/cli` (+ `openclaw.mjs` bin)
- **架构模式：** 单代理 + 频道/插件扩展
- **关键模块：** `src/plugin-sdk`（provider-web-search/fetch 和插件 SDK）、`src/infra`、`src/media`、`src/channels`（通用频道管道机制）、`src/mcp/`（核心 MCP 模块：channel-bridge、tools-serve、plugin-tools MCP 客户端）、频道产品作为扩展（`extensions/telegram`、`extensions/discord`、`extensions/slack`、`extensions/signal`、`extensions/imessage`、`extensions/msteams`、`extensions/matrix`、`extensions/zalo`、…）
- **MCP 状态：** 适配器 — 核心 `src/mcp/` 模块（不再是纯插件）
- **部署：** 跨平台（Mac、Windows、Linux、iOS、Android）
- **LLM 支持：** Web 提供者
- **内存：** 未指定
- **数据库：** 未指定
- **安全性：** CLI 安全性，内容编辑
- **测试：** Vitest（覆盖率 70%），e2e 测试，实时测试

### 架构图

```mermaid
graph TD
    A[CLI 入口：src/cli] --> B[命令：src/commands]
    B --> C[插件 SDK：src/plugin-sdk]
    B --> D[基础设施：src/infra]
    B --> E[媒体管道：src/media]
    B --> F[频道管道：src/channels]
    B --> M[路由：src/routing]
    B --> P[核心 MCP：src/mcp]
    B --> N[扩展：extensions/*]
    N --> G[Telegram]
    N --> H[Discord]
    N --> I[Slack]
    N --> J[Signal]
    N --> K[iMessage]
    N --> O[MSTeams、Matrix、Zalo 等]
```

---

## ClawTeam

**分类：** Python | ~1.5K stars | 个人力量倍增器
**仓库：** [github.com/win4r/ClawTeam-OpenClaw](https://github.com/win4r/ClawTeam-OpenClaw)
**状态：** 降级为 Tier 2（2027-01-02，Q1 2027 评审——治理 §5 降级路径）

自 v0.3.0+openclaw2（2026-07-03）以来上游无实质性提交；2026 年 11–12 月的活动仅为 README/Bilibili 推广。按 4 个月规则已停滞，但被 10 份研究报告引用——`harness-engineering-comparison` 将 ClawTeam 列为协调工程参照——因此适用降级路径而非归档。子模块、config.json、基准、docker-compose、CI 矩阵与周报追踪条目均已移除（周报追踪 7 → 6 个项目）。本文档中保留的 LangGraph/ClawTeam/GoClaw 与 CrewAI/ClawTeam 对比表按原样保留。

---

## GoClaw

**分类：** Go 1.26 | ~1.3K stars | 企业自动化
**仓库：** [github.com/nextlevelbuilder/goclaw](https://github.com/nextlevelbuilder/goclaw)
**状态：** 活跃

### 概述

GoClaw 是一个多代理 AI 网关，作为单个 Go 二进制文件（~25 MB）部署，零运行时依赖。通过完整的多租户 PostgreSQL 隔离，在 20+ 个 LLM 提供商之间编排代理团队、代理间委托和质量门控工作流（一个 SQLite-only 构建模式 `-tags sqliteonly` 编译掉 PostgreSQL 依赖，用于轻量级部署）。

### 关键原则

- 代理团队与编排，共享任务板
- 多租户 PostgreSQL，每用户工作空间
- 单二进制部署（~25 MB）
- 5 层生产安全防御
- 13+ 个 LLM 提供商，原生 Anthropic 支持

### 核心架构

- **语言：** Go 1.26
- **入口点：** 根目录 `main.go`（`cmd/` 包含 ~110 个 cobra 命令文件）
- **架构模式：** 多代理网关 + 车道调度器
- **关键模块：** 网关（WS + HTTP）、代理循环（think-act-observe）、提供商（Anthropic 原生、OpenAI 兼容、20+ 总计）、工具注册表（fs、exec、web、memory、MCP）、存储（PostgreSQL；通过 `-tags sqliteonly` 的 SQLite-only 构建模式）、频道（Telegram、Discord、Slack、WhatsApp、Feishu、Zalo、Facebook、Bitrix24、Pancake）、调度器（车道并发）、技能（SKILL.md + BM25）、记忆（pgvector）
- **MCP 状态：** 适配器 — stdio/SSE/streamable-http
- **部署：** 二进制 + Docker（~50 MB Alpine）
- **LLM 支持：** 20+ 提供商
- **内存：** PostgreSQL + pgvector（混合搜索）
- **数据库：** PostgreSQL 15+（默认；可选 SQLite-only 构建模式 -tags sqliteonly）
- **安全性：** 5 层防御 — 速率限制、提示注入检测、SSRF 保护、Shell 拒绝模式、AES-256-GCM
- **测试：** `go test`，含 race 检测器的集成测试

### 架构图

```mermaid
graph TB
    subgraph Clients
        WEB["Web 仪表板"]
        TG["Telegram"]
        DC["Discord"]
        SL["Slack"]
        API["HTTP API"]
    end
    subgraph Gateway["GoClaw 网关"]
        WS["WebSocket RPC"]
        REST["HTTP Server"]
        CM["Channel Manager"]
        BUS["Message Bus"]
        SCHED["车道调度器"]
        ROUTER["代理路由器"]
        LOOP["代理循环"]
        TOOLS["工具注册表"]
        LLM["LLM 提供商"]
    end
    subgraph Storage
        PG["PostgreSQL + pgvector"]
    end
    WEB --> WS
    TG & DC & SL --> CM
    API --> REST
    WS & REST & CM --> BUS
    BUS --> SCHED
    SCHED --> ROUTER
    ROUTER --> LOOP
    LOOP --> TOOLS
    LOOP --> LLM
    LOOP --> PG
```

---

## IronClaw

**分类：** Rust | 快速增长 | 个人/企业（混合）
**仓库：** [github.com/nearai/ironclaw](https://github.com/nearai/ironclaw)
**状态：** 活跃（重启架构；2026 年 12 月的修订点是上游 main tip 的 2026-09-10）

### 概述

IronClaw 是一个基于 Rust 的安全个人 AI 助手，优先考虑数据保护和自我扩展能力。2026 年代码库完成了全面的引擎迁移：v1 单体和后来的 engine v2 都被移除，取而代之的是**重启代理架构**——一个由 60+ crate 组成的 Cargo 工作区，组织为 10 个 crate 家族（内核、车道、循环、基质、域、扩展、事件、应用、产品、合约），并由 `ironclaw_architecture_tests` 强制执行七层依赖矩阵。`old_engine_v2` 标签锚定在跟踪的修订点，标记了已退役的引擎线，而非当前设计。

### 关键原则

- 安全优先，纵深防御
- 你的数据属于你（本地、加密、无遥测）
- 通过动态工具构建实现自我扩展
- 透明设计（开源、可审计）
- WASM 工具基于能力的权限控制

### 核心架构

- **语言：** Rust（Cargo 工作区，60+ crate，10 个家族）
- **入口点：** `crates/app/ironclaw_cli/src/main.rs`（工作区默认成员；旧的根 `src/` 树不再存在）
- **架构模式：** 单代理（重启架构，内核 → 车道 → 循环），事件驱动
- **关键模块：** 内核/循环 crate（代理编排）、车道（`ironclaw_wasm` WASM 沙箱通过 wasmtime、`ironclaw_mcp`）、基质（PostgreSQL 通过 deadpool/tokio-postgres；第一类 libsql 通过 `ironclaw_libsql_runtime`）、扩展（注册表/主机/管理器 + Telegram、Slack、Web 应用包）、事件（事件驱动）、产品 crate（WebUI、OpenAI 兼容端点）
- **MCP 状态：** 适配器 — 与 WASM 工具并列的专用 MCP 车道
- **部署：** 跨平台（Mac、Win、Linux）
- **LLM 支持：** 多提供商（NEAR AI、OpenAI 兼容）
- **内存：** PostgreSQL 或 libsql，带向量 + 全文搜索
- **数据库：** PostgreSQL 15+ 或 libsql（SQLite 兼容）
- **安全性：** WASM 沙箱能力权限控制、主机边界凭证注入、提示注入防御、无遥测
- **测试：** `cargo test`，含 testcontainers 的集成测试，架构测试强制执行 crate 依赖矩阵

### 架构图

```mermaid
graph TD
    A[CLI 入口：ironclaw_cli] --> B[App Crate]
    B --> C[内核]
    C --> D[代理循环]
    D --> E[车道]
    E --> F[WASM 沙箱：ironclaw_wasm]
    E --> G[MCP 车道：ironclaw_mcp]
    E --> H[内置工具]
    D --> I[扩展：registry/host/manager]
    I --> I1[Telegram]
    I --> I2[Slack]
    I --> I3[Web 应用]
    D --> J[基质]
    J --> J1[PostgreSQL]
    J --> J2[libsql 运行时]
    C --> K[事件溯源：ironclaw_event_*]
    B --> L[产品：WebUI + OpenAI 兼容端点]
```

---

## NanoClaw

**分类：** TypeScript（Node.js） | Docker 合作伙伴 | 个人力量倍增器
**状态：** 活跃 — v2 架构（v2026.10.0-17，2026 年 10 月修订点）

### 概述

NanoClaw 是一个个人 Claude 助手。自 v2 重写（在 `docs/v1-to-v2-changes.md` 中记录）以来，它不再是"一个 Node 进程，一个 SQLite 文件和原生频道适配器"：v2 是一个**主机，为每个会话生成 Docker 容器**，将状态拆分到中央数据库加上每会话数据库对，通过显式实体模型（多对多代理↔组映射 + `user_roles` 所有者/管理员）路由消息，并通过技能安装频道。WhatsApp 仍是旗舰频道（通过 Baileys），Discord 和 Telegram 适配器通过频道注册表可插拔。

### 关键原则

- 主机 + 每会话容器隔离（v2）
- 显式实体模型，基于角色的访问（所有者/管理员）
- 频道以 skill 形式安装，经可插拔注册表
- 中央 + 每会话状态拆分
- Claude Agent SDK 在容器内执行

### 核心架构

- **语言：** TypeScript（Node.js）
- **入口点：** `src/index.ts`
- **架构模式：** 主机编排器生成每会话容器（v2）
- **关键模块：** 主机编排器、实体模型路由器、频道注册表（`src/channels/channel-registry.ts`；WhatsApp 通过 Baileys、Discord、Telegram 适配器）、容器运行器（`src/container-runner.ts`，Docker 驱动）、Claude Agent SDK 运行器（`container/agent-runner/`，@anthropic-ai/claude-agent-sdk）、中央 + 每会话 SQLite（better-sqlite3）、任务调度器
- **MCP 状态：** 抵制 — CLI 优先，基于容器，偏好直接工具执行
- **部署：** macOS（launchctl）+ 每会话 Docker 容器
- **LLM 支持：** Claude Agent SDK
- **内存：** 每会话和每组 CLAUDE.md 文件
- **数据库：** SQLite（中央 + 每会话对）
- **安全性：** 每会话容器隔离；所有者/管理员用户角色
- **测试：** 未指定

### 架构图

```mermaid
graph TD
    A[主机：src/index.ts] --> B[实体模型路由器]
    A --> C[频道注册表]
    C --> C1[WhatsApp：Baileys]
    C --> C2[Discord 适配器]
    C --> C3[Telegram 适配器]
    B --> D[容器运行器：每会话 Docker]
    D --> E[容器中的 Claude Agent SDK]
    E --> F[每会话文件系统 + SQLite]
    E --> G[每组记忆：CLAUDE.md]
    A --> H[中央数据库：SQLite]
    A --> I[任务调度器]
```

---

## Nanobot

**分类：** Python 3.11+ | ~37K stars | 个人力量倍增器
**状态：** 活跃

### 概述

Nanobot 起步时是超轻量级个人 AI 助手（"核心约 4,000 行，比 OpenClaw 小 99%"），但已远超这一定位：截至 2026 年 12 月的修订点，仅 `nanobot/agent/` 包就有约 25,000 行（整个包约 177k 行），并新增了 `gateway/`、`sdk/`、`bus/`、`audio/`、`apps/`、`tui/` 和 `webui/` 子系统。通过 `pip install nanobot-ai` 安装。

### 关键原则

- 起步超轻量（2026 年 5 月核心约 4,000 LOC；到 2026 年 12 月 agent 包约 25k LOC）
- 研究就绪，代码清晰易读
- 一键部署，简单易用
- MCP 协议支持
- 通过 LiteLLM 支持多个 LLM 提供商

### 核心架构

- **语言：** Python 3.11+
- **入口点：** `nanobot/__main__.py`（CLI 通过 Typer）
- **架构模式：** 单代理 + 子代理支持
- **关键模块：** 代理编排器、频道（18 个：Telegram、Discord、Slack、WhatsApp、Feishu、QQ、Email、Matrix、DingTalk、Linear、Mattermost、MoChat、MS Teams、NapCat、Signal、WebSocket、WeCom、Weixin）、提供商（LiteLLM）、技能（ClawHub）、会话管理器、MCP 桥接，以及 gateway/、sdk/、bus/、audio/、apps/、tui/、webui/ 子系统
- **MCP 状态：** 无 — MCP 桥接可用但非核心
- **部署：** 跨平台（Python + Docker）
- **LLM 支持：** 通过 LiteLLM 多提供商（Anthropic、OpenAI、DeepSeek、Qwen、Moonshot 等）
- **内存：** 会话历史，可配置保留策略
- **数据库：** SQLite
- **安全性：** 安全加固
- **测试：** tests/ 目录

### 架构图

```mermaid
graph TB
    A[CLI 入口：__main__.py] --> B[代理编排器]
    B --> C[推理引擎]
    C --> D[工具执行]
    D --> D1[技能]
    D --> D2[MCP 桥接]
    B --> E[会话管理器]
    B --> F[Cron 调度器]
    B --> G[频道管理器]
    G --> G1[Telegram]
    G --> G2[Discord]
    G --> G3[Slack]
    G --> G4[WhatsApp]
    G --> G5[Feishu]
    G --> G9[CLI]
    B --> H[提供商管理器]
    H --> H1[Anthropic]
    H --> H2[OpenAI]
    H --> H3[DeepSeek]
    B --> I[ClawHub 集成]
```

---

## ZeroClaw

**分类：** Rust | ~29K stars | 个人力量倍增器
**状态：** 活跃 — microkernel 转型进行中（2026 年 12 月修订点为 v0.8.5-273；上游已发布 v0.9.x，含 OIDC/ADR-016 与 zerocode 应用）

### 概述

ZeroClaw 是一个 Rust 优先的自主代理运行时，为高性能和效率设计——<5MB RAM，<10ms 冷启动。使用 trait 驱动的模块化架构实现可插拔组件。生态系统中当前的性能领先者。

### 关键原则

- KISS（保持简单）
- YAGNI + DRY + 三法则
- SRP + ISP（单一责任 + 接口隔离）
- 快速失败 + 显式错误
- 默认安全 + 最小权限
- 确定性 + 可重现性

### 核心架构

- **语言：** Rust
- **入口点：** `src/main.rs`
- **架构模式：** 单代理 + trait 扩展
- **关键模块：** 处于 **microkernel 转型**中的 workspace crates（实现正从 `src/` 单体迁入 publish 封禁的 crates；`src/providers` 现在只剩薄壳）、配置、代理编排、网关（webhook 服务器）、安全（策略、配对、密钥）、内存（markdown/sqlite + 嵌入向量）、提供商（20+ 原生 provider crate + 兼容模型目录）、频道（50+ 个频道实现：telegram/matrix/discord/slack/signal/imessage/irc/line/lark/dingtalk/qq/nostr/bluesky/reddit/notion/gmail/amqp 等）、工具（shell、file、memory、browser）、外设（STM32、RPi GPIO），以及新增的 `apps/`：zerocode（编码代理）、zerorelay、tauri（桌面）
- **MCP 状态：** 适配器 — stdio/SSE
- **部署：** 原生（Linux 等）；跨平台
- **LLM 支持：** 20+ 原生 provider crate + 兼容模型目录
- **内存：** Markdown/SQLite 配合嵌入向量和向量合并
- **数据库：** SQLite
- **安全性：** 首要安全，互联网邻接；基于策略
- **测试：** Rust 测试

### 架构图

*源文档中无可用图表。*

---

## HiClaw (AgentTeams)

**分类：** Python（Manager）+ Go（K8s Controller）+ Shell | 活跃开发 | 企业自动化
**状态：** 活跃 — 上游已改名 **AgentTeams**（helm registry `agentteams/`）；2026 年 12 月修订点为 v1.2.5 + Dashboard v1.3.1

### 概述

HiClaw 是一个企业级多代理运行时，将 Kubernetes 风格的声明式资源引入 AI 代理编排，上游以 **AgentTeams** 之名开发。管理-工作者架构，配备团队模板、工作者模板市场和基于 Nacos 的技能注册中心。当前修订点新增 `agentteams-controller`（Kubernetes controller + Helm chart）与 Dashboard；manager 默认运行时为 `openclaw`，自 v1.2.3 起推荐 QwenPaw（`qwenpaw`）作为本地运行时，另有 hermes/deepseek-harness/openhuman 等工作者 harness。

### 关键原则

- Kubernetes 风格声明式资源（YAML Worker/Team/Human）
- 管理-工作者编排模式
- 企业级多租户支持
- 工作者模板市场 + 多 harness 工作者
- 基于 Nacos 的技能发现

### 核心架构

- **语言：** Python（manager：`manager/src/agentteams_manager/`）+ Go（Kubernetes controller：`agentteams-controller/`）+ Shell
- **入口点：** `hiclaw` CLI + Docker Compose / Helm
- **架构模式：** 管理-工作者
- **关键模块：** Worker/Team/Human YAML 资源、Manager 运行时（默认 `openclaw`；可选 CoPaw/QwenPaw）、Nacos 技能注册中心、工作者模板市场、`agentteams-controller`（K8s controller + Helm chart）、Dashboard
- **MCP 状态：** 适配器
- **部署：** Docker Compose（开发），Helm / Kubernetes（生产）
- **LLM 支持：** 网关管理
- **内存：** MinIO 共享文件系统
- **数据库：** Tuwunel（Matrix）状态存储 + MinIO 对象存储——捆绑栈为 Tuwunel + MinIO + Higress 网关 + controller，无 PostgreSQL
- **安全性：** 网关凭证隔离；多租户工作空间隔离
- **测试：** 未指定

### 架构图

```mermaid
graph TB
    A[CLI 入口：hiclaw] --> B[资源管理器]
    B --> C[工作者资源：YAML]
    B --> D[团队资源：YAML]
    B --> E[人力资源：HITL]
    C --> F[工作者模板]
    C --> F1[工作者 Harness：hermes / deepseek / openhuman / qwenpaw]
    D --> G[团队定义]
    E --> H[人类代理]
    B --> I[Manager 运行时：openclaw / QwenPaw]
    I --> J[Nacos 技能注册中心]
    I --> K[Tuwunel 状态存储]
    I --> L[MinIO 文件存储]
    B --> M[agentteams-controller：K8s + Helm]
    B --> N[Dashboard]
```

---

## Hermes-Agent

**分类：** Python | 研究驱动 | 个人力量倍增器
**状态：** 活跃

### 概述

Hermes-Agent 是一个研究驱动的个人 AI 代理，实现了先进的上下文管理技术——上下文压缩、已解决问题追踪和上下文分隔符。AllClaws 验证（2026 年 5 月）发现其基础设施良好，但夸大了"自我改进"声明。

### 关键原则

- 研究驱动的提示词工程
- 上下文压缩防止过时答案
- 已解决问题追踪
- 清晰上下文分隔符
- 竞争对手启发技术

### 核心架构

- **语言：** Python
- **入口点：** `hermes` CLI
- **架构模式：** 单代理 + 上下文管理
- **关键模块：** 上下文压缩引擎、已解决问题追踪器、上下文分隔符系统、提示词工程层、会话管理器、工具执行器（MCP + 自定义工具）
- **MCP 状态：** 原生 — MCP 集成用于工具执行
- **部署：** Linux、macOS、云端
- **LLM 支持：** Anthropic、OpenAI、OpenRouter
- **内存：** 会话历史 + 基于文件的持久化
- **数据库：** SQLite
- **安全性：** 研究驱动的安全检查
- **测试：** pytest

### 架构图

```mermaid
graph TD
    A[CLI 入口：hermes] --> B[上下文管理器]
    B --> C[上下文压缩]
    B --> D[已解决问题追踪器]
    B --> E[上下文分隔符]
    A --> F[提示词工程层]
    F --> G[竞争对手启发提示词]
    F --> H[安全检查]
    A --> I[会话管理器]
    I --> J[会话持久化]
    I --> K[历史管理]
    A --> L[工具执行器]
    L --> M[MCP 服务器]
    L --> N[自定义工具]
    A --> O[频道管理器]
    O --> P[Telegram]
    O --> Q[Discord]
```

---

## Claw-AI-Lab

**分类：** Python 3.11+ + Node.js 18+ | 学术 | 学术
**状态：** 活跃

### 概述

Claw-AI-Lab 是一个实验室原生多代理研究平台，用于交互式和可扩展的 AI 驱动科学研究。从单个提示创建完整的 AI 研究实验室，具有可定制角色和基于 FIFO 的调度，支持三种研究模式：探索、讨论、复现。

### 关键原则

- 实验室原生多代理研究平台
- 基于 FIFO 的调度框架，支持并行执行
- 人在环路，具有干预能力
- 跨项目知识共享
- 三种研究模式：探索、讨论、复现

### 核心架构

- **语言：** Python 3.11+（后端）、Node.js 18+（前端）
- **入口点：** `start.sh`
- **架构模式：** 多代理研究管道（FIFO 调度）
- **关键模块：** 多代理编排器、Claw Code Harness、沙箱执行器、知识库（Markdown/Obsidian）、React Web 仪表板、LLM 提供商管理器（含回退链）
- **MCP 状态：** N/A
- **部署：** 跨平台（Python + Node.js）
- **LLM 支持：** 多模型 + 回退链
- **内存：** 知识库（Markdown/Obsidian）
- **数据库：** 基于项目的存储
- **安全性：** HITL 门控 + 沙箱执行
- **测试：** 端到端管道测试

### 架构图

```mermaid
graph TB
    A[start.sh 入口] --> B[后端 Python]
    A --> C[前端 Node.js]
    B --> D[多代理编排器]
    D --> E[Claw Code Harness]
    D --> F[沙箱执行器]
    D --> G[知识库]
    D --> H[LLM 提供商管理器]
    E --> I[本地代码库]
    F --> L[实验运行器]
    C --> M[Web 仪表板]
    M --> N[事件流]
    M --> P[Artifact 检查器]
    M --> Q[回滚和恢复]
    H --> R[主要模型]
    H --> S[编码模型]
    H --> T[图像模型]
    H --> U[回退链]
```

---

## 第二部分：外部框架（15 个平台）

---

## SmolAgents

**分类：** Python | ~26.7K stars | 个人力量倍增器
**仓库：** [github.com/huggingface/smolagents](https://github.com/huggingface/smolagents)
**状态：** 活跃

### 概述

Hugging Face 的超轻量级 AI 代理库（~1,000 LOC 核心）。其根本特征是代码优先范式——代理将操作表达为可执行的 Python 代码，而非抽象工具调用。展示了代理框架可以做到多么精简。

### 关键原则

- 最小核心（~1,000 行）
- 代码优先范式——代理编写并执行 Python
- 极简入门
- Hugging Face 生态集成
- E2B 沙箱执行

### 核心架构

- **语言：** Python
- **入口点：** 库导入（`from smolagents import CodeAgent`）
- **架构模式：** 单代理（代码生成）
- **关键模块：** CodeAgent、HfApiModel、沙箱工具执行、记忆系统
- **MCP 状态：** N/A
- **部署：** 混合
- **LLM 支持：** Hugging Face 推理 API（免费层级）
- **内存：** 对话上下文和结果追踪
- **数据库：** 未指定
- **安全性：** E2B 沙箱
- **测试：** 未指定

### Claw 生态比较

| 方面 | SmolAgents | Nanobot | NanoClaw |
|------|------------|---------|----------|
| **核心 LOC** | ~1,000 | ~4,000 | ~10,600 |
| **范式** | 代码生成 | 工具调用 | 容器优先 |
| **沙箱** | E2B | 原生 | Docker |
| **生态** | Hugging Face Hub | 自定义 | 自定义 |

---

## LangGraph

**分类：** Python、TypeScript | 企业采用 | 企业自动化
**仓库：** [github.com/langchain-ai/langgraph](https://github.com/langchain-ai/langgraph)
**状态：** 活跃

### 概述

基于图的编排框架，用于构建有状态的多代理 AI 应用程序。基于 LangChain 构建，将 AI 工作流建模为有向图，具有检查点持久化。通过 LangChain 生态系统成为企业领导者。

### 关键原则

- 基于图的工作流
- 有状态执行，含检查点
- 人在环路模式
- 并行执行支持
- 企业就绪的生产模式

### 核心架构

- **语言：** Python、TypeScript
- **入口点：** 库导入
- **架构模式：** 图编排
- **关键模块：** StateGraph（类型化状态）、节点（代理/工具）、边（条件路由）、检查点、子图
- **MCP 状态：** N/A
- **部署：** 云端
- **LLM 支持：** 通过 LangChain 生态
- **内存：** 内置检查点
- **数据库：** 未指定
- **安全性：** 未指定
- **测试：** 未指定

### Claw 生态比较

| 方面 | LangGraph | ClawTeam | GoClaw |
|------|-----------|----------|--------|
| **编排** | 基于图 | 领导-工作者 | 基于团队 |
| **状态** | 检查点 | Git worktrees | PostgreSQL |
| **类型安全** | 类型化状态 | 无类型 | Go 类型 |

---

## CrewAI

**分类：** Python | 活跃开发 | 企业自动化
**仓库：** [github.com/crewaiinc/crewai](https://github.com/crewaiinc/crewai)
**状态：** 活跃

### 概述

编排角色扮演自主 AI 代理的 Python 框架。每个代理有定义的角色、目标和背景故事。开创了基于角色的多代理系统方法。

### 关键原则

- 基于角色的代理（角色、目标、背景故事）
- 自动任务委派
- 顺序/并行工作流
- 外部工具使用
- 人在环路批准

### 核心架构

- **语言：** Python
- **入口点：** 库导入（`from crewai import Agent, Task, Crew`）
- **架构模式：** 多代理（基于角色）
- **关键模块：** Agent（基于角色的实体）、Task（工作单元）、Crew（代理集合）、Process（顺序/并行/分层）
- **MCP 状态：** N/A
- **部署：** 混合
- **LLM 支持：** 未指定
- **内存：** 内存状态
- **数据库：** 未指定
- **安全性：** HITL 批准门控
- **测试：** 未指定

### Claw 生态比较

| 方面 | CrewAI | ClawTeam |
|------|--------|----------|
| **协调** | 基于角色的故事 | 领导-工作者 |
| **状态** | 内存中 | Git worktrees |
| **沟通** | 直接消息 | 收件箱系统 |
| **隔离** | 进程级 | 文件系统（worktrees） |

---

## Swarms

**分类：** Python | ~5K stars | 企业自动化
**仓库：** [github.com/kyegomez/swarms](https://github.com/kyegomez/swarms)
**状态：** 活跃

### 概述

企业级、生产就绪的多代理编排框架。专注于大规模部署的可扩展性和可靠性。自称"最可靠、可扩展和灵活的多代理编排框架"。

### 关键原则

- 企业级可靠性
- 大规模代理部署
- 异步子代理（v10+）
- SkillOrchestra 能力管理
- "代理经济"愿景

### 核心架构

- **语言：** Python
- **入口点：** 库导入
- **架构模式：** 多代理（异步编排）
- **关键模块：** Swarm（代理集合）、Orchestrator（生命周期）、Skills（可重用能力）、Tools（外部集成）
- **MCP 状态：** N/A
- **部署：** 云端
- **LLM 支持：** 未指定
- **内存：** 未指定
- **数据库：** 未指定
- **安全性：** 未指定
- **测试：** 未指定

### Claw 生态比较

| 方面 | Swarms | GoClaw | HiClaw |
|------|--------|--------|--------|
| **目标** | 企业编排 | 多代理网关 | 多代理运行时 |
| **语言** | Python | Go | Go + Shell |
| **架构** | 异步技能 | 车道调度器 | 管理-工作者 |

---

## OpenAgents

**分类：** TypeScript | 活跃开发 | 企业自动化
**仓库：** [github.com/openagents-org/openagents](https://github.com/openagents-org/openagents)
**状态：** 活跃

### 概述

分布式 AI 代理网络的 TypeScript 框架。哲学："Your agents are everywhere"——跨分布式基础设施的代理处理数据库、营销和用户回复。展示了 TypeScript 作为代理框架一流语言。

### 关键原则

- 分布式代理，位于不同服务器
- TypeScript 优先实现
- 云原生设计
- 多位置部署

### 核心架构

- **语言：** TypeScript
- **入口点：** 库导入
- **架构模式：** 多代理（分布式网络）
- **关键模块：** 代理工作区、网络协调、云集成
- **MCP 状态：** N/A
- **部署：** 云端（分布式）
- **LLM 支持：** 未指定
- **内存：** 未指定
- **数据库：** 未指定
- **安全性：** 未指定
- **测试：** 未指定

### Claw 生态比较

| 方面 | OpenAgents |
|------|------------|
| **部署** | 分布式云 |
| **语言** | TypeScript |
| **关注点** | 分布式规模 |

---


**状态：** 上游已归档（2027-01-02 核实）——于 Q1 2027 评审退出目录（治理 §5.0）。矩阵条目已移除；见历史附录。

---

## kimi-code

**分类：** TypeScript | ~1.4K stars | 个人力量倍增器
**仓库：** [github.com/MoonshotAI/kimi-code](https://github.com/MoonshotAI/kimi-code)
**状态：** 活跃

### 概述

MoonshotAI 的下一代代理框架，以 monorepo 形式构建，采用插件架构并支持 MCP。为构建自定义 AI 代理提供可扩展的工具与代理编排能力。

### 关键原则

- Monorepo 架构，内聚开发
- 插件架构，面向可扩展性
- MCP（Model Context Protocol）支持
- MIT 开源许可证

### 核心架构

- **语言：** TypeScript
- **入口点：** 库 / CLI
- **架构模式：** 基于插件的代理框架（monorepo）
- **关键模块：** Agent 核心、插件注册表、MCP 集成、工具系统
- **MCP 状态：** 适配器 — 经插件架构支持 MCP
- **部署：** 跨平台
- **LLM 支持：** MoonshotAI（Kimi）
- **内存：** 未指定
- **数据库：** 未指定
- **安全性：** 未指定
- **测试：** 未指定

### 架构图

```mermaid
graph TD
    A[入口点] --> B[Agent 核心]
    B --> C[插件注册表]
    C --> C1[插件 A]
    C --> C2[插件 B]
    C --> C3[插件 N]
    B --> D[MCP 集成]
    B --> E[工具系统]
    B --> F[LLM 提供商]
```

---

## AgentScope

**分类：** Python 3.11+ | ~25.8K stars | 个人/企业（混合）
**仓库：** [github.com/agentscope-ai/agentscope](https://github.com/agentscope-ai/agentscope)
**状态：** 活跃

### 概述

阿里巴巴生产级多代理框架，具有事件驱动流式传输、原生 MCP 支持、细粒度权限控制和多租户 FastAPI 服务。设计理念是充分利用模型能力，而非过度编排。

### 核心原则

- 事件驱动流式架构
- 最小化编排 — 充分利用模型推理能力
- 多租户与多会话隔离
- 细粒度权限系统控制工具/资源访问
- 可扩展中间件可组合到代理循环中

### 核心架构

- **语言：** Python 3.11+
- **入口：** 库导入 (`from agentscope.agent import Agent`) 或 FastAPI 服务
- **架构模式：** 多代理（事件驱动，流式）
- **关键模块：** Agent（ReAct 循环）、Model（11 个提供商包：DashScope、OpenAI chat/response、Anthropic、DeepSeek、Gemini、MiniMax、Moonshot、Ollama、Volcengine、xAI）、Tool/Toolkit（内置 + MCP）、Workspace（6 种沙箱后端：本地、Docker、E2B、Kubernetes、Bubblewrap、Apple Containers；另有 Daytona）、权限引擎、事件总线、中间件（追踪、mem0 长期记忆、模型路由、RAG、预算、TTS）、App（FastAPI 服务含存储/会话/团队）；新增顶层模块：classifier、console、credential、asr、realtime、tui、sop、skill、rag、pipeline、embedding
- **MCP 状态：** 原生 — 内置 MCP 客户端（stdio + HTTP/SSE/streamable）
- **部署：** 混合 — 本地库 + FastAPI 生产服务
- **LLM 支持：** DashScope (Qwen)、OpenAI、Anthropic、DeepSeek、Gemini、MiniMax、Moonshot、Ollama、Volcengine、xAI
- **记忆：** 会话内状态 + mem0 中间件长期记忆
- **数据库：** Redis（可选，服务存储）；否则内存
- **安全：** 权限引擎（bypass/ask 模式，规则引擎）、工作区沙箱（本地/Docker/E2B/K8s/Bubblewrap/Apple Containers）
- **测试：** 约 122,500 行测试代码，200+ 文件（2026 年 12 月计数；高于 8 月的约 42,800）

### 架构图

```mermaid
graph TB
    A[库导入 / FastAPI 入口] --> B[Agent ReAct 循环]
    B --> C[事件总线]
    C --> D[模型提供商]
    C --> E[工具执行]
    E --> E1[内置工具]
    E --> E2[MCP 服务]
    E --> E3[工作区沙箱]
    E3 --> E3a[本地]
    E3 --> E3b[Docker]
    E3 --> E3c[E2B]
    B --> F[权限引擎]
    B --> G[中间件栈]
    G --> G1[OpenTelemetry]
    G --> G2[长期记忆 mem0]
    G --> G3[预算控制]
    G --> G4[TTS]
    B --> H[存储]
    H --> H1[Redis]
    H --> H2[内存]
```

### Claw 生态比较

| 方面 | AgentScope | LangGraph | AutoGen |
|------|-----------|-----------|---------|
| **架构** | 事件驱动流式 | 图编排 | 对话消息 |
| **MCP** | 原生 | 无 | 无 |
| **沙箱** | 本地/Docker/E2B | 未指定 | Docker |
| **多租户** | 内置 (FastAPI + Redis) | 未指定 | 未指定 |
| **LLM 提供商** | 11 | 通过 LangChain | 多种 |

*AutoGen 已于 2026 年 10 月被上游归档并退出目录（见历史附录）；此对比表保持原样。*

---

## eliza

**分类：** TypeScript | ~18.7K stars | Apache-2.0 | 个人/企业
**仓库：** [github.com/elizaOS/eliza](https://github.com/elizaOS/eliza)
**版本：** v2.0.4
**状态：** 活跃（5 次提交/天）

### 概述

eliza 是一个用 TypeScript 构建的 monorepo "智能体操作系统"。它将 27 个子包（agent、core、app、cli、plugins 等）打包成插件优先的代理 OS。内置社交、加密和消息频道连接器（Discord、Telegram、Slack），支持多平台部署。在 eliza 中一切皆为插件——从频道到模型提供商再到角色定义。（本条目早期版本列出 `os` 与 `lifeops` 为包；2026 年 12 月审计发现它们是 `core`/`app` 内的运行时模块——如 `core/src/lifeops-passive-connectors.ts`——并非独立包。）

### 关键原则

- 插件优先架构 — 频道、提供商和角色均为插件
- Monorepo "智能体 OS"，含 27 个内聚包
- 全 TypeScript 实现（agent、core、app、cli、plugins）
- 多平台部署，含社交/加密/消息连接器
- 角色驱动的代理定义

### 核心架构

- **语言：** TypeScript
- **入口点：** Monorepo 包（agent/core/app 入口）
- **架构模式：** 基于插件的代理操作系统（monorepo）
- **关键模块：** agent、core（含 lifeops 被动连接器）、app、cli、plugins（27 包）；频道插件（Discord、Telegram、Slack）；模型提供商插件；角色定义插件
- **MCP 状态：** 适配器 — 通过插件集成
- **部署：** 多平台（跨平台）
- **LLM 支持：** 通过插件多提供商
- **记忆：** 基于插件的记忆（未详细指定）
- **数据库：** 未指定
- **安全性：** 未指定
- **测试：** 未指定

### 架构图

```mermaid
graph TB
    A[Monorepo 入口] --> B[core]
    A --> C[agent]
    A --> D[app]
    A --> E[cli]
    A --> F[plugins]
    F --> F1[频道插件]
    F1 --> F1a[Discord]
    F1 --> F1b[Telegram]
    F1 --> F1c[Slack]
    F --> F2[模型提供商插件]
    F --> F3[角色定义插件]
    C --> G[代理循环]
    G --> H[插件注册表]
    H --> F
```

---

## agent-zero

**分类：** Python | ~18.3K stars | 自定义非标准许可证 | 个人
**仓库：** [github.com/agent0ai/agent-zero](https://github.com/agent0ai/agent-zero)
**版本：** v2.14（2026 年 12 月修订点，tag 精确匹配）
**状态：** 活跃（上游 main 位于 v2.16）

### 概述

agent-zero 是一个单代理自主框架，采用刻意扁平的架构。单个 `agent.py` 入口点编排通用自主助手，配套 Web UI（`run_ui.py`）。工具执行经 Docker 隔离，代理通过基于记忆的持久化在会话间学习。

### 关键原则

- 最小足迹 — 单个 `agent.py` 入口点
- 扁平架构（无深层包嵌套）
- Docker 隔离工具执行
- 跨会话基于记忆的学习
- 通用自主助手 + Web UI

### 核心架构

- **语言：** Python
- **入口点：** `agent.py`（或 `run_ui.py` 用于 Web UI）
- **架构模式：** 单代理自主循环
- **关键模块：** agent.py、models.py、prompts/、plugins/、extensions/、knowledge/、run_ui.py；较新的顶层目录：`agents/`（角色代理：agent0/default/developer/hacker/researcher/tiny-local）、`skills/`、`tools/`、`api/`、`helpers/`、`lib/`、`security-review/`、`webui/`
- **MCP 状态：** N/A
- **部署：** 本地 + Docker（工具执行隔离）
- **LLM 支持：** 多提供商
- **记忆：** 跨会话基于记忆的学习
- **数据库：** 未指定
- **安全性：** Docker 工具执行隔离
- **测试：** 未指定

### 架构图

```mermaid
graph TD
    A[入口：agent.py / run_ui.py] --> B[代理循环]
    B --> C[推理引擎]
    B --> D[工具执行]
    D --> D1[Docker 隔离]
    B --> E[记忆层]
    E --> E1[跨会话记忆]
    B --> F[知识库：knowledge/]
    B --> G[插件：plugins/]
    B --> H[扩展：extensions/]
    A --> I[Web UI：run_ui.py]
```

---

## praisonai

**分类：** Python | ~8.4K stars | MIT | 企业/个人
**仓库：** [github.com/MervinPraison/PraisonAI](https://github.com/MervinPraison/PraisonAI)
**版本：** v4.7.15（2026 年 12 月修订点；上游 v4.9.0）
**状态：** 极度活跃（每日发布）

### 概述

PraisonAI 是一个多代理 "AI 劳动力" 框架，按**三个 tier 九个包**组织（见 `ARCHITECTURE.md`）：`praisonaiagents` 核心、七个 tier-2 能力包（`praisonai-mcp` MCP 服务器宿主，含鉴权与能力适配器；`praisonai-sandbox` Docker/E2B/Modal/Sandlock 沙箱；`praisonai-deploy`、`praisonai-bot`、`praisonai-train`、`praisonai-browser`、`praisonai-desktop`），以及 `praisonai` 包装器。`src/` 另有 desktop、mobile、TypeScript 与 Rust 包（共 13 个包）。内置记忆与 RAG，支持 100+ 个 LLM，并自称 "自我改进"（该声明需独立验证）。是企业多代理编排领域 CrewAI、AutoGen 和 LangGraph 的直接竞争者。

### 关键原则

- 多代理 "AI 劳动力" 编排
- 三个 tier 九个包（核心 → 能力包 → 包装器）
- 内置记忆 + 跨代理 RAG
- 100+ 个 LLM 提供商支持
- 跨语言 SDK（Python、TypeScript、Rust）
- 自称 "自我改进" 能力（需验证）

### 核心架构

- **语言：** Python（+ TypeScript 和 Rust SDK）
- **入口点：** 库导入 / CLI
- **架构模式：** 多代理编排（三 tier 九包模型）
- **关键模块：** `praisonaiagents` 核心（编排、记忆子系统、RAG 管道、LLM 提供商抽象）；tier-2：`praisonai-mcp`（MCP 服务器宿主、鉴权、能力适配器）、`praisonai-sandbox`（Docker/E2B/Modal/Sandlock）、`praisonai-deploy`、`praisonai-bot`、`praisonai-train`、`praisonai-browser`、`praisonai-desktop`；包装器 `praisonai`；另有 desktop/mobile/Rust/TS 包
- **MCP 状态：** 适配器 — `praisonai-mcp` 提供 MCP 服务器宿主
- **部署：** 混合（本地 + 云端）
- **LLM 支持：** 100+ 提供商
- **记忆：** 内置（跨代理）
- **数据库：** RAG 支持的向量存储
- **安全性：** 经 praisonai-sandbox 的分层沙箱
- **测试：** 未指定

### 架构图

```mermaid
graph TB
    A[入口：CLI / 库] --> B[多代理编排器]
    B --> C[代理劳动力]
    B --> D[记忆子系统]
    B --> E[RAG 管道]
    B --> F[LLM 提供商抽象]
    F --> F1[100+ 提供商]
    B --> G[SDK 层]
    G --> G1[Python SDK]
    G --> G2[TypeScript SDK]
    G --> G3[Rust SDK]
    D --> H[向量存储]
```

---

## rocketride-server

**分类：** Python/C++ | ~5.0K stars | MIT | 企业
**仓库：** [github.com/rocketride-org/rocketride-server](https://github.com/rocketride-org/rocketride-server)
**版本：** client-mcp v1.5.0（monorepo 3.5.0；2026 年 12 月修订点）
**状态：** 活跃（今日更新）

### 概述

rocketride-server 是一个高性能 AI 管道引擎，含 C++ 核心和 150+ 个 Python 可扩展节点包。它是唯一被跟踪的具备原生 C++ 执行引擎的平台。管道以节点图而非对话方式组合。内置 20+ 个模型提供商节点、10 个存储节点（向量/图数据库）、VS Code 扩展、TypeScript/Python SDK 和 Docker 部署。

### 关键原则

- C++ 性能核心 + Python 可扩展性
- 基于节点的管道组合（节点图，非对话）
- 150+ 个 Python 可扩展节点包
- 广泛的提供商/存储支持（20+ 模型提供商节点，10 个存储节点）
- 一流工具链 — VS Code 扩展 + 多语言 SDK

### 核心架构

- **语言：** C++ 核心（CMake + vcpkg）+ Python 可扩展层
- **入口点：** 服务器 / SDK（TypeScript/Python）
- **架构模式：** 节点图管道引擎
- **关键模块：** C++ 执行核心（`packages/server`，CMakeLists）、150+ Python 节点包（`nodes/src/nodes/`：21 个 `llm_*` 提供商节点、10 个 `db_*`/`graph_*` 存储节点）、VS Code 扩展（`apps/vscode`）、TypeScript SDK（`packages/client-typescript`）、Python SDK（`packages/client-python`）、MCP 客户端（`packages/client-mcp` v1.5.0）
- **MCP 状态：** 适配器 — MCP 客户端支持（client-mcp v1.5.0）
- **部署：** Docker + 服务器
- **LLM 支持：** 13+ 提供商
- **记忆：** 向量存储支持（8+）
- **数据库：** 8+ 向量数据库
- **安全性：** Docker 隔离
- **测试：** 未指定

### 架构图

```mermaid
graph TB
    A[服务器入口 / SDK] --> B[C++ 执行核心]
    B --> C[节点图引擎]
    C --> D[150+ Python 可扩展节点]
    B --> E[模型提供商]
    E --> E1[20+ 提供商]
    B --> F[存储节点]
    F --> F1[10 个存储节点]
    A --> G[工具链]
    G --> G1[VS Code 扩展]
    G --> G2[TypeScript SDK]
    G --> G3[Python SDK]
    A --> H[Docker 部署]
```

---

---

## OpenWorker

**分类：** Python / Rust / TypeScript | ~12K 星 | 桌面原生 Agent
**仓库：** [github.com/andrewyng/openworker](https://github.com/andrewyng/openworker)
**状态：** 活跃（2026 年 12 月修订点为 v0.3.4）

### 概述

吴恩达团队开发的桌面原生 Agent 协作工具，基于 aisuite 构建。结合 Python Agent 引擎、React/Tauri 桌面 UI 和 Rust 语音转文字侧车进程；自 v0.3.x 起还可作为**无头运行时与 CLI**（`openworker up` / `openworker run`）运行。所有关键操作（写入、发送、shell 命令）均采用审批门控，原生集成 MCP 工具并支持逐工具控制。

### 关键原则

- aisuite 基础（跨 LLM 提供商的统一 chat-completions API）
- 审批门控操作（关键操作需人工确认）
- MCP 原生（任何 MCP 兼容工具均可插入，支持逐工具控制）
- BYO 模型（OpenAI、Anthropic、GLM、DeepSeek、Kimi、Qwen、Ollama）
- 上下文压缩（OPE-27：纯模块 + 引擎钩子 + 失败策略 + 持久化）
- 桌面 UI 与无头运行时/CLI 双部署形态

### 核心架构

- **语言：** Python（引擎）、Rust（语音转文字）、TypeScript（GUI）
- **入口点：** 桌面应用，或无头运行时 + CLI
- **架构模式：** 单 Agent、人在环路
- **核心模块：** `coworker/`（Agent 引擎、模型提供商、连接器、MCP 客户端、记忆、自动化；新增子系统：`headless/`、`automation/`、`teams/`、`server/` 本地代理服务器、`remote/`、`tui/`、`subscriptions/`，以及 reviewer/risk/audit 模块）、`surfaces/gui/`（React + Tauri 桌面应用）、`stt/`（Rust 语音转文字侧车）
- **MCP 状态：** 原生 — 逐工具控制 + 审批门控
- **部署：** 桌面应用，或无头运行时 + CLI
- **LLM 支持：** OpenAI、Anthropic、GLM、DeepSeek、Kimi、Qwen、Ollama
- **记忆：** 对话上下文 + 压缩
- **数据库：** 未指定
- **安全：** 所有关键操作需审批门控；Slack 集成受审批/考勤开关门控

---

## Dify

**分类：** Python + TypeScript | ~150K 星 | 可视化工作流平台
**仓库：** [github.com/langgenius/dify](https://github.com/langgenius/dify)
**状态：** 活跃（2026 年 12 月修订点为 v1.17.1；上游 v1.21.0）

### 概述

面向 LLM 应用的可视化工作流平台。拖拽式工作流节点定义 Agent 行为，无需代码。Open-core 许可（修改版 Apache 2.0）。AllClaws 跟踪的最商业化导向的平台。基础设施：PostgreSQL、Redis、Weaviate（向量数据库）。2026 年末，仓库在可视化工作流之外还新增了代理层：`dify-agent/`（独立的 Pydantic AI 服务，带原生能力与工具集）与 `dify-agent-runtime/`（Go 运行时：shellctl 服务器、PTY sanitizer、SQLite 退出记录器）。

### 关键原则

- 可视化管道（拖拽式工作流节点，而非代码）
- Open-core 许可（修改版 Apache 2.0，带多租户和 LOGO 限制）
- Skill 包（可配置上传限制，Skill 作为可部署制品）
- 代理层：dify-agent（Pydantic AI）+ dify-agent-runtime（Go）
- 多租户平台即服务

### 核心架构

- **语言：** Python（后端，v1.3.0 起使用 uv；要求 Python ~=3.13）、TypeScript（React、pnpm）、Go（`dify-agent-runtime/`）
- **入口点：** Docker Compose 部署
- **架构模式：** 可视化工作流、平台即服务（+ 独立代理服务）
- **核心模块：** `api/`（后端 API、工作流引擎、RAG）、`web/`（可视化工作流构建器 UI）、`docker/`（中间件编排）、`dify-agent/`（Pydantic AI 代理服务）、`dify-agent-runtime/`（Go 运行时：shellctl 服务器、PTY sanitizer、SQLite 退出记录器）、`sdks/`（nodejs/php 客户端）、`cli/`（Node CLI）、`skills/`（difyctl）
- **MCP 状态：** N/A
- **部署：** Docker Compose（自托管）或云
- **LLM 支持：** OpenAI、Anthropic、GLM、DeepSeek、Qwen、Ollama 及 100+ 提供商
- **记忆：** 按对话的会话管理
- **数据库：** PostgreSQL、Redis、Weaviate（向量数据库）
- **安全：** 多租户工作空间隔离

---

## Qwen-Agent

**分类：** Python | ~16.9K 星 | 模型耦合框架
**仓库：** [github.com/QwenLM/Qwen-Agent](https://github.com/QwenLM/Qwen-Agent)
**状态：** 活跃

### 概述

基于阿里通义千问模型的 Agent 构建框架。模型耦合设计——框架与模型协同设计，不同于模型无关框架。内置 Web GUI，不同于大多数将 UI 委托给独立项目的框架。

### 关键原则

- 模型耦合设计（为 Qwen 模型族深度优化）
- 框架与模型协同设计
- 内置 GUI（`qwen_agent/gui/`）
- setup.py 打包方式（符合阿里内部惯例）

### 核心架构

- **语言：** Python
- **入口点：** CLI / 库导入 / Web GUI
- **架构模式：** 模型耦合框架、单 Agent + 多 Agent
- **核心模块：** `qwen_agent/agents/`（ReAct、工具调用）、`qwen_agent/llm/`（Qwen、OpenAI 兼容）、`qwen_agent/tools/`（内置工具 + 注册）、`qwen_agent/memory/`（对话记忆）、`qwen_agent/multi_agent_hub.py`（多 Agent 协调）
- **MCP 状态：** N/A
- **部署：** 混合（本地 + 云）
- **LLM 支持：** Qwen-2.5、Qwen-VL、OpenAI 兼容
- **记忆：** 对话记忆管理
- **数据库：** 未指定
- **安全：** 未指定

---

## browser-use

**分类：** Python | ~109.7K 星 | 计算机操作（浏览器）
**仓库：** [github.com/browser-use/browser-use](https://github.com/browser-use/browser-use)
**状态：** 活跃（每日提交）
**准入：** 2026 年 8 月 18 日——第 35 个平台（Tier 1），首个计算机操作类别代表，依据治理 Q4-7 裁决

### 概述

领先的浏览器自动化 agent 框架：通过 Chromium（CDP）自主与 Web 交互的 AI agent，处理 DOM 状态并反复查询 LLM 决定下一步动作，直到任务完成。填补 2026 年 8 月覆盖审计识别的计算机操作类别缺口——生态中最大的未跟踪范式。

### 关键原则

- 浏览器原生 agent 循环（任务 → 导航 → 观察 DOM → 动作 → 循环）
- Pydantic v2 类型化动作 schema（强校验 + LLM 调用完整性）
- 云/生产双轨——`@sandbox()` 装饰器把本地代码升级为托管生产 agent
- 经第一方 `browser_use/llm/` 提供商模块实现模型无关（ChatBrowserUse、OpenAI、Anthropic、Google、Groq、Mistral、DeepSeek、Cerebras、AWS、Azure，LiteLLM 为其中一种选项）

### 核心架构

- **语言：** Python 3.11+
- **入口点：** 库（`from browser_use import Agent`）+ `browser-use` CLI
- **架构模式：** 单 agent 计算机操作循环（浏览器 actor + controller + DOM service）
- **核心模块：** `browser_use/agent/`（agent 循环、消息管理器、视图）、`browser_use/browser/`（Chromium CDP 会话）、`browser_use/controller/`（类型化动作注册表）、`browser_use/dom/`（DOM 树提取 + 序列化）、`browser_use/actor/`、`browser_use/beta/`
- **MCP 状态：** 以 MCP server 形态发布（`mcp-name: com.browser-use/browser-use`）——浏览器控制作为 MCP 工具暴露给其他 agent
- **部署：** 本地（uv/pip）或 Browser-Use Cloud（`@sandbox`）
- **LLM 支持：** 任意 LiteLLM 提供商；推荐 ChatBrowserUse
- **记忆：** 任务级历史；云端持久 profile（cookie/认证）
- **数据库：** 本地无；云端持久化
- **安全：** 沙箱浏览器上下文；可选隐身代理；profile 隔离
- **测试：** pytest + pre-commit

## 第三部分：CLI 编程代理（5 个平台）

---

## aider

**分类：** Python | ~68K stars | 个人力量倍增器
**仓库：** [github.com/paul-gauthier/aider](https://github.com/paul-gauthier/aider)
**状态：** 活跃（2026 年 12 月修订点为 v0.86.3.dev-53）

### 概述

aider 是一个终端中运行的 AI 结对编程工具，使开发者能够与 LLM 结对编程，在本地 git 仓库中编辑代码。最受欢迎的开源 AI 编程助手，拥有约 68K GitHub stars。

### 关键原则

- Git 感知 — 自动创建带有合理消息的提交
- 多模型 — 支持 Claude、GPT-4、DeepSeek 和 20+ 个 LLM
- 代码生成范式 — AI 直接在仓库中编辑代码
- 整仓库上下文 — 大型代码库的 map 模式
- 高性价比架构策略（map、architect 模式）

### 核心架构

- **语言：** Python
- **入口点：** `aider` CLI
- **架构模式：** REPL 结对编程 + git 集成
- **关键模块：** LLM 客户端、仓库 map、git 集成、聊天会话、编辑模式（whole、diff、architect）
- **MCP 状态：** 无
- **部署：** 本地（pip install）
- **LLM 支持：** 20+ 提供商（Anthropic、OpenAI、OpenRouter、通过 ollama 本地模型）
- **内存：** 基于会话（git 历史作为上下文）
- **数据库：** 无（文件系统）
- **安全性：** 仅本地执行
- **测试：** pytest

### 架构图

```mermaid
graph TD
    A[CLI 入口：aider] --> B[LLM 客户端]
    B --> C[Anthropic]
    B --> D[OpenAI]
    B --> E[本地模型]
    A --> F[仓库 Map]
    A --> G[Git 集成]
    A --> H[聊天会话]
    H --> I[Whole 编辑模式]
    H --> J[Diff 编辑模式]
    H --> K[Architect 模式]
    A --> L[会话记忆]
```

---

## copilot-cli

**分类：** 二进制分发（仓库内无源码） | GitHub 原生 | 个人力量倍增器
**仓库：** [github.com/github/copilot-cli](https://github.com/github/copilot-cli)（自 githubnext 迁移——链接于 2026-12-19 更正；.gitmodules 的 URL 一直是对的）
**状态：** 活跃（2026 年 12 月修订点为 v1.0.98）

### 概述

copilot-cli 是 GitHub 的 Copilot 驱动的终端代理，将 AI 辅助直接带入命令行。被跟踪的仓库只发布文档——`README.md`、`changelog.md` 与一个 `install.sh` 引导脚本（`curl … | bash`）；仓库内没有应用源码或包清单，因此下述模块级描述基于文档化的产品而非可审计代码。扩展性以 MCP 优先（默认内置 GitHub 的 MCP server，另支持 LSP），CLI 也可经 `copilot --acp` 以 **Agent Client Protocol（ACP）** 服务器模式暴露自身。

### 关键原则

- GitHub 原生 — 与 GitHub 工作流深度集成
- MCP 驱动的扩展性 — 默认内置 GitHub MCP server；支持 LSP
- ACP（Agent Client Protocol）服务器模式（`--acp`）
- 终端优先 — 原生工作于 shell 环境
- GitHub Copilot 基础设施 — 利用现有 Copilot AI 模型

### 核心架构

- **语言：** 经 `install.sh` 的二进制分发（仓库内仅有 README/changelog/安装脚本）
- **入口点：** CLI
- **架构模式：** 终端代理 + MCP 扩展性（+ 可选 ACP 服务器模式）
- **关键模块：** 无法从被跟踪仓库审计（无源码）；文档化表面：CLI、MCP server 集成、ACP 服务器模式、LSP
- **MCP 状态：** 适配器 — MCP 驱动的扩展性是文档化核心；ACP 为可选服务器模式
- **部署：** shell 引导脚本（`curl … | bash`），非 npm
- **LLM 支持：** GitHub Copilot
- **内存：** 基于会话
- **数据库：** 无
- **安全性：** GitHub 认证
- **测试：** 未指定

### 架构图

```mermaid
graph TD
    A[CLI 入口] --> B[MCP 客户端：GitHub MCP Server]
    B --> C[GitHub Copilot API]
    B --> D[终端 UI]
    A --> E[ACP 服务器模式：--acp]
    A --> F[GitHub 集成]
    F --> G[仓库上下文]
    F --> H[PR/Issue 上下文]
```

---

## codex

**分类：** Rust | ~86.9K stars | 个人力量倍增器
**仓库：** [github.com/openai/codex](https://github.com/openai/codex)
**许可证：** Apache-2.0
**状态：** 活跃

### 概述

Codex CLI 是 OpenAI 的轻量级终端编程代理，构建于 Rust（`codex-rs` Cargo 工作区）。基于 Rust 的 CLI 工具，支持分层操作系统沙箱执行，为开发者提供快速迭代式的 AI 辅助编程体验。README 已不再列出具体模型；代码与配置默认使用 GPT-5 家族（gpt-5.x 变体），取代早期的 GPT-4o/o3/o4-mini 一代。

### 关键原则

- 沙箱执行 — Linux 上 Landlock/seccomp（`linux-sandbox`）、macOS 上 Seatbelt、Windows 上 `windows-sandbox-rs`，另有 `execpolicy` 与更多沙箱后端（`mxc-sandbox`、`bwrap`）
- 最小依赖 — Rust 原生编译，零运行时依赖
- 快速迭代 — 简洁的 CLI → LLM → 沙箱化工具执行循环
- Rust 原生 — 高性能与内存安全

### 核心架构

- **语言：** Rust（`codex-rs` 工作区，100+ crate；Bazel 构建文件并列）
- **入口点：** `codex` CLI
- **架构模式：** CLI → LLM → 沙箱化工具执行循环
- **MCP 状态：** 适配器 — `codex-rs/codex-mcp`（MCP 服务器）与 `codex-rs/rmcp-client`（MCP 客户端）
- **部署：** 本地（二进制）
- **LLM 支持：** GPT-5 家族（代码默认 gpt-5.x 变体；早期 GPT-4o/o3/o4-mini 保留兼容）
- **内存：** 基于会话
- **数据库：** 无
- **安全性：** 分层 OS 沙箱（Landlock/Seatbelt/Windows 沙箱 + 执行策略）
- **测试：** `cargo test`

### 架构图

```mermaid
graph TD
    A[CLI 入口：codex] --> B[LLM 客户端]
    B --> C[GPT-5 家族]
    A --> F[沙箱执行器：Landlock / Seatbelt / Windows 沙箱]
    F --> G[Shell 命令]
    F --> H[文件系统操作]
    A --> I[MCP：codex-mcp 服务器 + rmcp-client]
    A --> J[会话管理器]
```

---

## pi

**分类：** TypeScript（Node.js 22.19+） | ~127.7K stars | MIT | 个人力量倍增器
**仓库：** [github.com/earendil-works/pi](https://github.com/earendil-works/pi)
**状态：** 活跃（2025-08 创建；每日推送；v1.10.0 于 2026-12-11 发布）

### 概述

Pi 是 Earendil Works 的极简、自扩展编程代理 CLI 与 TUI（badlogic/Mario Zechner 主导，mitsuhiko/Armin Ronacher 为第二贡献者）——2026-12-19 通过形态核查（一键安装器 `pi.dev/install.sh`、交互式 TUI——任意项目目录 `pi` 即用、print/JSON 自动化模式、RPC 控制、TypeScript SDK 的完整产品形态）从 harness 生态轨道晋升为完整平台。运行时就是用户自己的终端；harness 内刻意不设权限系统（「边界是部署关切，不是 harness 关切」）——隔离外置到容器或微虚拟机。扩展、技能、提示词模板与主题打包为 npm/git「Pi packages」；代理可以编写自己的扩展（自扩展范式）。OpenClaw 上游将 Pi 作为运行时集成。值得注意的维护者政策：新贡献者的 issue/PR 默认自动关闭、每日人工分拣（CONTRIBUTING.md）。

### 关键原则

- 自扩展范式 — 「pi 可以创建扩展，让它为你的用例写一个」
- 极简可扩展核心 — 强默认值；刻意不带 sub-agents 与 plan mode（自建或装包）
- harness 内无权限系统 — 边界外置（Gondolin micro-VM 扩展、Docker、OpenShell 沙箱模式）
- 压缩工程 — cache 感知的摘要；压缩/分支摘要请求用全新 session ID 并禁用 prompt-cache 写
- vendor 中立遥测 — 类型化契约 + 参考适配器 + 一致性测试
- 供应链加固 — 依赖钉死精确版本，可复现离线构建

### 核心架构

- **语言：** TypeScript（Node.js 22.19+）
- **入口点：** `pi` CLI（默认交互 TUI；print/JSON 自动化；RPC 服务器模式）
- **架构模式：** 编程代理 CLI（自扩展，TUI 产品）
- **关键模块：** npm 包 `agent`、`ai`、`coding-agent`（CLI/TUI）、`mcp`、`schema`、`durable`、`evals`、`env`、`codemode`、`chord`；扩展热加载自 `~/.pi/agent/extensions/` 或 `.pi/extensions/`；append-only 会话条目日志 + 树状分支
- **MCP 状态：** 适配器 — `packages/mcp`（+ `packages/coding-agent/docs/mcp.md`）
- **部署：** 本地（安装器或 npm；无守护进程）
- **LLM 支持：** 多供应商（vendor 中立 ai 层）
- **内存：** 会话条目日志；树状分支导航
- **数据库：** 无（会话文件）
- **安全性：** harness 内无权限；文档化容器化模式（Gondolin micro-VM、Docker、OpenShell）
- **测试：** faux-provider 测试套件（CI 无真实 API 调用）

### 架构图

```mermaid
graph TD
    A[入口：pi CLI / TUI] --> B[代理循环]
    B --> C[推理引擎（多供应商 ai 层）]
    B --> D[工具执行]
    B --> E[会话条目日志（树状分支）]
    A --> F[扩展：skills / templates / themes / Pi packages]
    A --> G[MCP：packages/mcp]
    A --> H[RPC / print / JSON 自动化]
    A --> I[遥测契约]
```

### 准入注记（2026-12-19）

作为 Tier-1 平台 #31 准入（治理 §7：形态核查通过——TUI + 编程代理 CLI 越过 harness-only 门槛）。子模块钉在 v1.10.0（`coding-agents/cli-agents/pi`）；基准 driver 待其存在后追加（§9）。harness 谱系章节保留于 `agent_harnesses.md`。

---

## OpenCode

**分类：** Rust + TypeScript | ~238.9K stars | 个人力量倍增器
**仓库：** [github.com/anomalyco/opencode](https://github.com/anomalyco/opencode)（sst/opencode 重定向至此——组织更名，2027-01-02 注记；与 Q4 扫描中 OpenHands 被漏掉是同一重命名模式）
**版本：** v2.7.0（`0bca64a0`，2027 年 1 月准入修订点，tag 精确）
**状态：** 活跃（2025-04-30 创建；每日推送；v2.7.0 于 2026-12-29 发布；Tier-1 平台 #32，2027-01-02 非周期准入，子模块钉在 `dev` 分支 v2.7.0）

### 概述

OpenCode 是「开源 AI 编程代理」——供应商无关的编程代理，采用客户端-服务器架构：TUI 与 CLI 前端运行在本地服务器运行时之上，可经 `@opencode/cli`（npm、brew、pacman、mise、nix 或 opencode.ai 安装脚本）安装。开箱即带两个内置代理（全权限的 **build**；只读的 **plan**，拒绝文件编辑且执行 bash 前请求许可）和一个用于复杂搜索与多步任务的 **general** 子代理（`@general`），桌面应用处于 beta。仓库是一个 TypeScript 应用，同时并行运行着第二条 Rust CLI 发布线（`cli-rs-v0.1.0-preview.12`，2027-01-01）——CLI 的 Rust 重写明显进行中（跟踪代码 Rust ~65 MB 对 TypeScript ~44 MB）。文档见 opencode.ai。

### 关键原则

- 客户端-服务器架构 — TUI/CLI/桌面等多个界面共用同一个本地代理服务器
- 供应商无关 — 可接任意 LLM 提供商，不与单一厂商模型耦合
- 配置驱动的扩展性 — MCP server 定义在 `opencode.json(c)`（`mcp.servers`）或经 `opencode mcp add` 添加；工具、提示词与资源暴露给代理（默认经 Code Mode）
- 内置代理模式 — 全权限 build 对只读 plan，`Tab` 键切换；plan 模式下破坏性操作先请求许可
- 开源内核 — MIT 许可；自托管本地运行时，无厂商锁定

### 核心架构

- **语言：** TypeScript（服务器/TUI/CLI），Rust CLI 增长中（`cli-rs` 预览版；跟踪代码 Rust ~65 MB 对 TypeScript ~44 MB）
- **入口点：** `opencode` CLI/TUI（`opencode mcp add|list|auth` 子命令；桌面应用 beta）
- **架构模式：** 编程代理（客户端-服务器，供应商无关）
- **关键模块：** 代理服务器运行时、TUI 客户端、CLI、提供商层、配置系统（`opencode.json(c)`，schema 见 opencode.ai/config.json）、MCP 客户端集成、桌面应用（`packages/desktop`，beta）
- **MCP 状态：** 适配器 — 面向配置定义 server 的 MCP 客户端（`mcp.servers` / `opencode mcp add`）；本地 stdio + 远程 Streamable HTTP 传输、OAuth（PKCE、CIMD、DCR）且凭据存于项目配置之外、协议版本探测（2026-07-28 修订版，旧版回退）、跨目录共享连接；无文档化的 MCP server 模式（证据：opencode.ai/docs/mcp-servers，项目官方文档）
- **部署：** 本地（安装脚本 `curl … | bash`、npm `@opencode/cli`、brew/pacman/mise/nix；桌面应用 beta）
- **LLM 支持：** 供应商无关（多提供商）
- **内存：** 基于会话
- **数据库：** 未指定
- **安全性：** 代理权限模式（plan 拒绝编辑且执行 bash 前请求许可；build 为全权限）；MCP OAuth 凭据存储在项目配置之外
- **测试：** 未指定

### 架构图

```mermaid
graph TD
    A[入口：opencode CLI] --> B[本地服务器运行时]
    B --> C[TUI 客户端]
    B --> D[桌面应用 Beta]
    B --> E[代理模式：build / plan / general]
    E --> F[提供商层：任意 LLM]
    E --> G[工具执行]
    E --> H[MCP 客户端：mcp.servers]
    H --> I[本地 stdio Server]
    H --> J[远程 HTTP Server + OAuth]
    A --> K[会话存储]
```

### 准入注记（2027-01-02）

作为 Tier-1 平台 #32 准入（用户裁决的非周期准入——CLI 编程代理类目形态核查：TUI + 编程代理 CLI）。子模块钉在 v2.7.0（`0bca64a0`，分支 `dev`），路径 `coding-agents/cli-agents/opencode`。所有者日常与 pi、dsh 并用。

---

## 第四部分：个人 AI Harness（1 个平台）

---

## openhuman

**分类：** Rust | GPL-3.0 | 个人力量倍增器
**状态：** 活跃（早期 beta；2026 年 12 月修订点为 v0.63.31）

### 概述

openhuman（tinyhumansai）是一个本地优先的个人 AI harness——"一个记住一切的大脑、出色的编排器、深度研究者"。它是以 Rust Cargo 工作区为底、Tauri 桌面应用为壳的产品，围绕持久记忆系统（Memory Tree + Obsidian 集成与 20 分钟自动抓取）、tinyflows 工作流自动化和 tinyagents 图执行引擎构建。本条目早期版本称其为学术性的"人类数字孪生"平台；2026 年 12 月审计发现该定性与此仓库不符，本节已按源码树重写。

### 关键原则

- 本地优先的个人 AI，设计上人在环路
- 记忆优先的"大脑" — Memory Tree + Obsidian 自动抓取
- MCP 优先的集成：5,000+ MCP 服务器、100+ OAuth 连接器、90,000+ 技能
- tinyflows（工作流自动化）+ tinyagents（图执行）引擎
- Rust 工作区 + Tauri 桌面壳（Linux GTK/WebKit 构建）

### 核心架构

- **语言：** Rust（Cargo 工作区，7 个 crate）+ Tauri 桌面壳
- **入口点：** `openhuman-app`（桌面壳）、`openhuman-cli`、`openhuman-tui`
- **架构模式：** 桌面原生个人代理 harness（记忆 + 编排 + 深度研究）
- **关键模块：** `crates/openhuman-core`（记忆大脑；tinyflows-sqlite 存储 + 引擎检查点）、`crates/openhuman-app`（Tauri 桌面壳）、`crates/openhuman-cli`、`crates/openhuman-tui`、`crates/openhuman-embed`（嵌入）、`crates/openhuman-rpc`、`crates/openhuman-tinyhumans`；vendor 的 `tinyagents-harness`（sqlite + multimodal 特性）
- **MCP 状态：** 原生 — MCP 服务器是主要扩展机制（5,000+）
- **部署：** 桌面（Tauri）+ 可选 Docker（Dockerfile / docker-compose.yml）
- **LLM 支持：** 经 harness 的多提供商
- **内存：** Memory Tree（Obsidian 集成）+ SQLite 持久化
- **数据库：** SQLite（rusqlite bundled；tinyflows-sqlite 后端）
- **安全性：** 本地优先执行；OAuth 范围的连接器
- **测试：** 未指定

### 架构图

```mermaid
graph TD
    A[Tauri 桌面：openhuman-app] --> B[核心：openhuman-core]
    A --> C[CLI：openhuman-cli]
    A --> D[TUI：openhuman-tui]
    B --> E[Memory Tree + Obsidian]
    B --> F[tinyflows 工作流]
    B --> G[tinyagents 图引擎]
    B --> H[SQLite：tinyflows-sqlite]
    B --> I[嵌入：openhuman-embed]
    G --> J[MCP 服务器：5,000+]
    G --> K[OAuth 连接器：100+]
    C --> B
    D --> B
```

---

## 第五部分：跨平台比较矩阵

### 语言与领域矩阵

| 平台 | 语言 | 领域 | Stars |
|------|------|------|-------|
| OpenClaw | TypeScript | 个人力量倍增器 | ~340K |
| GoClaw | Go 1.26 | 企业自动化 | ~1.3K |
| IronClaw | Rust | 个人/企业（混合） | 增长中 |
| NanoClaw | TypeScript（Node.js） | 个人力量倍增器 | N/A |
| Nanobot | Python 3.11+ | 个人力量倍增器 | ~37K |
| ZeroClaw | Rust | 个人力量倍增器 | ~29K |
| HiClaw (AgentTeams) | Python + Go + Shell | 企业自动化 | N/A |
| Hermes-Agent | Python | 个人力量倍增器 | N/A |
| Claw-AI-Lab | Python 3.11+ + Node.js 18+ | 学术 | N/A |
| SmolAgents | Python | 个人力量倍增器 | ~26.7K |
| LangGraph | Python/TypeScript | 企业自动化 | N/A |
| CrewAI | Python | 企业自动化 | N/A |
| Swarms | Python | 企业自动化 | ~5K |
| OpenAgents | TypeScript | 企业自动化 | N/A |
| AgentScope | Python 3.11+ | 个人/企业（混合） | ~25.8K |
| aider | Python | 个人力量倍增器 | ~68K |
| copilot-cli | Binary (install.sh) | 个人力量倍增器 | N/A |
| openhuman | Rust | 个人力量倍增器 | N/A |
| kimi-code | TypeScript | 个人力量倍增器 | ~1.4K |
| codex | Rust | 个人力量倍增器 | ~86.9K |
| pi | TypeScript | 个人力量倍增器 | ~127.7K |
| opencode | Rust + TypeScript | 个人力量倍增器 | ~238.9K |
| eliza | TypeScript | 个人/企业（混合） | ~18.7K |
| agent-zero | Python | 个人力量倍增器 | ~18.3K |
| praisonai | Python | 企业自动化 | ~8.4K |
| rocketride-server | Python/C++ | 企业级自动化 | ~5.0K |
| browser-use | Python | 计算机操作（浏览器） | ~109.7K |
| OpenWorker | Python / Rust / TS | 桌面原生 Agent | ~12K |
| Dify | Python + TypeScript | 可视化工作流平台 | ~150K |
| Qwen-Agent | Python | 模型耦合框架 | ~16.9K |

### MCP 采用矩阵

| MCP 状态 | 平台 |
|----------|------|
| **原生** | Hermes-Agent, AgentScope, OpenWorker, openhuman |
| **适配器** | OpenClaw, GoClaw, IronClaw, ZeroClaw, HiClaw (AgentTeams), kimi-code, eliza, rocketride-server, copilot-cli, codex, pi, opencode, praisonai |
| **抵制** | NanoClaw |
| **MCP server** | browser-use |
| **无（可选桥接）** | Nanobot |
| **N/A** | Claw-AI-Lab, SmolAgents, LangGraph, CrewAI, Swarms, OpenAgents, aider, agent-zero, Dify, Qwen-Agent |

### 架构模式矩阵

| 模式 | 平台 |
|------|------|
| **单代理** | OpenClaw、IronClaw、NanoClaw、Nanobot、ZeroClaw、Hermes-Agent |
| **网关/团队** | GoClaw |
| **管理-工作者** | HiClaw (AgentTeams) |
| **基于角色多代理** | CrewAI |
| **异步编排** | Swarms |
| **分布式网络** | OpenAgents |
| **图编排** | LangGraph |
| **事件驱动多代理** | AgentScope |
| **代码生成** | SmolAgents |
| **研究管道** | Claw-AI-Lab |
| **结对编程（REPL）** | aider |
| **终端代理（MCP + ACP 服务器模式）** | copilot-cli |
| **基于插件的框架** | kimi-code |
| **终端代理（沙箱）** | codex |
| **编程代理 CLI（自扩展，TUI）** | pi |
| **编程代理（客户端-服务器，供应商无关）** | opencode |
| **基于插件的代理 OS（monorepo）** | eliza |
| **桌面原生（人在环路）** | OpenWorker |
| **桌面 AI harness（MCP 优先）** | openhuman |
| **可视化工作流管道** | Dify |
| **模型耦合框架** | Qwen-Agent |
| **单代理自主** | agent-zero |
| **多代理劳动力** | praisonai |
| **节点图管道引擎** | rocketride-server |
| **计算机操作（浏览器）** | browser-use |

### 新兴范式采用矩阵（Q4-8，2026 年 12 月）

| 范式 | 成熟度 | 有证据的平台 |
|------|--------|--------------|
| **仅追加 DAG 会话日志** | L3 — 整合中 | Pi（会话树 v3）、Codex（rollout JSONL + ThreadStore，fork/revert）、OpenClaw（turn 持久性）、kimi-code（agent-core-v2 事件总线）；Reasonix schema-2（已冻结、已归档） |
| **分层记忆管道** | L3 — 整合中 | Codex（Memory v2）、NanoBot（Dream）、IronClaw（AfterTurn）、OpenClaw（记忆搜索）、ZeroClaw（注入溯源） |
| **子代理可观测性** | L3 — 整合中 | Hermes-Agent（dock + 生命周期契约）、IronClaw（receipt spawns）、kimi-code（scope 引擎）、OpenClaw（子代理 turn 持久性）、NanoBot（SubagentStatus）、ZeroClaw（delegate 可见性）、HiClaw（模型路由） |
| **实时语音代理** | L2 — 新兴 | AgentScope（realtime 包，4 个 provider）、OpenClaw（voice-call + Talk）、ZeroClaw（语音消息/TTS）、NanoBot（语音输入） |
| **本地模型集成成标配** | L2 — 新兴 | PraisonAI（自动发现 + 能力探测 + quirks）、ZeroClaw（原生 Ollama）、NanoBot（模型预设）；Ollama provider 已普及 |

*成熟度：L1 实验性 · L2 新兴 · L3 整合中 · L4 标准。来源：Q4-8 深度研究，`docs/reports/emerging-paradigms-*.md`（2026-12-26）。*

### 部署与数据库矩阵

| 平台 | 部署 | 数据库 | 容器化 |
|------|------|--------|--------|
| OpenClaw | 跨平台（Mac、Win、Linux、移动） | 未指定 | 未指定 |
| GoClaw | 二进制 + Docker | PostgreSQL 15+ | Docker 沙箱 |
| IronClaw | 跨平台 | PostgreSQL 或 libsql | WASM 沙箱 |
| NanoClaw | macOS + 容器 | SQLite | Linux VM/容器 |
| Nanobot | 跨平台（Python + Docker） | SQLite | Docker |
| ZeroClaw | 原生（Linux 等） | SQLite | 无 |
| HiClaw (AgentTeams) | Docker + Kubernetes | Tuwunel（Matrix）+ MinIO | Docker/K8s |
| Hermes-Agent | Linux、macOS、云端 | SQLite | 无 |
| Claw-AI-Lab | 跨平台 | 基于项目 | 沙箱执行器 |
| SmolAgents | 混合 | 未指定 | E2B 沙箱 |
| LangGraph | 云端 | 未指定 | 未指定 |
| CrewAI | 混合 | 未指定 | 未指定 |
| Swarms | 云端 | 未指定 | 未指定 |
| OpenAgents | 云端（分布式） | 未指定 | 未指定 |
| AgentScope | 混合（本地 + FastAPI） | Redis（可选）/ 内存 | Docker / E2B |
| aider | 本地 CLI | SQLite | 无 |
| copilot-cli | 本地 CLI | GitHub API | 无 |
| openhuman | 桌面（Tauri）+ 可选 Docker | SQLite（rusqlite） | Docker（可选） |
| kimi-code | 跨平台 | 未指定 | 未指定 |
| codex | 本地 CLI（二进制） | 无 | 沙箱执行 |
| pi | 本地（安装器 / npm；Node 22.19+） | 无（会话文件） | 无（隔离外置） |
| opencode | 本地（安装脚本 / npm；桌面应用 beta） | 未指定 | 未指定 |
| eliza | 多平台（跨平台） | 未指定 | 未指定 |
| agent-zero | 本地 + Docker | 未指定 | Docker（工具隔离） |
| praisonai | 混合（本地 + 云端） | RAG 向量存储 | 未指定 |
| rocketride-server | Docker + 服务器 | 8+ 向量数据库 | Docker |
| OpenWorker | 桌面应用 + 无头 CLI | 未指定 | 未指定 |
| Dify | Docker Compose（自托管）或云 | PostgreSQL、Redis、Weaviate | Docker |
| Qwen-Agent | 混合（本地 + 云） | 未指定 | 未指定 |
| browser-use | 本地 / 云沙箱 | 无（云端持久化） | Chromium 沙箱 |

### 完整 30 平台比较表

| 平台 | 语言 | Stars | MCP | 架构 | 部署 | 领域 |
|------|------|-------|-----|------|------|------|
| OpenClaw | TypeScript | ~340K | 适配器 | 单代理 + 插件 | 跨平台 | 个人 |
| GoClaw | Go | ~1.3K | 适配器 | 网关 + 团队 | 二进制 + Docker | 企业 |
| IronClaw | Rust | 增长中 | 适配器 | 单代理 + WASM | 跨平台 | 混合 |
| NanoClaw | TypeScript | N/A | 抵制 | 单代理 + 容器 | macOS + 容器 | 个人 |
| Nanobot | Python | ~37K | 无 | 单代理 + 子代理 | 跨平台 | 个人 |
| ZeroClaw | Rust | ~29K | 适配器 | 单代理 + trait | 原生 | 个人 |
| HiClaw (AgentTeams) | Py+Go+Shell | N/A | 适配器 | 管理-工作者 | Docker/K8s | 企业 |
| Hermes-Agent | Python | N/A | 原生 | 单代理 + 上下文 | Linux/macOS/云 | 个人 |
| Claw-AI-Lab | Py+Node.js | N/A | N/A | 研究管道 | 跨平台 | 学术 |
| SmolAgents | Python | ~26.7K | N/A | 代码生成 | 混合 | 个人 |
| LangGraph | Py/TS | N/A | N/A | 图编排 | 云端 | 企业 |
| CrewAI | Python | N/A | N/A | 基于角色 | 混合 | 企业 |
| Swarms | Python | ~5K | N/A | 异步编排 | 云端 | 企业 |
| OpenAgents | TypeScript | N/A | N/A | 分布式 | 云端 | 企业 |
| AgentScope | Python | ~25.8K | 原生 | 事件驱动多代理 | 混合 | 个人/企业 |
| aider | Python | ~68K | N/A | 结对编程 (REPL) | 本地 CLI | 个人 |
| copilot-cli | Binary | N/A | 适配器 | 终端代理（MCP + ACP） | 本地 CLI | 个人 |
| openhuman | Rust | N/A | 原生 | 桌面 AI harness（MCP 优先） | 桌面（Tauri）+ Docker | 个人 |
| kimi-code | TypeScript | ~1.4K | 适配器 | 基于插件的框架 | 跨平台 | 个人 |
| codex | Rust | ~86.9K | 适配器 | 终端代理（沙箱） | 本地二进制 | 个人 |
| pi | TypeScript | ~127.7K | 适配器 | 编程代理 CLI（自扩展，TUI） | 本地（安装器/npm） | 个人 |
| opencode | Rust + TypeScript | ~238.9K | 适配器 | 编程代理（客户端-服务器，供应商无关） | 本地（安装脚本/npm） | 个人 |
| eliza | TypeScript | ~18.7K | 适配器 | 插件代理 OS | 多平台 | 个人/企业 |
| agent-zero | Python | ~18.3K | N/A | 单代理自主 | 本地 + Docker | 个人 |
| praisonai | Python | ~8.4K | 适配器 | 多代理劳动力 | 混合 | 企业 |
| rocketride-server | Python/C++ | ~5.0K | 适配器 | 节点图管道引擎 | Docker + 服务器 | 企业 |
| OpenWorker | Python / Rust / TS | ~12K | 原生 | 桌面原生（人在环路） | 桌面应用 + 无头 CLI | 个人 |
| Dify | Python + TypeScript | ~150K | N/A | 可视化工作流管道 | Docker Compose / 云 | 企业 |
| Qwen-Agent | Python | ~16.9K | N/A | 模型耦合框架 | 混合 | 个人 |
| browser-use | Python | ~109.7K | MCP server | 计算机操作（浏览器）循环 | 本地 / 云 | 个人/企业 |

---

## 历史附录——已归档与已降级的平台
平台按 `docs/governance.md` §5 离开目录后记录于此；研究报告保持原样。

| 平台 | 最终版本 / 最后提交 | 离开目录 | 规则 | 备注 |
|---|---|---|---|---|
| kimi-cli | 1.52.0（最终版；上游 2026-09-21 归档，由 kimi-code 接替） | 2026-12-03 | §5.0 上游归档 | 支持 ACP 的 Python CLI 编程代理（跟踪时约 8.8K 星）。driver `longrun/drivers/kimi_cli.py` 随之移除；接替者 kimi-code 继续跟踪。 |
| AutoGen | 0.7.5（最终版；上游 2026 年 10 月归档——「AutoGen is archived and no longer maintained」） | 2026-12-03 | §5.0 上游归档 | 微软研究院的多代理对话框架（跟踪时 58.5K 星），2026 年 4 月起处于维护模式。无 submodule；config.json 与运行时基准条目已移除。被 10 份研究报告引用，报告保持原样。 |
| MaxClaw | 最后实质性提交 2026-06-13（最新 tag 为 2026-03-18 的 v0.1.2） | 2026-12-03 | §5 停滞平台归档 | 本地优先 Go 代理（约 189–228 星）。停滞 5.6 个月，无基准 driver，无报告结论依赖它——4 个月规则下的首次停滞平台移除。已从每周 tracker 中移除（8 → 7 个项目）。 |
| MetaGPT——**降级为 Tier 2** | 最后实质性提交 2026-01-21（最后发布 v0.8.2；约 69K 星） | 2026-12-03 | §5 降级路径 | SOP 角色扮演多代理框架：停滞 10.4 个月，但被 7 份报告引用。submodule、config.json 与运行时基准条目已移除；其章节保留在 [external_frameworks.zh-CN.md](external_frameworks.zh-CN.md) 作为 Tier-2 记录。 |
| Reasonix | v2.61.0（最终版；上游 2026-11-12 归档——「不再维护……不再有发布、修复或 issue 处理」） | 2026-12-03 | §5.0 上游归档 | DeepSeek 原生终端编程代理（跟踪时约 11.3K 星）。在 2026 年 11 月双层网格中排名第二（17/20），coder-30b 上 6/10，构建自 2026-09-22 的钉选 `4d4700a`——冻结的 driver 保留的正是这一构建，使那些网格保持可复现；v2.61.0 本身从未跑过。driver `longrun/drivers/reasonix.py` 为 FROZEN，并在每份报告中标注。 |
| ClawTeam ——**降级为 Tier 2** | 最后一次实质性提交 2026-07-03（v0.3.0+openclaw2；2026 年 11–12 月活动仅为 README/Bilibili 推广） | 2027-01-02 | §5 降级路径 | OpenClaw 的多代理群体协调 fork（追踪时 ~1.5K stars——8 月的 19.7K 是原始上游而非本 fork）。按 4 个月规则已停滞，但被 10 份报告引用；`harness-engineering-comparison` 将其列为协调工程参照，因此沿用 MetaGPT 降级路径。子模块、config.json、运行时基准、docker-compose、CI 矩阵与周报追踪条目均已移除；周报追踪 7 → 6 个项目。 |
| OpenFang | v0.6.9（最终版，2026-05-12；上游仓库已归档——2027-01-02 核实，最后推送 2026-12-22，无声明原因） | 2027-01-02 | §5.0 上游归档 | Rust 单一二进制个人 Agent OS（追踪时 ~18.3K stars）。文档型追踪：无子模块，但其 config.json 与运行时基准条目一并移除（沿用 AutoGen 先例）。5 份研究报告引用它，按原样保留。 |

---

## 参见

- **月度生态系统报告：** [_posts/](../_posts/) — 跨平台趋势和平台更新
- **最新更新：** [docs/LATEST_UPDATES.md](../docs/LATEST_UPDATES.md) — 每平台变更追踪
- **多代理协调研究：** [multi_agent_coordination_research.zh-CN.md](multi_agent_coordination_research.zh-CN.md) — 协调模式深度分析
- **研究路线图：** [docs/ROADMAP.zh-CN.md](../docs/ROADMAP.zh-CN.md) — 2026 年下半年优先事项
- **原始架构文档（已被取代）：** [architecture_comparison.zh-CN.md](architecture_comparison.zh-CN.md)、[external_frameworks.zh-CN.md](external_frameworks.zh-CN.md)

---

*最后更新：2027 年 1 月*
*跟踪平台：30 个（9 个 claw 生态 + 15 个外部框架 + 5 个 CLI 编程代理 + 1 个个人 AI harness）*
*所属：AllClaws 个人 AI 代理生态系统研究*
