# AllClaws 项目状态 — 2027-01-02（Q1 治理评审 + opencode #32 非周期准入执行；Q4 评审与 pi 准入章节见下文历史记录）

## 总览
- 仓库: dz3ai/allclaws (GitHub)
- 平台数: **30** (9 Claw + 15 External + 5 CLI + 1 Personal AI Harness)——Q1 2027 评审（OpenFang 归档、ClawTeam 降级）后，同日 opencode 非周期准入为平台 #32（钉 v2.7.0）；另有 Tier 2 的 MetaGPT、ChatDev、Mem0、LangBot、ClawTeam 和 8 个 harness 生态
- 周报追踪: pi 与 opencode 加入 `AGENT_PROJECTS`（6 → 8 个 git 项目）；dsh（Tier 2，无 submodule）走新增的 API 追踪段（`API_PROJECTS`）
- 12 月其余动作: 候选扫描（12-15/16，Omnigent 准入 harness 生态；Heracles/Frona/OpenHands 入观察名单）+ 12-13 本地基线网格 33/70（详见 docs/reports/candidate-scan-2026-12.md 与 governance 变更日志）
- 最近提交: `a658817` — governance Q1 2027: reconcile counts to 29 Tier-1 platforms (EN+ZH)
- 分支: main
- 本周动作: **三轮重试后 23/29 子模块完成同步** (15 个指针前进, 共吸收 ~4,400 个上游提交); 6 个受阻仓库的周报已全部补齐 (3 个远端历史 + 3 个 GitHub API 元数据), 但指针未前进

## 季度治理评审（Q1 2027）— 2027-01-02

**触发**：按 `docs/governance.md` §6，2027-01-04（一月第一个星期一）；实际 01-02 提前两天执行（记录在案，非延误）。

**方法**：42 个上游仓库经 GitHub API 扫描（26 个 submodule 仓库 + 6 个文档型 Tier-1-D + Tier-2 + 8 个观察名单）；停滞 = 被追踪分支上最后一次实质性提交（纯文档提交不计——ClawTeam 的 11 月 README 系列即为案例）；本地检出日期一律不读。

### 裁决

| 平台 | 裁决 | 状态 |
|---|---|---|
| OpenFang | 归档（§5.0——上游已归档，2027-01-02 核实；最终 v0.6.9；无声明原因） | **已执行** `a75a120`（文档型：章节改归档注记、5 处矩阵行移除、附录行新增；config.json 与运行时基准条目移除——沿用 AutoGen 先例） |
| ClawTeam | 降级 Tier 2（2026-07-03 起无代码；criterion 2 阻断归档——`harness-engineering-comparison` 将其列为协调工程参照，10 份报告引用） | **已执行** `a52b3ab`（submodule、config、基准、docker-compose、CI 矩阵、周报追踪 7 → 6、分支映射、validator 条目全部移除） |
| Claw-AI-Lab | 保留——并更正 Q4 记录：并不停滞（活跃线为 `main`，2026-12-09 实质性合并 PR #25；`master` 仅 11 月文档提交） | 分支映射已修正 preview-v1.1.0 → `main`（Q4 遗留的修正） |
| IronClaw | 不处理——准停滞注记（`main` 冻结于 2026-09-10；最后发布 ironclaw-v1.4.1 2026-09-29；上游 `release/*` 分支已删除，跟踪线改为 tag 发布） | 约 2027-01-10 越过 4 个月线；Q2 检验标准 |
| aider / Qwen-Agent | 保留（不变——唯一纯文本 harness / 混合文本回退示例） | 已裁决 |
| dsh | 准入 Tier 2（1.0 门槛被生态规模压倒：304,068★、MIT、迁移至 deepseek-ai/deepseek-harness（旧地址 404）、第三方桌面发行版出现；仍为 alpha v0.4.1-alpha.2） | **已执行** `a0593df`（`agent_harnesses.md` §dsh EN+ZH） |
| ChatDev | 准入 Tier 2（Q4 的 write-or-drop 期限，以写出章节履约；停滞如实记录） | **已执行** `a0593df` |
| Mem0 / Letta | Mem0 当选唯一记忆层代表并准入 Tier 2（71,296★、每日推送、v2.2.1，对比 Letta 25,888★、75+ 天无动静、5 月以来无发布）；Letta 移出观察名单 | **已执行** `a0593df`（`external_frameworks.md` §12 EN+ZH） |
| LangBot | 准入 Tier 2（类别复核通过——WeChat 仍是唯一无人原生覆盖的渠道；网关形态使其不入 Tier 1） | **已执行** `a0593df`（`external_frameworks.md` §13 EN+ZH） |
| OpenHands | 移出观察名单（执行时形态核查未通过：仓库转向 "Agent Canvas"——Electron/TS 控制中心经 ACP 运行 Claude Code/Codex/Pi/OpenCode，属 §8 fleet-manager 赛道；Python event-stream 运行时已不在仓库中，agent 本体移至 software-agent-sdk（1.6K★ 的 SDK，同样不合形态）） | 12-16 扫描的依据在准入前已过期；仅当 SDK 产品化为独立平台时再议 |

### 计数

- Tier 1: 31 → **29/35**（9 Claw + 15 External + 4 CLI + 1 Personal AI Harness；4 个空位——空位是预算不是义务）
- harness 生态: 7 → **8**（dsh、ChatDev 进入；pi 以 CLI 身份计数，`agent_harnesses.md` 内保留谱系章节）
- 周报追踪: 7 → **6 个项目**

### 执行提交

`a75a120`（OpenFang）→ `a52b3ab`（ClawTeam）→ `a0593df`（Tier-2 章节）→ `a658817`（计数对账）→ 本次提交（governance + 分支映射 + 状态）

## 季度治理评审（Q4 2026）— 2026-12-03

**触发与延误**：按 `docs/governance.md` §6，Q4 评审应在 10 月 5 日（十月第一个星期一）举行，实际 12 月 3 日补跑。延误已记入 governance 变更日志，并新增「错过即在下一个月度周期补跑」规则。

**方法**：全部 29 个 submodule 经 GitHub API 上游核实（`pushed_at` / `archived`），映射活动分支上的实质性提交，以及对每个停滞候选的研究报告引用核查——不再读本地检出（29 个 submodule 中 20 个没有远端引用，`git log -1` 只会报告旧钉选）。

### 裁决

| 平台 | 裁决 | 状态 |
|---|---|---|
| kimi-cli | 归档（上游 2026-09-21 归档，最终版 1.52.0） | **已执行** `fa42ea1`（20 个跟踪文件 + driver） |
| AutoGen | 归档（上游 10 月归档，最终版 0.7.5——本次评审才发现） | **已执行** `9e0a759`（无 submodule；文档、矩阵、config.json 与运行时基准条目） |
| Reasonix | 退出目录；driver 以 9 月 22 日钉选 `4d4700a` 冻结（上游 2026-11-12 归档；11 月双层网格第二名，用的正是这一构建；最终版 v2.61.0 从未跑过；driver 从 submodule 构建，故 submodule 保留） | **已执行** `2937936`（submodule 钉在 `4d4700a`，driver 标记 FROZEN） |
| MaxClaw | 归档（停滞 5.6 个月，无 driver，仅综述引用） | **已执行** `8b63b64`（tracker 8 → 7 个项目） |
| MetaGPT | 降级为 Tier 2（停滞 10.4 个月，被引用但不再前进） | **已执行** `27b3250`（章节保留在 external_frameworks.md） |
| aider | 保留——唯一纯文本 harness、活跃 driver、开放研究问题 | 已裁决 |
| Qwen-Agent、Claw-AI-Lab | 保留 | 已裁决 |
| ClawTeam | 保留至 Q1（自 7 月起仅 README 提交） | 已裁决 |
| IronClaw | 不处理（跟踪线为 `release/*`） | 已裁决 |
| Pi | 晋升 Tier 1（125.4K★，v1.8.0；执行时做完整平台形态核查） | 已批准，待执行（下个月度周期做形态核查与准入 checklist） |
| dsh / LangBot / ChatDev / Letta–Mem0 | dsh 保留（第 2 周期，仍为 alpha）；LangBot 保留至 Q1 并复核类别缺口；ChatDev Q1 前写出章节或除名；Mem0（70.0K★）与 Letta 的代表选择重新打开 | 已裁决 |
| UI-TARS | 除名（上游已归档） | 已裁决 |

### 规则修订（已写入 governance.md EN + ZH）
- 新增 §5.0：上游归档规则与 FROZEN driver 状态
- 停滞定义 6 → **4 个月**，且只计实质性提交
- 归档条件②改为「有报告的结论依赖于它」（原「2+ 份报告引用」已对所有候选不可满足）
- §6 第 1 步改用 GitHub API，新增引用核查步骤与补跑规则
- 新增 §9：逐项列出准入（15 文件 + gitlink）与移除（20 文件）checklist
- Tier 1 拆分为 1-S（28 个，submodule 支撑）/ 1-D（7 个，文档支撑）；平台数更正为 35

### 名额
执行后 **30/35**（10 Claw + 16 External + 3 CLI + 1 Personal AI Harness）；Pi 准入后 31/35。腾出的名额是预算，不是义务。

### 下一步
1. ~~执行移除~~ **已完成（2026-12-03）**：kimi-cli、AutoGen、Reasonix（driver 冻结）、MaxClaw、MetaGPT 降级各一个提交；`platform_comparison.md`（EN+ZH）新增历史附录
2. Pi 准入 checklist 与形态核查
3. Q1 评审（2027-01-04）：LangBot 类别复核、ClawTeam 代码检查、ChatDev 写或删、Letta vs Mem0、dsh 的 1.0 触发器

## 本周活动 (2026-10-12 → 10-18, 周日) — 子模块同步 + 周报
**子模块指针更新 (15/29, 共 ~4,400 个上游提交):**

| 子模块 | 旧 → 新 | Δ 提交 | 本周关键动态 |
|--------|---------|--------|--------------|
| agentscope (+mirror) | v2.0.8-66 → v2.0.10 | 128 | v2.0.10 发布 (10-12); mcp 2.x SDK 支持 (解除 mcp<2.0.0 锁定); ASR 转写接口 |
| agent-zero | v2.12 → v2.14 | 156 | v2.13/v2.14 发布 (10-13); Venice 缓存路由; ARM64 Xpra 签名包 |
| browser-use | 0.13.1-591 → 0.13.13 | 91 | 0.13.12/13 同日发布 (10-15); 浏览器重连清理; OpenAI 观测恢复 |
| copilot-cli | v1.0.88 → v1.0.100-0 | 11 | 突破 1.0.100 (10-14, 4 个 tag); 公开仓库仍仅见 changelog |
| openworker | v0.2.1-118 → v0.3.4 | 284 | 10-17 社区 PR 合并潮: Qwen3.8 Max GA id, DeepSeek V4 Pro 1,040,000 ctx |
| goclaw | beta.213 → beta.229 | 42 | 17 个 beta tag; beta.229 (10-17) 修复 StopFlusher 幂等 |
| hiclaw | v1.2.4-4 → v1.2.5 | 51 | v1.2.5 + Dashboard v1.3.1 (10-17); QwenPaw 两阶段原地升级+回滚; Node 22→24 |
| nanoclaw | v2.3.0-205 → v2026.10.0 | 138 | CalVer 首个稳定版 v2026.10.0; 审批卡线程修复; 清理 11 个 dev 依赖告警 |
| codex | (voice-*) → +1152 | 1152 | 本周 223 提交; feature-flag 纪律 (zstd WebSocket 压缩/唤醒空闲会话均门控); 模型目录缓存跨凭证轮换保留 |
| praisonai | v4.7.10 → v4.7.15 | 1053 | 近日更; #5872 外来源工作的独立安全层; frecency 排序补全 |
| dify | 1.17.1 → 1.17.1+709 | 709 | 严格类型测试改造延续 anti-mock 路线; 归档删除失败重试而非谎报成功; MCP union 类型 list 参数修复 |
| nanobot | v0.3.5 → v0.3.5+412 | 412 | 本周 103 提交; WebUI 冲刺 (侧栏 topic 内联重命名); 假绿测试→行为覆盖 (#6282) |
| kimi-code | @2.0.2 → @2.1.1 | 72 | /reload 通知外部变更; remote-control 分块流式 100 MiB; dangerous-command guard 策略化开关 |
| rocketride-server | client-ts-v1.0.2 → client-mcp-v1.5.0-pre | 98 | server 3.5.0 / clients 1.5.0 (10-16); rocketride_vector 暴露为 agent 工具 (写默认关闭) |

**已 fetch 但无新提交 (8):** ironclaw, maxclaw, kimi-cli, aider, clawteam, claw-ai-lab, metagpt, qwen-agent — 保持原指针。

**同步受阻 (6/29, 三轮重试未果):** openclaw, eliza, hermes-agent, zeroclaw, reasonix, openhuman — 增量过大 (codex 单仓 1152 提交在 15 分钟内可完成, 但此 6 仓库 pack 更大), 指针保持在 9 月快照。**后续:** 6 个仓库的 10-12→10-18 周报已全部补齐; 其中 zeroclaw/reasonix/openhuman 走远端历史, openclaw/eliza/hermes-agent 走 GitHub commits/releases/tags API。指针同步仍需高带宽窗口。

**本周新发布 (10-11 → 10-18, 已同步仓库):** agentscope v2.0.10, agent-zero v2.14, browser-use 0.13.12/0.13.13, copilot-cli 1.0.99/1.0.100, hiclaw v1.2.5, goclaw beta.229, praisonai v4.7.13-15, rocketride server 3.5.0/clients 1.5.0 — 共 12+ 个 tag/发布。

**关键观察:**
- **hiclaw v1.2.5 是本周含金量最高的发布** — QwenPaw 原地运行时升级 (两阶段编排器 + 回滚), controller 经 container exec 管理任意厂商 coding CLI (runtime-agnostic)
- **agentscope 解锁 mcp 2.x** — 去掉 `mcp<2.0.0` 版本钉是 MCP 生态大版本迁移的先行信号
- **codex 的 feature-flag 纪律** — zstd WebSocket 压缩、agent 消息唤醒空闲会话全部门控上线 (ship-dark, enable-when-ready)
- **诚实失败上报成为跨生态主题** — dify 归档删除重试、goclaw StopFlusher 幂等、nanoclaw 修复回复丢失、browser-use 重连清理顺序
- **praisonai #5872** — 个人项目率先引入外来源工作的独立 CI 安全层 (供应链治理前置)
- **openworker 10-17 单日合并 8+ 社区 PR** — provider 元数据 (context window/vision 能力) 追赶模型发布节奏成为外部框架的持续负担

## 已完成 (本周新增)
30. ✅ **15 子模块指针同步** — 第一轮 9 个 + 重试轮 6 个 (codex/praisonai/dify/nanobot/kimi-code/rocketride) (10-18)
31. ✅ **本周亮点周报** — `_posts/2026-10-18-weekly-highlights-oct-week3.md` (10-18)
32. ✅ **补完 3 个滞留仓库的周报** — openclaw/eliza/hermes-agent 经 GitHub commits/releases/tags API 采集 (5,890 / 2,769 / 3,189 提交; 11-05), 已合并进周报; 指针未移动

## ROADMAP 进度 (H2 2026)
**10/12 完成** — Q4 剩余 3 项:
- 🟡 Q4-4 Long-Running Agent Benchmarks — Phase 3 进行中 (上周: hermes 接入, 4/4 solved; codex 网格排除)
- 🟡 Q4-5 Protocol Wars (MCP vs A2A) — 未启动 (agentscope mcp 2.x 解钉是相关信号)
- 🟡 Q4-6 Platform Governance Thresholds — 未启动

## 进行中 / 待完成
1. 🟡 **6 个子模块指针未同步** — 周报已全部补齐 (见已完成 #32); 指针仍停在 9 月快照。本轮完整 fetch 四小时仅到 17 MiB 即超时, `--filter=tree:0` fetch 194 秒后被重置, eliza/hermes 直接连接失败; 待高带宽窗口重试。
2. 🟡 Q4-4/5/6 — 见 ROADMAP
3. 🟢 工作区干净 (本次同步提交后)
4. 🟢 CI 未在本轮查询 (上次 08-01 全绿)

## 关键文件
- test_framework/config.json — 30 platforms 配置（supported_platforms=30）
- .github/workflows/benchmark-suite.yml — CI workflow (Mon-Fri daily, Sat weekly, Sun submodule updates)
- architecture/platform_comparison.md — 平台对比矩阵
- docs/ROADMAP.md — 路线图 (10/12 完成)
- docs/LATEST_UPDATES.md — 最新动态
- docs/PROJECT_STATUS.md — 本文件
- _posts/2026-10-18-weekly-highlights-oct-week3.md — 本周亮点周报

## 工具链
- Go: ~/local/go/bin
- Python: system 3.12
- Node: system (v25.8.0)
- Rust: 1.95.0

## CI 状态（总览）
- Benchmark Suite: ✅ green (上次查询 #30704412369, 2026-08-01; 本轮未查询)
- Agent Platform Tests: ✅ green (上次查询 #30704412352, 2026-08-01; 本轮未查询)
- Deploy Jekyll: ✅ green (上次查询 #30704412354, 2026-08-01; 本轮未查询)
