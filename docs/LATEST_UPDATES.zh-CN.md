# 最新进展：个人 AI 代理生态系统（截至 2026 年 12 月）

English | **[中文](LATEST_UPDATES.zh-CN.md)**

> 追踪 9 个 claw 生态平台、15 个外部框架、4 个 CLI 编程代理和 1 个个人 AI harness 平台的重大更新——Q1 2027 治理评审（OpenFang 归档 §5.0；ClawTeam 降级为 Tier 2）后共 29 个 Tier-1 平台，此前为 Q4 2026 评审及 pi 2026-12-19 准入（已归档与已降级的平台列于 [platform_comparison.md](../architecture/platform_comparison.md) 的历史附录）。2026 年 12 月与 11 月的平台动态与基准发现排在最前，其后是各平台的常设参考——已于 2026 年 12 月 13 日审计中更正（openhuman 重新分类、copilot-cli/codex 声明、MCP 对照表），此前自本页上一版（2026 年 8 月 20 日）以来未变动。

---

## 2026-12

**2027-01-02 —— Q1 2027 治理评审已执行。** 经 GitHub API 对 42 个上游仓库完成扫描（停滞 = 被追踪分支上最后一次实质性提交；纯文档提交不计）。裁决：**OpenFang 归档**（§5.0——上游仓库已归档，最终 v0.6.9；文档型追踪，config/基准条目一并移除）；**ClawTeam 降级为 Tier 2**（自 v0.3.0+openclaw2、2026-07-03 起无代码；被 10 份报告引用，故沿用 MetaGPT 降级路径——周报追踪 7 → 6 个项目）；**dsh、ChatDev、Mem0、LangBot 准入 Tier 2**（harness 生态计 7 → 8 个；Letta 移出——Mem0 当选唯一记忆层代表）；**OpenHands 移出**（仓库转向 "Agent Canvas"，属 §8 排除的 fleet-manager 赛道——12-16 扫描的运行时描述已不匹配上游；执行时形态核查未通过）。保留：Claw-AI-Lab（未停滞——活跃分支为 `main`，2026-12-09 有实质性合并；分支映射修正 preview-v1.1.0 → `main`）、IronClaw（准停滞：`main` 冻结于 2026-09-10，最后发布 ironclaw-v1.4.1 2026-09-29——约 2027-01-10 越过 4 个月线）、aider、Qwen-Agent、Heracles（第 2 周期）、Frona（第 2 周期，仍为 BSL 1.1）。Tier 1：31 → **29/35**。详情见 [governance.zh-CN.md](governance.zh-CN.md) 变更日志。

**2026-12-19 — pi 以 Tier-1 平台 #31 准入**（执行治理 §7 裁决）。形态核查通过：完整产品形态（一键安装器、交互 TUI、print/JSON 自动化、RPC、TypeScript SDK）越过 harness-only 门槛。子模块加入 `coding-agents/cli-agents/pi`，钉在 v1.10.0（2026-12-11）；上游 ~127.7K★、MIT、每日推送。MCP 适配器经 `packages/mcp`。基准 driver 待其存在后追加。harness 生态计数保持 7（12-15 Omnigent 进入，12-19 pi 毕业）。条目：[platform_comparison.zh-CN.md §pi](../architecture/platform_comparison.zh-CN.md)，CLI 编程代理现为（4 个）；harness 谱系保留于 [agent_harnesses.zh-CN.md](../architecture/agent_harnesses.zh-CN.md)。

_更新于 2026-12-13_（月中运行 12-12 + 12-13 衔接窗口；窗口 12 月 1 日 → 13 日）

**覆盖范围。** 子模块跟踪器的月中运行（[周报](reports/weekly/2026-12-12-submodule-weekly.md)）与衔接窗口运行（[周报](reports/weekly/2026-12-13-submodule-weekly.md)），覆盖 7 个跟踪项目（各项目报告见 `reports/<project>_2026-12.md`）。12 月 13→19 的刷新就地重写了各项目报告——openclaw（i18n 刷新、gateway 重启与 knowledge 索引修复）、nanobot（贴合模型/上下文的输出预算）、zeroclaw（编程 CLI 参数边界测试、A2A 对端持久化）、goclaw（Codex 图像生成用量上报、Ollama 流处理）；该次刷新未单独生成周报。MaxClaw 在 Q4 治理评审后退出跟踪集。本节中文版与英文版同步更新。

**关键发现：**

- **OpenClaw** — 12 天内 4,895 次提交（约 408 次/日，139 位贡献者）、**12 天 12 个稳定 tag**：`v2026.12.1` → `.10`（含 `.6-1`），到 12 月 12 日约每天一个，另有 10 月线回补 `v2026.10.35` 及 beta `v2026.12.9-beta.1`–`.3`、`v2026.12.12-beta.1`。推荐的 ChatGPT 模型切换为 **GPT-6.3 Astra**，Astra Persistent reasoning 跨运行时落地；安全审计流成熟（对自身配置的抑制项告警、标记危险 HTTP 工具别名、对自定义 loopback 绑定分类）；iOS/侧边栏工作聚焦大会话列表。值得注意的反转：`test` 提交从 761 降至 185，`fix` 从 2,754 升至 3,638。窗口外补充（12-13）：`main` 保持节奏，但被一轮批量清理主导 — `refactor(<channel>)` 去注释微型 PR 抬高了日提交数，并无对应的特性爆发。
- **NanoBot** — 260 次提交并发布 **`v0.5.0`**（12 月 7 日，`v0.4.2` 以来首个 minor）：WebUI 重设计浪潮（liquid glass、Git-History Trajectory 推理 shell、按项目分组的活跃会话、会话内搜索）、OpenAI 与 Codex provider 的 **GPT-6.3 Astra reasoning**、ACP stdio 客户端、代理可管理会话级 trigger、俄语 i18n。
- **ZeroClaw** — 260 次提交、无 tag：安装完整性修复（SHA256SUMS 锚定到精确的资产文件名）、`glob_search` allowed-root 门控扩展到 `~/` 与盘符路径、设备注册时移交 OIDC refresh grant、内置技能按运行时 profile 门控、Sofya 选择性联网搜索。
- **NanoClaw** — 11 次提交，安静：修复 **CVE-2026-137199**（cross-spawn 7.0.6 → 7.1.2），并钉住 **Codex 0.177.1 使 ChatGPT 登录可用 GPT-6.3 Astra**（此前 0.169.0/GPT-6.2）。
- **GoClaw** — 沉寂 12 天后恢复：`dev` 上 71 次提交、**62 个 beta**（`v3.15.0-beta.251` → `.312`），以一轮安全加固清扫为主（拦截云元数据地址、provider/STT/Slack/TTS 密钥脱敏、Authorization 头脱敏、ACP workspace 边界符号链接解析、租户管理员门控），provider 侧更替频繁（退役 gemini-2.0-flash 默认值、MiniMax M4/H3、DashScope 视频/TTS）。
- **IronClaw / ClawTeam** — 休眠；本窗口无提交。

---

## 2026-11

_更新于 2026-12-01_

**覆盖范围。** 平台动态来自本月三次子模块跟踪运行 — **11 月 2 日 → 11 月 13 日**（[报告](reports/weekly/2026-11-13-submodule-weekly.md)）、**11 月 13 日 → 11 月 20 日**（[报告](reports/weekly/2026-11-20-submodule-weekly.md)）和 **11 月 20 日 → 12 月 1 日**（[报告](reports/weekly/2026-12-01-submodule-weekly.md)）— 覆盖 8 个跟踪项目。中文版与本次修订同步更新。

**关键发现：**

- **OpenClaw** — 三个窗口合计约 11,000 次提交（4,019 + 2,353 + 4,648），日均提交在最后一个窗口升至 422；**11 月共 27 个版本 tag**（整个十月为 28 个），12 月 1 日又添一个。**11 月 2 → 13 日窗口**有 7 个被当期周报漏掉——`v2026.10.10`、`v2026.11.5-beta.1`、`v2026.11.1` → `.3`、`v2026.11.5-beta.2`，以及对九月线的回补 `v2026.9.37`——它们是随着后来的 `--tags` 拉取才到的；**11 月 13–20 日那一周** 7 个（`v2026.11.4`、`.5`、`.6`、`v2026.11.5-beta.3`/`beta.4`、10 月线回补 `v2026.10.33`、`v2026.11.10-beta.1`）；**11 月 20 日 → 12 月 1 日** 14 个，其中 13 个在 11 月内：九天内的七个稳定补丁 `v2026.11.7` → `.13`、`v2026.11.10-beta.2`/`.3`、回补 `v2026.10.34`，以及 12 月列车的 `v2026.12.1-beta.1` → `.4`。`v2026.11.10`（11 月 25 日）是特性版本 — Deep Research、Knowledge、Browser handoff — 其 changelog 给出的规模是 7,671 个 PR、349 位贡献者；`v2026.11.6` 为 386 个 PR、157 位。所检查的 tag 没有一个落在 `main` 上；`main` 在这个窗口里忙于 iOS 应用冲刺、Google AI Ultra 与 Codex 额度的登录，以及 `test` 提交周环比五倍的增长。早先的主题延续：turn 跨 Gateway 重启存活、更低的启动内存、凭据脱敏与 SecretRef 保留、ChatGPT/GPT-6.2 对齐。
- **NanoBot** — `v0.4.1`（11 月 6 日），随后 100+ 次提交并发布 `v0.4.2`（11 月 21 日）：退役全局共享会话的破坏性重构、子代理性能工作、畸形主机名在 DNS 解析前即拒绝、WebUI 会话管理重设计，以及 — 12 月 1 日 — **新建 profile 默认限制在自己的 workspace 内**。
- **ZeroClaw** — 大版本 `v0.9.0`（11 月 11 日，自 10 月 27 日 `v0.8.7` 以来首个）带来免配对的 OIDC 登录和文档书重写，随后是加固清扫：六个 RustSec 公告补丁、MCP SSE 端点限制在服务器同源、上传和编辑前要求读权限、SOP 决策默认拒绝。11 月 20 日 → 12 月 1 日有 248 次提交、无 tag：封存在证书账本中的 OIDC refresh grant、四项破坏性移除（退役 `gemini_cli`、IRC 与 Twitch 迁为注册表插件、删除根模块）、`file_read` glob 过滤，以及 Codex 设备码登录。
- **NanoClaw** — `v2026.11.0` 从 `beta.1`（11 月 9 日）经 `rc.3`（11 月 19 日）到 **11 月 20 日的正式版**，之后是发布后维护。钉住 **Codex 0.169.0**，使 ChatGPT 登录能用 GPT-6.2。
- **GoClaw** — 到 11 月 19 日共九个 beta（`v3.15.0-beta.242` → `.250`）：Mattermost 渠道、Anthropic 上下文窗口映射、Codex 流式工具调用排序、provider 用量记账、cron 重叠防护。11 月 19 日之后 `dev` 无提交。
- **IronClaw** — 整月无提交；MaxClaw 已于 2026-12-03 归档（治理 §5）。**ClawTeam** — 仅文档（全月 17 次 README 提交，加了 Bilibili 链接和 AI 创作者大赛说明）。

### 基准研究：协议敏感性是模型属性

本月两项实验改变了测试平台给 harness 排名的方式。

**双层对比（11 月 18 日）。** 同样四个 driver — hermes、aider、kimi_code、reasonix — 对本地 `qwen36-35b-mtp` 和云端 `glm-5.3` 各跑五个任务：80 次运行。在本地模型上，`refactor-multi` 的结构检查（"这个公式在全仓库最多出现一次"）对四个 driver 全部失败（0/8）。在 glm-5.3 上，hermes 2/2 通过、reasonix 1/2，kimi_code 和 aider 两次重复仍然失败。Aider 在 `legacy-migrate` 上走向相反：本地 2/2，云端 0/2。报告的解读：对一直失败的 driver，限制在于 harness 如何把约束传达给模型，而非模型的原始能力。

**协议分解（11 月 21–23 日）。** 对全部 29 个跟踪仓库做源码级扫描，按驱动模型的方式给每个 harness 分类 — **原生 function-calling 17、纯文本 1（aider）、混合 5、框架 4、骑乘宿主或本地不可检 2**（[分类报告](reports/harness-function-calling-taxonomy.md)）。随后在 `qwen3-coder-30b` 上用两个网格检验该分类；7 个 harness 的那个：

| harness | 协议 | 通过（满分 10） |
|---|---|---:|
| hermes | 原生 | 6 |
| nanobot | 原生 | 6 |
| openclaw | 原生 | 6 |
| goclaw | 原生 | 3 |
| aider | 文本 | 0 |
| kimi_code | 原生 | 0 |

原生 harness 合计 27/50，aider 0/10，kimi_code 0/10。在 35B 通才模型上，原先四个 driver 不分协议都是 8/10，所以对协议的敏感性是 coder 模型的属性，不是 harness 的属性。报告保留两个未决问题：kimi_code 按源码是原生的，却在两个网格里一次都没通过；任务难度排序随模型重排 — `legacy-migrate` 在 35B 上 8/8、在 coder-30b 上 1/14，而 `refactor-multi` 从 0/8 升到 3/14。

来源：[11 月 18 日文章（英文）](/allclaws/blog/2026/11/18/the-model-harness-interaction/) · [11 月 23 日文章](/allclaws/blog/2026/11/23/protocol-split-function-calling-zh/) · [分类报告](reports/harness-function-calling-taxonomy.md)。

### 测试平台变更

- **双层长时运行网格** — 在本地层之外新增云层（glm-5.3）（[11 月 14 日文章，英文](/allclaws/blog/2026/11/14/test-platform-first-cohort-closed/)）。
- **本地层迁至 fleet 路由**（11 月 20 日）— `test_framework/longrun/local_model.env` 中的 `LOCAL_MODEL_BASE` 现指向 `http://192.168.3.26:8000/v1`。
- **新增三个 driver**（11 月 22 日）— nanobot、goclaw、openclaw 加入 driver 集合，使 11 月 23 日的网格达到 7 个 harness。
- 任务验证改为自包含、路径可移植；scratch worktree 默认建在仓库之外。

---

## 本月趋势

2026 年 4-5 月呈现了塑造生态系统的四大趋势：

1. **MCP 争论激化** — 模型上下文协议在企业获得采用（IronClaw、GoClaw、ZeroClaw），但本地优先代理（NanoClaw）因 20-30% 的 token 开销而抵制
2. **"自我改进"声明受质疑** — Hermes-Agent 源代码分析揭示程序记忆 ≠ 自主学习；这一区别现在被广泛认可
3. **企业 vs 一人公司分叉** — 企业自动化（治理、云、MCP）与个人力量倍增器（速度、本地、CLI）模式之间出现明显分歧
4. **外部框架纳入跟踪** — SmolAgents、LangGraph、CrewAI、AutoGen、Swarms、OpenAgents、OpenFang、AgentScope、Eliza、Agent Zero、PraisonAI、Rocketride 加入生态系统比较
5. **Agent 框架类别添加** — UltraWorkers 工具链（claw-code、oh-my-codex、clawhip、oh-my-openagent）被认可为独特的基础设施层
6. **CLI 编程代理添加** — aider（约 68K 星，git 感知 AI 结对编程）、copilot-cli（GitHub Copilot 终端代理）、reasonix（DeepSeek 原生编程代理，约 11.3K 星）作为新类别添加
7. **人类数字孪生添加** — openhuman（Rust，人类数字孪生）作为学术/研究平台添加
8. **MoonshotAI 平台添加** — kimi-cli（Python，CLI 编程代理，约 8.8K 星，ACP 支持）和 kimi-code（TypeScript，下一代代理框架，约 1.4K 星，MCP + 插件架构）添加
9. **AgentScope 添加** — AgentScope（Python，阿里巴巴达摩院，约 25.8K 星）作为第 9 个外部框架添加；分布式多代理协作，消息中心和管道工作流
10. **Eliza 添加** — Eliza（TypeScript，eliza-os，MIT）作为第 10 个外部框架添加；多平台 AI 代理框架，插件架构
11. **Agent Zero 添加** — Agent Zero（Python，frdel，MIT）作为第 11 个外部框架添加；自主 AI 代理框架，具备工具使用能力
12. **PraisonAI 添加** — PraisonAI（Python，MervinPraison，MIT）作为第 12 个外部框架添加；多代理 LLM 框架，低代码工作流构建器
13. **Rocketride 添加** — Rocketride（TypeScript，nearai，MIT）作为第 13 个外部框架添加；near.ai 代理服务器，自主任务执行
14. **browser-use 添加（2026 年 8 月）** — browser-use（Python，MIT，约 11 万星）作为第 18 个外部框架、第 35 号平台添加；依据治理 Q4-7 裁决成为首个计算机操作（浏览器）类别代表。Chromium CDP 代理循环、类型化动作 schema，以 MCP server 形态发布
15. **Harness 生态扩张（2026 年 8 月）** — DeepSeek Harness（dsh，首个厂商一方 harness，基于 Cordis 插件树组合）与 Pi（Earendil Works，自扩展 harness）作为 harness 生态 #6-7 添加；Pi 列 Tier 2，dsh 待 1.0 前列 Tier 3

**2026 年 11 月新增：**

16. **发布节奏进入多轨并行** — OpenClaw 同时维护 10 月回补线、11.x 稳定线和 12.1 beta 列车，当月最后九天连发七个稳定补丁（[11 月 20 日文章](/allclaws/blog/2026/11/20/weekly-highlights-release-train-week-zh/)、[12 月 1 日报告](reports/weekly/2026-12-01-submodule-weekly.md)）。
17. **协议敏感性是模型属性** — harness 排名只在测得它的那个（模型 × harness × 任务）单元内成立；见上文基准研究。
18. **一次上游发布浪潮，多处涟漪** — OpenClaw 刷新了 ChatGPT 模型列表和 GPT-6.2 缓存测试，NanoClaw 则为 ChatGPT 登录钉住 Codex 0.169.0。
19. **边界收敛工作** — ZeroClaw 将 MCP SSE 端点限制在服务器同源，并让 SOP 决策在答案不可用时默认拒绝；OpenClaw 脱敏内联凭据并保留由 SecretRef 支撑的密钥。
20. **本地测试层接入 fleet 路由** — 长时运行基准的本地层现在通过一个路由端点访问模型，不再逐模型开端口。
21. **默认即安全** — NanoBot 把新 profile 限制在自己的 workspace，ZeroClaw 加了 `file_read` glob 过滤和 Slack 动作白名单，OpenClaw 脱敏调试抓包中的凭据；安全状态从可选项变成了默认值（[12 月 1 日报告](reports/weekly/2026-12-01-submodule-weekly.md)）。
22. **发布 tag 不在 `main` 上** — 所检查的 OpenClaw 11 月 tag 没有一个是 `main` 的祖先；发布在一条携带未压缩历史的独立线上切出，所以 `main` 的日志不等于一个发布的内容。

---

## 研究里程碑（H2 2026）

平台跟踪之外的已完成研究——完整路线图状态见 [ROADMAP.zh-CN.md](ROADMAP.zh-CN.md)（13 项全部完成）：

- [x] MCP 生态深度分析（5 个阶段）— [reports/mcp-deep-dive-phase4-5-synthesis.md](reports/mcp-deep-dive-phase4-5-synthesis.md)
- [x] 企业治理框架分析 — [reports/enterprise-governance-analysis.md](reports/enterprise-governance-analysis.md)
- [x] 1PC（一人公司）案例研究 — [reports/1pc-case-studies-2026.md](reports/1pc-case-studies-2026.md)
- [x] 代理失败模式分类（35 个平台 13 种失败模式）— [reports/failure-mode-taxonomy-2026.md](reports/failure-mode-taxonomy-2026.md)
- [x] 中国 AI 代理生态深度分析（14 个项目，35 万+ 累计星标）— [reports/china-agent-ecosystem-2026.md](reports/china-agent-ecosystem-2026.md)
- [x] Harness 工程对比 — [reports/harness-engineering-comparison.md](reports/harness-engineering-comparison.md)
- [x] 协议之争分析（Q4-5）— MCP/ACP/A2A 分层而非战争 — [reports/protocol-wars-2026.md](reports/protocol-wars-2026.md)
- [x] 平台治理与质量门槛（Q4-6）— 三层跟踪模型、Tier-1 上限 35 — [governance.zh-CN.md](governance.zh-CN.md)
- [x] 品类覆盖缺口闭合（Q4-7）— 评估 6 个候选，browser-use 以 #35 入选（首个 computer-use 代表）
- [x] 长时运行代理基准测试（Q4-4）— ✅ 10-08 完成：30 次运行、6 平台 × 4 场景、疲劳协议跑通、花费 ~$0.40、每周 CI 已合并 — [long-running-benchmarks-2026.md](reports/long-running-benchmarks-2026.md)

**11 月新增研究（不在 H2 路线图内）：**

- [x] **Harness function-calling 分类** — 全部 29 个跟踪仓库按驱动协议分类（原生 17、纯文本 1、混合 5、框架 4、骑乘宿主或本地不可检 2）— [harness-function-calling-taxonomy.md](reports/harness-function-calling-taxonomy.md)
- [x] **双层对比与协议分解基准网格** — 本地 35B 对比云端 glm-5.3，随后在 coder-30b 上跑 7 个 harness；数据见下文表格，来源见 11 月章节

## 测试与基准结果

**静态测试（2026 年 4 月 12 日）：165 通过 / 12 失败 / 177 总计**，覆盖 11 个 claw 平台。

| 平台 | 语言 | 文件数 | 结果 |
|----------|----------|-------|--------|
| Openclaw | TypeScript | 5941 .ts | 13/13 通过 |
| ClawTeam | Python | 75 .py | 12/13 通过 |
| GoClaw | Go | 524 .go | 11/14 通过 |
| IronClaw | Rust | 287 .rs | 14/14 通过 |
| Maxclaw | Go | 118 .go | 13/14 通过 |
| NanoClaw | TypeScript | 61 .ts | 13/13 通过 |
| Nanobot | Python | 88 .py | 10/13 通过 |
| Zeroclaw | Rust | 227 .rs | 14/14 通过 |
| HiClaw | Go | ~400 .go | 13/14 通过 |
| Hermes-Agent | Python | ~60 .py | 11/13 通过 |
| Claw-AI-Lab | Python | ~50 .py | 11/13 通过 |

**运行时基准（v3.0 Python 引擎）：26 个平台 140 项指标** — 冷启动、内存、延迟、二进制大小，N=5 采样 + 统计分析。最新数据在 CI 产物中（`benchmark-suite.yml`，每日）；方法论见 [test_framework/docs/runtime_benchmark_methodology.md](../test_framework/docs/runtime_benchmark_methodology.md)。

**静态仓库指标（2026 年 4 月 12 日）：13 个平台 182 项指标**

| 平台 | 仓库大小 (KB) | 源文件数 | 代码行数 | 依赖数 | 测试文件数 |
|----------|----------------|-------------|-----------|--------------|-----------|
| Openclaw | 193,592 | 5,760 .ts | 146,967 | 73 npm | 2,227 |
| ClawTeam | 19,728 | 75 .py | 13,407 | 16 pip | 26 |
| GoClaw | 21,848 | 501 .go | 92,815 | 149 go | 38 |
| IronClaw | 23,216 | 362 .rs | 191,946 | 51 cargo | 48 |
| Maxclaw | 18,880 | 118 .go | 30,499 | 33 go | 45 |
| NanoClaw | 19,768 | 51 .ts | 10,606 | 14 npm | 17 |
| Nanobot | 66,200 | 88 .py | 18,960 | 49 pip | 26 |
| Zeroclaw | 24,640 | 259 .rs | 161,169 | 45 cargo | 18 |
| HiClaw | ~25,000 | ~400 .go | ~35,000 | ~40 go | ~30 |
| Hermes-Agent | ~8,000 | ~60 .py | ~8,000 | ~15 pip | ~12 |
| Claw-AI-Lab | ~10,000 | ~50 .py | ~7,000 | ~25 pip | ~8 |

**长时运行基准网格（2026 年 11 月）：**

| 网格 | 模型 | Harness | 运行数 | 结果 |
|---|---|---|---:|---|
| 本地层（11 月 18 日文章） | `qwen36-35b-mtp` | hermes、aider、kimi_code、reasonix | 40 | 32/40 — 每个 driver 8/10；`refactor-multi` 0/8 |
| 云层（11 月 18 日文章） | `glm-5.3`（智谱 coding plan） | hermes、aider、kimi_code、reasonix | 40 | 33/40 — hermes 10/10、reasonix 9/10、kimi_code 8/10、aider 6/10 |
| coder-30b，4 个 harness（11 月 21 日） | `qwen3-coder-30b` | hermes、reasonix、kimi_code、aider | 40 | 13/40 — hermes 7/10、reasonix 6/10、kimi_code 0/10、aider 0/10 |
| coder-30b，7 个 harness（11 月 23 日文章） | `qwen3-coder-30b` | 上述四个加 nanobot、openclaw、goclaw | 70 | 27/70 — reasonix、hermes、nanobot、openclaw 各 6/10；goclaw 3/10；aider 与 kimi_code 0/10 |
| **本地基线复跑（2026-12-13，fleet 更新后）** | `qwen3-coder-30b`（pin 未变） | 上述 7 个（reasonix 按 11 月 pin 冻结） | 70 | **33/70** — 原生阵营 33/50；aider 与 kimi_code 仍 0/20；refactor-multi 3/14 → 8/14；冻结的 reasonix 最佳 8/20；goclaw 较 11 月 −1（gh-issue-001 rep1）；kimi_code 墙钟中位数 1283 s → 2700 s。结果目录与既往网格一样 gitignored（仅本机留存） |

_数据说明：11 月 18 日文章的标题给出本地层 40/40，但把 `refactor-multi`（0/8）算进去后其逐 driver 表格合计为 32/40；此处以表格数字为准。_

---

## Agent 框架与工具链

> **新类别：** Agent 框架位于代理平台下方，提供执行运行时、协调和可观测性。

### UltraWorkers 工具链

**哲学：** *"人类设定方向；claws 执行工作。"*

#### claw-code (Rust)
- **仓库：** [ultraworkers/claw-code](https://github.com/ultraworkers/claw-code)
- **状态：** 活跃（声称约 100K stars）
- **概述：** Claude Code agent harness 架构的 clean-room 重写
- **关键数据：** 48,599 行 Rust 代码，9 个 crates，40 个工具规范（2026 年 4 月）
- **9 车道 Parity：** Bash 验证、文件工具、TaskRegistry、team/cron、MCP 生命周期、LSP 客户端、权限执行

#### oh-my-codex (Node.js)
- **仓库：** [Yeachan-Heo/oh-my-codex](https://github.com/Yeachan-Heo/oh-my-codex)
- **角色：** OpenAI Codex CLI 的工作流层
- **规范工作流：** `$deep-interview`、`$ralplan`、`$team`、`$ralph`

#### clawhip (Rust)
- **仓库：** [Yeachan-Heo/clawhip](https://github.com/Yeachan-Heo/clawhip)
- **角色：** 事件和通知路由器 (v0.3.0)
- **关键特性：** 类型化事件模型、多交付路由器、源提取

#### oh-my-openagent (Node.js)
- **仓库：** [code-yeongyu/oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent)
- **角色：** 多代理协调（Architect → Executor → Reviewer 收敛）

**完整分析：** [architecture/agent_harnesses.zh-CN.md](../architecture/agent_harnesses.zh-CN.md)

---

## 非跟踪子模块

**25 个唯一 submodule 支撑平台中的 18 个不在每周 tracker 内**（无 tracker 条目/无本地 remote refs）：agent-zero、agentscope、browser-use、claw-ai-lab、eliza、hermes-agent、hiclaw、openhuman、praisonai、rocketride-server，以及 coding-agents 下的检出（aider、codex、copilot-cli、reasonix [FROZEN 钉选]、kimi-code、dify、openworker、qwen-agent）。它们在本文档中**没有月度条目**，因此下方的常设参考节可能悄然固化——2026 年 12 月审计发现的正是这种情况（openhuman 分类错误、copilot-cli/codex 声明过时）。

**政策（自 2026 年 12 月审计起）：** 每次月度运行时，经 GitHub API（`git ls-remote --tags`、releases）核验这些平台的 pin 与版本，并刷新任何版本或结构发生变化的常设节。`scripts/validate_platform_comparison.py` 守护 `architecture/platform_comparison.md`（EN + ZH）中的入口路径与版本断言——每次 submodule pin 更新后运行。

---

## OpenClaw

**TypeScript | ~34 万星 | v2026.9.5 — 2026 年 12 月审计**

**状态：** 活跃 — 由 OpenClaw 基金会治理（501(c)(3)；"OpenAI 是捐助者而非所有者"）

### 架构演进
- 渠道插件生态系统扩展（WhatsApp、Discord、Teams、Matrix）
- MCP 集成升级为核心模块（`src/mcp/`：channel-bridge、tools-serve、plugin-tools 客户端）
- 原生应用平台增长（iOS/Android/macOS）

### 新功能（4-5 月亮点）
- 额外的 LLM 提供商集成
- 增强的流式传输可靠性
- 技能市场增长
- Webhook 安全改进

### 安全加固
- 持续修复 3 月披露的 CVE
- 容器执行选项增强

---

## ZeroClaw

**Rust | ~2.9 万星 | v0.7.5 — 2026 年 5 月**

### 状态：性能领先者
- **<5MB 内存，<10ms 冷启动** 基准保持
- 生态系统中最高效的运行时

### 新功能
- MCP 适配器集成（stdio/SSE）
- 增强的会话状态管理
- 多房间渠道改进

---

## IronClaw

**Rust | 快速增长 | v1.0.0 — 2026 年 8 月**

**状态：** 已发布 1.0 — v1.0.0 于 2026-07-27 打 tag,8 月持续加固(经 API 验证月均 300+ 提交)。追踪分支已修正:`staging` → `main`(上游切换了默认分支;staging 自 5 月起冻结)

### 架构演进
- 类型化的 e2e provider journey(由类型化事实组合而成)
- 带持久化授权门的通知自动化
- extension 输出所有权强制

### 历史(pre-1.0)
- 多租户认证成熟度、分层记忆系统、WASM 扩展生态
- MCP 适配器集成(非原生方法)、基于风险的命令审批

### 安全加固
- 持续执行 cargo-deny
- 供应链审计

---

## GoClaw

**Go | ~1300 星 | lite-v3.9.1 — 2026 年 5 月**

### 架构演进
- 代理团队协调成熟化
- 车道调度器优化
- MCP 集成（stdio/SSE/streamable-http）

### 新功能
- 知识图谱增强
- OpenTelemetry 导出扩展
- 额外渠道和提供商

### 企业模式
- 多租户 PostgreSQL 架构
- 云部署优化

---

## NanoClaw

**TypeScript | 活跃开发 | Docker 合作 — 2026 年 3-5 月**

### 状态：MCP 怀疑论者
- 明确避免 MCP 开销
- 容器优先安全模式
- ~4000 行代码核心哲学

### 立场
- **MCP 抵制**：本地部署的 token 成本顾虑
- 优先直接工具执行
- Docker 沙箱联盟持续

---

## Nanobot

**Python | ~3.7 万星 | v0.2.0 — 2026 年 5 月**

### 架构演进
- 代理运行时解耦成熟化
- litellm 移除完成
- HookContext 标准化

### 新功能
- 渠道扩展（12+）
- LLM 提供商增长
- 基于 Token 的记忆细化

### 安全加固
- 供应链安全重点
- 邮件注入防护

---

## ClawTeam-OpenClaw

**Python | ~884 星 | v0.2.x+ — 2026 年 5 月**

### 多代理协调
- 领导者-工作者编排模式
- 每代理会话隔离
- ZeroMQ P2P 传输可选性

### 新功能
- Web 仪表板改进
- 团队模板扩展
- 计划审批工作流

---

## HiClaw

**Go + Shell | 活跃开发 | v1.1.1 — 2026 年 4 月**

**状态：** 企业多代理运行时

### 架构：管理者-工作者模式
- Kubernetes 风格声明式资源
- 多代理编排
- 基于 Shell 的扩展性

### 关键功能
- 声明式资源定义
- 代理生命周期管理
- 企业部署重点

---

## Hermes-Agent

**Python | 研究支持 | v2026.5.16 — 2026 年 5 月**

**状态：** 声明验证完成

### 存在的功能
- ✅ 技能策展系统
- ✅ 跨会话记忆（FTS5 + LLM）
- ✅ MCP 集成
- ✅ 技能中心

### 缺失的功能
- ❌ 自主技能改进
- ❌ 基于强化学习的学习
- ❌ 性能跟踪

### 结论
**程序记忆 ≠ 自主学习** — "自我改进"声明被夸大

---

## Claw-AI-Lab

**Python | 学术研究 | 活跃开发**

**状态：** 教育研究平台

### 重点
- AI 代理教育
- 研究实验
- 学术合作

---

## CLI 编程代理

> **新类别：** 在终端中直接与开发者结对编程的 AI 编程助手。

### aider

**Python | 约 68K 星 | v0.86.3.dev — 2026 年 5 月**

**状态：** 活跃 — 最受欢迎的 AI 结对编程工具

### 概述
aider 是一个在终端中工作的 AI 结对编程工具，使开发者能够与 LLM 配对编程，直接编辑本地 git 仓库中的代码。支持 Claude、GPT-4 等模型。

### 关键特性
- **Git 感知** — 自动创建带有合理消息的提交
- **多模型** — 支持 Claude、GPT-4、DeepSeek 及 20+ LLM
- **代码生成模式** — AI 直接在仓库中编辑代码
- **全仓库上下文** — 可理解整个代码库
- **Map/架构模式** — 大型代码库的成本优化策略

### 架构
- **语言：** Python
- **入口：** `aider` CLI
- **架构模式：** REPL 结对编程 + git 集成
- **MCP 状态：** 无
- **部署：** 本地（pip install）

---

### copilot-cli

**二进制分发（仓库内无源码） | GitHub 原生 | v1.0.98 — 2026 年 12 月审计**

**状态：** 活跃 — GitHub 官方 CLI 代理

### 概述
copilot-cli 是 GitHub 的 Copilot 驱动终端代理，将 AI 辅助直接带入命令行。被跟踪仓库只发布文档与 install.sh 引导脚本（无应用源码）。扩展性以 MCP 优先（默认内置 GitHub 的 MCP server，另支持 LSP）；CLI 也可经 `copilot --acp` 以 Agent Client Protocol（ACP）服务器模式暴露自身。（早期条目把 ACP 展开为"代理通信协议"——不正确；ACP 是 Agent Client Protocol。）

### 关键特性
- **GitHub 原生** — 深度集成 GitHub 工作流
- **MCP 驱动的扩展性** — 默认内置 GitHub MCP server；支持 LSP
- **ACP 服务器模式** — 可选 `copilot --acp`（Agent Client Protocol）
- **终端集成** — 在 shell 环境中原生工作

### 架构
- **语言：** 经 install.sh 的二进制分发（仓库内无源码）
- **入口：** CLI
- **架构模式：** 终端代理 + MCP 扩展性（+ 可选 ACP 服务器模式）
- **MCP 状态：** 适配器（MCP 优先；ACP 为可选服务器模式）
- **部署：** shell 引导脚本（`curl … | bash`），非 npm

---

### 概述
reasonix（DeepSeek-Reasonix）是一个面向终端的 DeepSeek 原生 AI 编程代理。围绕前缀缓存稳定性设计，实现长会话中的低 token 成本，达到约 99.82% 的缓存命中率。使用 Ink（React for CLI）构建 TUI 界面。

### 关键特性
- **DeepSeek R1/v4 优化** — 专为 DeepSeek 推理模型构建
- **前缀缓存不变性** — 为最大前缀缓存稳定性而设计
- **SEARCH/REPLACE 编辑** — 精确代码修改的专注编辑策略
- **99.82% 缓存命中率** — 长编程会话中的低 token 成本
- **Ink TUI** — 基于 React 的终端 UI
- **Monorepo（npm）** — TypeScript 架构，Node ≥ 22

### 架构
- **语言：** TypeScript（Node ≥ 22）
- **入口：** `reasonix` CLI（npm 包：`reasonix`）
- **架构模式：** CLI 优先终端编程代理
- **MCP 状态：** 无
- **部署：** npm install（`npm install -g reasonix`）
- **LLM 支持：** DeepSeek（R1、v4）
- **许可：** MIT

---

## openhuman

**Rust | GPL-3.0 | v0.63.31 — 2026 年 12 月审计**

**状态：** 活跃 — 早期 beta

### 概述
openhuman（tinyhumansai）是一个本地优先的个人 AI harness：持久"大脑"（Memory Tree + Obsidian 自动抓取）、编排器与深度研究者，以 Rust Cargo 工作区为底、Tauri 桌面应用为壳交付。（早期条目称其为学术性的"人类数字孪生"模拟平台——该定性与此仓库不符，已在 2026 年 12 月审计中更正。）

### 关键特性
- **记忆优先的大脑** — Memory Tree + Obsidian 集成，20 分钟自动抓取
- **MCP 优先集成** — 5,000+ MCP 服务器、100+ OAuth 连接器、90,000+ 技能
- **tinyflows + tinyagents** — 工作流自动化与图执行引擎
- **Tauri 桌面壳** — Linux GTK/WebKit 构建；另有 CLI 与 TUI

### 架构
- **语言：** Rust（7-crate 工作区：core/app/cli/tui/embed/rpc/tinyhumans）
- **入口：** openhuman-app（桌面）、openhuman-cli、openhuman-tui
- **架构模式：** 桌面原生个人代理 harness（MCP 优先）
- **MCP 状态：** 原生
- **部署：** 桌面（Tauri）+ 可选 Docker
- **数据库：** SQLite（rusqlite；tinyflows-sqlite 后端）

---

## Codex CLI

**Rust | 约 86.9K 星 | Apache-2.0 — 2026 年 5 月**

**状态：** 活跃 — OpenAI 官方 CLI 编程代理

### 概述

codex 是 OpenAI 的轻量级编程代理，在终端中运行。使用 Rust 构建以实现高性能，提供沙箱执行确保安全的代码操作。AllClaws 跟踪的最高星 CLI 编程代理。

### 关键特性
- **Rust 原生** — 高性能 Rust 实现
- **沙箱执行** — 分层 OS 沙箱（Landlock/Seatbelt/Windows 沙箱 + 执行策略）
- **轻量级** — 最小化终端代理足迹
- **OpenAI 集成** — 代码默认 GPT-5 家族（取代 GPT-4o/o3/o4-mini）；经 codex-mcp/rmcp-client 支持 MCP

### 架构
- **语言：** Rust（`codex-rs` 工作区）
- **入口：** CLI
- **架构模式：** 终端编程代理 + 沙箱执行
- **MCP 状态：** 适配器（codex-mcp 服务器 + rmcp-client）
- **部署：** 二进制安装
- **LLM 支持：** OpenAI（GPT-5 家族；早期 GPT-4o/o 系列保留兼容）
- **许可：** Apache-2.0

---

## Kimi Code

**TypeScript | 约 1.4K 星 | MIT — 2026 年 5 月**

**状态：** 活跃 — MoonshotAI 下一代代理框架

### 概述
kimi-code 是 MoonshotAI 的下一代代理框架。TypeScript monorepo，具有插件架构和 MCP（模型上下文协议）支持，用于构建可扩展的 AI 代理系统。

### 关键特性
- **插件架构** — 可扩展插件系统，支持自定义能力
- **MCP 支持** — 模型上下文协议，用于工具/上下文集成
- **TypeScript monorepo** — 现代、类型安全的实现
- **下一代框架** — 为构建多用途 AI 代理而设计

### 架构
- **语言：** TypeScript
- **入口：** 应用程序
- **架构模式：** 基于插件的代理框架
- **MCP 状态：** 原生
- **部署：** npm install
- **LLM 支持：** MoonshotAI (Kimi)
- **许可：** MIT

---

## 外部框架（新增跟踪）

### SmolAgents（Hugging Face）
**Python | ~26.7 万星 | ~1K 行代码核心**

- 代码生成模式（代理编写 Python）
- 最小可行框架参考
- 比较：Nanobot 工具调用 vs SmolAgents 代码生成

### LangGraph
**Python/TS | 企业采用**

- 基于图的编排
- 有状态工作流
- 企业模式比较

### CrewAI
**Python | 角色扮演重点**

- 带角色的自主代理
- 多代理协调
- 企业用例

### Swarms
**Python | ~5000 星 | 企业重点**

- 企业编排
- 云部署模式
- 治理框架对齐

### OpenAgents
**TypeScript | 分布式网络**

- 分布式代理架构
- 云原生设计
- 基于网络的协调

### OpenFang
**Rust | 约 17.6K 星 | v0.6.9 — 2026 年 5 月**

**状态：** 活跃 — Agent OS

### 概述
OpenFang 是一个基于 Rust 的 Agent OS，作为单一二进制文件部署（约 32MB，14 个 crate 中共 137K 行代码）。采用"Hands"架构——用于特定任务的自主能力包。支持 27 个 LLM 提供商和 123+ 模型。兼容 OpenClaw（SKILL.md、ClawHub）。

### 关键特性
- **7 个预构建 Hands** — Lead、Clip、Researcher、Collector、Predictor、Twitter、Browser
- **单一二进制文件** — 跨平台部署（macOS、Linux、Windows）
- **27 个 LLM 提供商，123+ 模型** — 最广泛的提供商覆盖
- **Web 仪表板** — 内置管理 UI
- **WhatsApp 网关** — 原生消息集成
- **兼容 OpenClaw** — SKILL.md 格式、ClawHub、`migrate --from openclaw`
- **护栏** — 敏感操作的购买审批门控

### 架构
- **语言：** Rust
- **入口：** 单一二进制文件
- **架构模式：** Agent OS + Hands（自主能力包）
- **MCP 状态：** 适配器（topic tagged）
- **部署：** 跨平台单一二进制文件（约 32MB）
- **LLM 支持：** 27 个提供商，123+ 模型
- **数据库：** SQLite

---

## AgentScope

**Python | 约 25.8K 星 | Apache-2.0 — 2026 年 5 月**

**状态：** 活跃 — 阿里巴巴达摩院多代理框架

### 概述
AgentScope 是阿里巴巴达摩院开发的分布式多代理框架。提供消息中心架构用于代理通信，以及基于管道的工作流用于组合多代理协作模式。兼顾研究和生产使用。

### 关键特性
- **分布式多代理协作** — 代理通过集中式消息中心通信
- **消息中心架构** — 通过消息传递实现代理间解耦通信
- **管道工作流** — 可组合的管道模式，用于构建多代理交互结构
- **Python 原生** — 纯 Python 实现，便于研究扩展
- **生产就绪** — 支持分布式部署场景

### 架构
- **语言：** Python
- **入口：** Python API
- **架构模式：** 分布式多代理 + 消息中心 + 管道工作流
- **MCP 状态：** N/A
- **部署：** pip install
- **LLM 支持：** 多提供商
- **许可：** Apache-2.0

---

## Eliza

**TypeScript | MIT — 2026 年 5 月**

**状态：** 活跃 — 多平台 AI 代理框架

### 概述
Eliza 是由 eliza-os 开发的基于 TypeScript 的多平台 AI 代理框架。提供插件架构，用于构建可跨多个平台和通信渠道运行的 AI 代理。

### 关键特性
- **多平台支持** — 代理可在 Discord、Telegram、Twitter 等平台运行
- **插件架构** — 可扩展插件系统，支持自定义能力
- **TypeScript 原生** — 现代、类型安全的实现
- **MIT 许可** — 开源，宽松许可

### 架构
- **语言：** TypeScript
- **入口：** 应用程序
- **架构模式：** 基于插件的多平台代理框架
- **MCP 状态：** N/A
- **部署：** npm install
- **许可：** MIT

---

## Agent Zero

**Python | MIT — 2026 年 5 月**

**状态：** 活跃 — 自主 AI 代理框架

### 概述
Agent Zero 是由 frdel 开发的基于 Python 的自主 AI 代理框架。提供工具使用能力，用于构建可自主执行任务的代理。

### 关键特性
- **自主操作** — 代理可独立朝目标工作
- **工具使用能力** — 内置支持使用工具和 API
- **Python 原生** — 纯 Python 实现，易于扩展
- **MIT 许可** — 开源，宽松许可

### 架构
- **语言：** Python
- **入口：** Python API
- **架构模式：** 自主代理 + 工具使用
- **MCP 状态：** N/A
- **部署：** pip install
- **许可：** MIT

---

## PraisonAI

**Python | MIT — 2026 年 5 月**

**状态：** 活跃 — 多代理 LLM 框架

### 概述
PraisonAI 是由 MervinPraison 开发的基于 Python 的多代理 LLM 框架。具有低代码工作流构建器，可最小化配置创建多代理系统。

### 关键特性
- **低代码工作流构建器** — 最少编码创建多代理工作流
- **多代理编排** — 协调多个代理执行复杂任务
- **Python 原生** — 纯 Python 实现
- **MIT 许可** — 开源，宽松许可

### 架构
- **语言：** Python
- **入口：** Python API / CLI
- **架构模式：** 多代理 LLM 框架 + 低代码工作流
- **MCP 状态：** N/A
- **部署：** pip install
- **许可：** MIT

---

## Rocketride

**TypeScript | MIT — 2026 年 5 月**

**状态：** 活跃 — near.ai 代理服务器

### 概述
Rocketride 是由 nearai 为 near.ai 平台开发的基于 TypeScript 的代理服务器。提供服务器端运行时，用于 AI 代理自主执行任务。

### 关键特性
- **服务器端运行时** — 在服务器环境中运行代理
- **自主任务执行** — 代理可自主执行任务
- **TypeScript 原生** — 现代、类型安全的实现
- **near.ai 集成** — 为 near.ai 生态系统构建

### 架构
- **语言：** TypeScript
- **入口：** 服务器应用程序
- **架构模式：** 自主任务执行代理服务器
- **MCP 状态：** N/A
- **部署：** npm install
- **许可：** MIT

---

## 分叉分析：个人 vs 企业

| 方面 | 个人力量倍增器 | 企业自动化 |
|------|---------------|-----------|
| **主要关注点** | 速度、成本 | 治理、合规 |
| **部署** | 本地、单用户 | 云、多租户 |
| **工具访问** | CLI、直接执行 | MCP、协议 |
| **示例** | OpenClaw、Nanobot、SmolAgents、IronClaw、ZeroClaw、NanoClaw | LangGraph、Swarms、HiClaw、GoClaw、CrewAI、AgentScope |

---

## 对比总览

| 项目 | 星数 | 语言 | MCP 状态 | 模式 |
|------|------|------|---------|------|
| OpenClaw | ~34 万 | TypeScript | 适配器 | 个人 |
| ZeroClaw | ~2.9 万 | Rust | 适配器 | 个人 |
| IronClaw | 增长中 | Rust | 适配器 | 个人/企业 |
| GoClaw | ~1300 | Go | 适配器 | 企业 |
| Nanobot | ~3.7 万 | Python | 无 | 个人 |
| NanoClaw | N/A | TypeScript | 抵制 | 个人 |
| ClawTeam | ~884 | Python | 适配器（服务器包） | 个人 |
| HiClaw (AgentTeams) | N/A | Py+Go+Shell | 适配器 | 企业 |
| Hermes-Agent | N/A | Python | 原生 | 个人 |
| Claw-AI-Lab | N/A | Python | N/A | 学术 |
| SmolAgents | ~26.7 万 | Python | N/A | 个人 |
| LangGraph | N/A | Py/TS | N/A | 企业 |
| CrewAI | N/A | Python | N/A | 企业 |
| Swarms | ~5000 | Python | N/A | 企业 |
| OpenAgents | N/A | TypeScript | N/A | 企业 |
| OpenFang | 约 17.6K | Rust | 适配器 | 个人 |
| aider | 约 68K | Python | 无 | 个人 |
| copilot-cli | N/A | Binary（install.sh） | MCP + ACP 服务器 | 个人 |
| openhuman | N/A | Rust | 原生 | 个人 |
| Kimi Code | 约 1.4K | TypeScript | 原生 | 个人/企业 |
| Codex CLI | 约 86.9K | Rust | 适配器 | 个人 |
| AgentScope | 约 25.8K | Python | 原生 | 企业 |
| Eliza | N/A | TypeScript | 适配器 | 个人/企业 |
| Agent Zero | N/A | Python | N/A | 个人 |
| PraisonAI | N/A | Python | 适配器 | 个人/企业 |
| Rocketride | N/A | Python/C++ | 适配器 | 企业 |
| OpenWorker | 约 9.8K | Python/Rust | 原生 | 个人/企业 |
| Dify | 约 15 万 | TypeScript/Python | 原生 | 企业 |
| Qwen-Agent | 约 1.6 万 | Python | 原生 | 个人/企业 |
| browser-use | 约 11 万 | Python | 原生（server）| 个人 |

---
 
*最后更新：2027 年 1 月 2 日（Q1 2027 治理评审 + 12 月动态 + 12 月审计对常设参考节的更正）*
*所属：AllClaws 个人 AI 代理生态系统研究*
*跟踪平台：29 个（9 个 claw 生态 + 15 个外部框架 + 4 个 CLI 编程代理 + 1 个个人 AI harness）*
*下次更新：2027 年 1 月*
