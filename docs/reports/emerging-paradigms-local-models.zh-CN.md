# 新范式深度研究（Q4-8）— P5：本地模型接入成标配

**Report date:** 2026-12-26 · **ROADMAP 项:** Q4-8 · **种子:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五.4
**裁决:** **Emerging** · **成熟度:** **L2 — Emerging**

**[English](emerging-paradigms-local-models.md)** | 中文

> "本地模型接入成标配 — PraisonAI 一周打通三大本地推理 + `llm=\"local\"`" — 2026-09-08 周报

## 定义

把本地推理运行时（Ollama、LM Studio、llama.cpp、vLLM）当**一等 provider**——自动发现本机正在跑的本地服务、探测模型真实能力、维护已知怪癖表——而不是"往 localhost 的 OpenAI 兼容 base URL 一指就行"。种子的说法是"成标配"。

## 实现（代码级）

### PraisonAI — 最完整的本地运行时解析层

代码：`praisonai` @ `1170ac9`（2026-10-17 钉选）· `praisonai/src/praisonai-agents/praisonaiagents/local/`

- `local/__init__.py` 写明设计契约："Local model runtime resolution: what is running, what it can do, what it gets wrong." 它刻意**不做 transport、不做 client**——"produces data, never behaviour. No chat call, no retry, no request mutation, no process management, no disk writes." 它还是**依赖汇**（只 import 标准库和兄弟模块），让绕过 LLM 层的模块也能采用它而不加深那 26 对互相 import 的子包。
- `discover.py` — `PROBES`、`probe_endpoint`、`discover()`、`models()`、`probe_table`、探测超时与总预算、`LOOPBACK_HOST`。
- `resolve.py` — 优先级显式且有权威性：`spec > PRAISONAI_LOCAL_BASE_URL > OLLAMA_HOST > OPENAI_BASE_URL/OPENAI_API_BASE（仅当 local）> probe-table 扫描`；指名的服务不响应就**报错**，绝不悄悄换一个（"the failure mode this package exists to prevent"）；TTL + 负缓存（env `PRAISONAI_LOCAL_TTL`、`PRAISONAI_LOCAL_NEG_TTL`）；用 ipaddress 判本机地址（loopback/私网/link-local/`.localhost`/`.local`）。
- `capabilities.py` — `Cap`、`Evidence`、`LocalEngine`、`default_caps`、`parse_ollama_capabilities`、`parse_lm_studio_models`、`parse_llama_cpp_props`、`parse_openai_models` — 能力声明带证据。
- `quirktable.py` — `NOTES`、`Quirk`、`QuirkNote`、`Severity`、`all_notes`、`note` — "what it silently gets wrong"。
- `target.py`（`build_target`、`parse_spec`、`select_model`、`parse_ollama_host`）、`embed.py`。

### ZeroClaw — 原生 Ollama provider

代码：`zeroclaw` `origin/master` @ 2026-12-25 · `crates/zeroclaw-providers/src/ollama.rs`、`crates/zeroclaw-config`、`crates/zeroclaw-api/src/model_provider.rs`

- Ollama 在 provider 无关列表里是一等成员（README：Anthropic、OpenAI、OpenRouter、Ollama……；`zeroclaw quickstart --model-provider ollama --model qwen2.5:7b`；"本地 provider 如 ollama 可省 API key"）。
- 窗口内的怪癖修复：Ollama tool schema 保留 `enum`/`items`/嵌套形态与 `[]any` required 字段（2026-11-20 digest）；原生 Ollama provider 尊重 `strip_thinking`（#1837，2026-12-25 digest）。

### NanoBot — 模型预设 + Ollama 指南

代码：`nanobot` @ `74942bd19`（2026-10-18 钉选）· `nanobot/agent/model_presets.py`、`nanobot/config/schema.py`、`docs/guides/self-hosted-ai-agent.md`、`configure-ollama-prompt-cache.md`

- 显式**模型预设**目录（`ModelPresetConfig`、`resolve_default_preset`、`load_model_preset_catalog`）——本地/自托管端点是一个有名字的选项，不是随手填的 base URL；Ollama 在 config schema 和专门指南里有文档。

### 其他（广度核查）

- **AgentScope** 与 **GoClaw** 都带 Ollama provider 代码（`grep -l ollama` 分别命中约 19 / 23 个文件）——跟踪集里 Ollama 支持很普遍；有区分度的部分是*发现 + 能力 + 怪癖*，只有 PraisonAI 交付。
- **NanoClaw** / **Dify**：Ollama 痕迹很少（各 2 个文件）——只到配置 provider 层。

## "成标配"到底意味着什么——以及 field 的真实位置

| 层 | 谁在做 |
|---|---|
| 本地端点作为可配置 provider | 跟踪集大多数（Ollama/llama.cpp/LM Studio/vLLM）——及格线 |
| 自动发现正在运行的本地服务 | **PraisonAI**（`discover()` 探测表；种子里的 `Agent(llm="local")`） |
| 带证据的能力探测 | 只有 **PraisonAI**（解析 Ollama / LM Studio / llama.cpp 的能力响应） |
| 已知怪癖表 | 只有 **PraisonAI** |
| 带怪癖修复的原生 provider | **ZeroClaw**（`ollama.rs`）、**NanoBot** 预设，其他 |

所以这个*范式*是"本地作为默认目标，且带发现与能力真相"，而完整实现的只有一家；其余把本地当又一个 provider。种子的"成为标配"在 provider 层成立，在自动发现层还不成立。

## 持久性复查（09-08 → 12-25）

- **09-08** — 种子：PraisonAI desktop 打通 Ollama/LM Studio/vLLM，`llm="local"` 自动发现；持久 per-identity 花费账本。
- **10-17** — PraisonAI checkout：`praisonaiagents/local/` 包（发现、解析优先级、能力、怪癖表）——种子的工作固化成了独立包。
- **11-20** — GoClaw：Ollama tool schema 形态修复。
- **12-25** — ZeroClaw：原生 Ollama provider 尊重 `strip_thinking`；provider wave 继续；NanoBot/AgentScope/GoClaw 都带 Ollama 代码。
- **裁决：** provider 层更宽了；更深的"默认本地"层仍然只有一家。

## 成熟度：L2 — Emerging

纯 provider 支持层面 Ollama 已经普及（单独算可以给 L4），但自动发现 + 能力探测 + 怪癖处理还在 L1–L2（仅 PraisonAI）。要观察的问题是：自动发现会不会被抄走，还是保持为 PraisonAI 的差异点。

## 开放问题

- `Agent(llm="local")` 会被其他平台抄吗？（截至 12-25 的证据：没有。）
- 怪癖表会长成共享的能力 schema 吗（上下文窗口、tool-call 支持、thinking 模式）？
- 与 memory（P2）的联系：本地上下文窗口/能力数据正是 memory 压缩/预算需要的（参见 NanoBot 的 `configure-ollama-prompt-cache` 指南）。
