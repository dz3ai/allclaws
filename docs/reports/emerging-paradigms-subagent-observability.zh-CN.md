# 新范式深度研究（Q4-8）— P3：Subagent 可观测性

**Report date:** 2026-12-26 · **ROADMAP 项:** Q4-8 · **种子:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五.3
**裁决:** **Durable** · **成熟度:** **L3 — Consolidating**

**[English](emerging-paradigms-subagent-observability.md)** | 中文

> "Subagent 从能 spawn 到可观测 — dock/live tail/steer、后台 receipt spawns、owner 收件箱审批" — 2026-09-08 周报

## 定义

分水岭不再是"能不能 spawn subagent"，而是**能不能观测、能不能负责**：运行中的 subagent 有实时状态和 transcript，parent/用户可以 **steer 或 stop**，结果能挺过重启，生命周期是一台状态机。可观测性包含两半：遥测（snapshot/事件流）和控制（steer/stop/cancel）。

## 实现（代码级）

### Hermes-Agent — subagent dock、生命周期契约、监控器

代码：`hermes-agent` @ `e2f8a07`（2026-09-22 钉选）

- `agent/subagent_lifecycle.py` — 面向插件的公开生命周期 API：交给插件的是**不可变契约**（不是 `AIAgent` 对象），`PUBLIC_CONTRACT_VERSION = 1`，goal/context/result 都有预算上界，终态有保留期，硬中断走专用管道。
- `hermes_cli/cli_subagent_monitor.py` — CLI 侧的 subagent 监控器。
- 桌面端 status stack：`apps/desktop/src/app/chat/composer/status-stack/` — `subagent-section.tsx`、`subagent-controls.tsx`、`subagent-transcript.tsx`、`use-subagent-snapshot.ts`（各自带测试），store 在 `apps/desktop/src/store/subagents.ts`。
- 种子（09-08）：CLI/TUI/Desktop 三端 **subagent dock**，live tail、经 parent steer/stop、完成按组返回。

### IronClaw — 后台 receipt spawns + healing sweeps

代码：`ironclaw` @ `b0b999d96`（2026-09-10 钉选）；2026-09-08 digest（v1.4.0）

- subagent 转后台，spawn 返回 **receipt**，配 **healing sweeps** 自愈；`AfterTurn` 式 turn 生命周期 hook 与持久 receipt（`ironclaw_trace_commons` 的 contribution/notice/trace 记录）。
- Reborn 事件溯源架构在窗口内持续收敛。

### kimi-code — agent-core-v2 scope + 按 agent 分片的事件总线

代码：`coding-agents/kimi-code` @ `4a82a07`（2026-10-18 钉选）

- agent-core-v2 scope 引擎：完成态 subagent scope 走 **LRU 驱逐**；session event bus **按 agent id 分片**；释放的 scope 从 DI 依赖图摘除；swarm 取消不再崩 CLI。
- TUI：`apps/kimi-code` 的 subagent event handler / `subagent-activity-store`（测试：`subagent-event-handler.test.ts`、`subagent-activity-store.test.ts`），swarm 进度批量缓存渲染（09-15 digest）。

### OpenClaw — 挺得过重启的 subagent turn

代码：`openclaw` `origin/main` @ 2026-12-25

- 2026-11-20 digest：subagent/后台 turn 挺过配置编辑；**subagent 结果挺过 Gateway 重启，不重放已消费的结果**；长 turn 中保留仅追加 provider 历史。
- 2026-12-25 digest：coordinator 可以在项目里启动 worker；受信 coordinator 带你的 profile 发送 worker 修订；task desktop 带显式 recheck 控件打开。

### NanoBot — 可观测的 subagent 状态机

代码：`nanobot` @ `74942bd19`（2026-10-18 钉选）· `nanobot/agent/subagent_status.py`、`subagent_sessions.py`

- `SubagentStatus` dataclass — `state: Literal["queued","running","stopping","done","incomplete","error","cancelled","interrupted"]`、phase 检查点、owner、时间戳、用量；"Task observations shared by execution and private child sessions"。
- 2026-12-25 digest：完成的后台 subagent 分支合并回主干（#7604）；同步等待的 subagent 结果未完成时明确标记（#7595）。

### 其他

- **ZeroClaw**（12-12 digest）：前台 delegate 的 tool call 显示在 parent turn 里（#11730）。
- **HiClaw**（09-22 digest）：subagent **模型路由** — declare → team default → hot-apply → L1-only API（#1294），subagent 的配置面升为一等公民。

## 与治理的相关性（Q3-3 研究问题）

Q3-3 报告（`docs/reports/enterprise-governance-analysis.md`）发现**two-excellence gap**：GoClaw、IronClaw、Hermes 的治理是生产级（凭据隔离、HITL 审批、RBAC、身份）；NanoClaw、Nanobot 隔离够用但治理极薄。

15 周的证据显示**可观测性与治理正相关**：

- **治理最强的两家，先做了可观测面。** Hermes（两级 dangerous/hardline + 分阶段写审批）就是 subagent dock 的平台；IronClaw（可组合 gate pipeline）做了 receipt spawns + healing sweeps。这两家的 subagent 工作都在"负责状态"，不在"启动状态"。
- **可观测是审批的前提。** gate 没法让人批准/拒绝一个看不见的东西；09-08 种子里的 owner 收件箱审批，本质就是把 subagent 产物送到 owner 眼前。
- **治理薄的地方，可观测也薄。** NanoBot 的 `SubagentStatus` 是状态枚举加结果合并（未见 steer/stop 面）；NanoClaw 无证据。two-excellence gap 在可观测性维度上同样成立。
- **身份与操舵在合流。** OpenClaw 的"受信 coordinator 带你的 profile 发送 worker 修订"、Hermes 的插件安全生命周期契约，都在管"谁有资格 steer"——可观测性长成了授权。

注意：是相关，不是因果——两者可能都被平台成熟度（同样的平台最老最大）驱动。

## 成熟度：L3 — Consolidating

五个以上平台落地了某种持久/可观测的 subagent 状态（hermes、ironclaw、kimi-code、openclaw、nanobot，另有 ZeroClaw/HiClaw 的面）。共同形态：生命周期状态机 + 逐 child 的 transcript/事件视图 + parent 侧控制（steer/stop/终态结果）。没有跨平台标准。

## 持久性复查

- **09-08** — 种子：Hermes dock/live-tail/steer；IronClaw receipt spawns + healing sweeps。
- **09-15** — kimi-code agent-core-v2 scope LRU 驱逐 + 按 agent id 分片的事件总线；TUI swarm 进度缓存。
- **09-22** — HiClaw subagent 模型路由（declare/team default/hot-apply）。
- **11-20** — OpenClaw subagent turn/结果挺过配置编辑与 Gateway 重启。
- **12-25** — NanoBot subagent 分支 + 未完成结果标记；ZeroClaw delegate 工具调用进 parent turn；OpenClaw coordinator worker。
- **裁决：** 每个月都在变宽；durable。

## 开放问题

- 会出现共享的"subagent snapshot" schema 吗，还是继续各玩各的？
- steer 命令与 session log（P1）怎么互动——steer 会成为日志 entry 吗？
