# 新范式深度研究（Q4-8）：研究计划

**Status:** ✅ 已完成（研究 2026-12-26，commit `24d3617`；2026-12-31 评审通过并双语发布）
**Plan written:** 2026-12-26
**Origin:** 2026-09-08 周报（`docs/reports/weekly/2026-09-08-submodule-weekly.md`，§五）发现的五个跨平台范式信号，于 2026 年 9 月升级为 Q4 研究项。

**[English](emerging-paradigms-research-plan.md)** | 中文

---

## 研究问题（来自 ROADMAP Q4-8）

1. 五个范式中有哪些是持久架构转变、哪些是发布周期噪声？（4 周后复查）
2. session log 与 memory 的实现在数据模型上有何差异——会收敛到共同形态吗？
3. subagent 可观测性与企业治理报告（Q3-3）记录的审批/治理模式是否相关？
4. realtime voice（流式）与 session/memory（持久化）范式相遇时，什么会先坏掉？

## 五个范式

| # | 范式 | 2026-09-08 种子观察 |
|---|---|---|
| P1 | **仅追加 DAG session log** | Reasonix schema-2（fork/rewind 即 heads、投影免重放）。Q4-4 长时运行基准测试的直接基础设施前提 |
| P2 | **Memory 分层管道** | Codex Memory v2（consolidation/read prompts、版本化隔离存储）、IronClaw AfterTurn curation、NanoBot Dream 两阶段。抽取→固化→检索管道正在标准化 |
| P3 | **Subagent 可观测性** | Hermes subagent dock（live tail、通过 parent steer/stop）、IronClaw 后台 receipt spawns + healing sweeps。重心从"能 spawn"转向"能观测、能负责" |
| P4 | **Realtime voice agent** | AgentScope realtime voice agent（DashScope + 本地传输），首个被跟踪的代表性实现 |
| P5 | **本地模型接入成标配** | PraisonAI desktop 打通 Ollama/LM Studio/vLLM，`Agent(llm="local")` 自动发现 |

## 范围裁决

- **跟踪集：** 31 个 Tier-1 平台（Q4 2026 治理评审 + pi 准入之后）。
- **Reasonix 作为历史参考纳入。** 它已在 Q4 评审中退出目录（上游 2026-11-12 归档；submodule 钉在 `4d4700a`，即 2026-09-22 钉选）。其 schema-2 session log 仍是跟踪集里文档化最完整的 DAG 数据模型，因此 session-log 报告以它为参考设计，并标注 **frozen**。
- **证据窗口：** 2026-09-08（种子）→ 2026-12-25（15 周）。ROADMAP 的"4 周复查"到期日为 2026-10-06；09-15/09-22 周报以及 11–12 月各周报即为复查证据。
- **不重新打开：** 治理 §7 的排除类别（可观测性/运维、沙箱基础设施、语音优先消费助手、机器人）。

## 交付成果

| 交付物 | 路径 | 状态 |
|---|---|---|
| P1 mini-report — session logs | `docs/reports/emerging-paradigms-session-logs.md`（[中文](emerging-paradigms-session-logs.zh-CN.md)） | ✅ published |
| P2 mini-report — memory pipelines | `docs/reports/emerging-paradigms-memory-pipelines.md`（[中文](emerging-paradigms-memory-pipelines.zh-CN.md)） | ✅ published |
| P3 mini-report — subagent observability | `docs/reports/emerging-paradigms-subagent-observability.md`（[中文](emerging-paradigms-subagent-observability.zh-CN.md)） | ✅ published |
| P4 mini-report — realtime voice | `docs/reports/emerging-paradigms-realtime-voice.md`（[中文](emerging-paradigms-realtime-voice.zh-CN.md)） | ✅ published |
| P5 mini-report — local models | `docs/reports/emerging-paradigms-local-models.md`（[中文](emerging-paradigms-local-models.zh-CN.md)） | ✅ published |
| 跨范式综合 + Q4-4 输入分析 | `docs/reports/emerging-paradigms-synthesis.md`（[中文](emerging-paradigms-synthesis.zh-CN.md)） | ✅ published |
| 矩阵更新 | `architecture/platform_comparison.md` §Part 5（+ `.zh-CN.md`） | ✅ published |

每份 mini-report 包含：定义、数据模型、平台实现、成熟度评级、持久性裁决、开放问题。

## 方法

**证据层级**（每条论断都标注层级）：

1. **submodule 钉选 commit 处的代码** — 引用文件路径与符号；checkout 钉选为 2026 年 9–12 月（7 个 tracker 项目带 2026-12-25 refs；其余为 submodule 钉选）。
2. **周报**（2026-09-08 → 2026-12-25）— 钉选之间的动态、release 级事实。
3. **月度 per-project 报告 / `docs/LATEST_UPDATES.md`** — 月度叙事。

**成熟度分级**（逐范式、覆盖跟踪集）：

| 级别 | 定义 |
|---|---|
| **L1 — Experimental** | 单一实现；新、beta 或带开关 |
| **L2 — Emerging** | 2+ 平台已落地实现；数据模型各异；可选 |
| **L3 — Consolidating** | ≥2 个独立实现收敛到共同数据模型形态；至少一个平台默认开启 |
| **L4 — Standard** | 多数平台默认开启 |

**持久性裁决：** **Durable**（挺过 4 周复查并在 12 月继续增长）· **Emerging**（存在且增长、尚未定型）· **Fading**（存在但停滞）· **Noise**（未存活）。

## 阶段

- [x] **Phase 0 — 溯源与定界**（2026-12-26）：09-08 种子报告、ROADMAP Q4-8、治理 §7、矩阵结构。
- [x] **Phase 1 — 持久性复查**（2026-12-26）：09-15/09-22 报告 + 11–12 月各期 digest。
- [x] **Phase 2 — 逐范式 mini-report**（2026-12-26）：`emerging-paradigms-{session-logs,memory-pipelines,subagent-observability,realtime-voice,local-models}.md`。
- [x] **Phase 3 — 跨范式综合 + Q4-4 输入**（2026-12-26）：`emerging-paradigms-synthesis.md`。
- [x] **Phase 4 — 矩阵行**（2026-12-26）：`platform_comparison.md` §Part 5 采用矩阵（EN + ZH）；ROADMAP Q4-8 → 已完成（2026-12-31 评审通过）。

**Commits:** `24d3617` + `cf4f824`（2026-12-26）— 研究本体，12 个文件。双语发布（`.zh-CN.md` × 7 + 状态翻转）：2026-12-31。

## 约束与备注

- 7 项目周度 tracker 之外的 submodule worktree 钉在较旧 commit（2026 年 9–10 月）——代码证据按钉选引用；后续动态来自 digest。
- 7 个 tracker 项目有 2026-12-25 的 `origin/*` refs，可直接在 `origin/main` / `origin/master` / `origin/dev` 上核查。
- Reasonix 本地 submodule 按治理 §5.0 钉死在 `4d4700a`；不要前进其 pin。
- `architecture/platform_comparison.zh-CN.md` 部分内容滞后于英文版（12 月审计）；矩阵编辑必须双语同步。
