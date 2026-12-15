# Glossary / 词汇表

Abbreviations and jargon used across the test framework, the longrun benchmark, and the
local model fleet. 本词汇表收录测试框架、longrun 基准与本地模型舰队中使用的缩写与术语。
Terms are English; definitions are bilingual (EN / 中文).

## 1. Testing & benchmarking — 测试与基准

| Term | Expansion | 释义 |
|---|---|---|
| DUT | Device / Driver Under Test | 被测对象。本框架中 = 被测的编码代理 CLI（aider、hermes、goclaw…）；evals 中 = the model under test（被测模型，与 judge 同模型）。 |
| grid | driver × task × repeat matrix | 网格：驱动 × 任务 × 重复次数的全组合。基线 = 7 drivers × 5 tasks × 2 reps = 70 runs。 |
| rep | repeat | 重复次。每个 driver × task 组合跑 `--repeats` 次（rep1、rep2…），用于观察随机性。 |
| baseline | reference run | 基线：用于对比的参考运行（如 `2026-11-22T14-46-42`、本轮 `2026-12-13T21-08-22`）。结果按时间戳目录存于 `benchmark_results/longrun/`。 |
| run dir | timestamped result dir | 运行目录：`benchmark_results/longrun/<timestamp>/`，含 `grid_summary.json`、`report.md` 及每 run 的 `result.json` / `acceptance.log` / stdout。 |
| canary | live smoke run in CI | 活体金丝雀：CI 里单次真实 longrun（aider × gh-issue-001），只报「接线」问题。 |
| smoke | no-LLM wiring check | 冒烟检查：`longrun.smoke`，验证所有 driver 能构建启动规格、任务 spec 合法，不调模型。 |
| probe | service gate script | 探针：`probe_local_model.sh`，5 道门（health / model-id / props / completion / TOOL-CALL），必须 GREEN 才能开跑。TOOL-CALL 是 go/no-go 门。 |
| fixture | frozen task repo copy | 任务夹具：给代理的原始仓库副本（含 issue、README、tests/）。 |
| worktree | git worktree copy | 工作树：runner 为每个 run 复制出的 git worktree，代理在其中改代码；跑完由 acceptance 打分。 |
| acceptance tests | hidden scoring suite | 验收测试：`acceptance/tests/` 下的 pytest，运行结束在 worktree 里执行，决定该 run 的 scored PASS/FAIL。任务内的 `tests/` 是代理可见的复现测试，`acceptance/` 是隐藏评分。 |
| scored pass / FAIL | acceptance verdict | 评分通过与否：进程 exit 0 不代表任务成功，以 acceptance 结果为准（status=pass 只表示驱动正常跑完）。 |
| pass rate | scored-pass fraction | 通过率：scored PASS 的 run 占比。 |
| dry-run | build ProcSpec, no launch | 空跑：只构建并校验 ProcSpec 与 spec/driver 接线，不启动代理、不调 API。 |
| ProcSpec | process specification | 进程启动规格：driver 为一次 run 构建的 argv/env/cwd 描述。 |
| budget ceiling | USD spend cap | 预算上限：`run_grid` 的硬停阈值（当前 $150，见 `longrun/cost.py`）。本地舰队层花费 $0。 |
| spend ledger | budget audit log | 花费台账：`benchmark_results/longrun/spend_ledger.json`，`longrun.cli budget` 查看。 |
| frozen driver | governance-pinned driver | 冻结驱动（治理 §5.0）：上游已归档、版本钉死的驱动（当前：reasonix）。仍参与网格，但每个结果与报告都标注 "(frozen)"。 |
| native camp / text camp | tool-call protocol split | 原生阵营 / 文本阵营：按代理与模型的原生 tool_calls 协议划分。原生阵营直接用结构化函数调用；文本阵营靠提示词模拟工具调用。11 月基线的核心结论之一。 |
| wall seconds | elapsed wall-clock time | 墙钟秒：单个 run 的实际耗时（含超时等待）。 |
| tok in / tok out | tokens in / out | 输入 / 输出 token 数（部分驱动无 usage 输出，按字符数/4 估算，跨驱动不可直接比较）。 |
| turns | agent turn count | 代理轮次数（一次模型调用 = 一轮）。 |
| timeout | per-task time cap | 任务超时：每个 task spec 的 `timeout_minutes`（可用 `--timeout-minutes` 覆盖，1–240）。 |
| DeepEval | LLM-based eval library | DeepEval：LLM 评分的代理能力评估库（weekly CI 的 free-LLM 套件之一）。 |
| judge | scoring model | 评审模型：evals 中给答案打分的模型；本地层里 judge 与被测模型是同一个。 |
| integrity suite | LLM-free CI gate | 完整性套件：weekly CI 套件 1，纯校验（driver 接线、spec、fixture 自检、参考补丁可解），不涉及模型。 |

## 2. Model fleet — 模型舰队

| Term | Expansion | 释义 |
|---|---|---|
| LLM | Large Language Model | 大语言模型。 |
| fleet | local model collection | 舰队：本机（AMD Strix Halo）上由 router 统一服务的一组本地模型。 |
| router | fleet request router | 路由器：`http://192.168.3.26:8000`，按请求里的 model 字段路由（前缀名会 404）；guide 页 `/guide`，目录 `/v1/models`。 |
| catalog | /v1/models listing | 模型目录：列出各模型的 capabilities（chat/tools/vision/embeddings）、context_length、thinking、status（up/deprecated）。 |
| alias | fleet-* router names | 别名：`fleet-fast`（→qwen3-coder-30b）、`fleet-general`（→qwen4-35b-a3b）、`fleet-deep`（→gemma4-26b-a4b）、`fleet-embed`（→qwen3-embed-0.6b）。 |
| pin / re-pin | model id pinning | 钉定：`local_model.env` 的 `LOCAL_MODEL_ID` 决定整个本地层用哪个模型；改它 = 重新钉定（re-pin）。 |
| MoE | Mixture of Experts | 混合专家架构：总参数大、每次推理只激活一小部分专家（如 flint 256 专家激活 6）。 |
| A3B / A2.5B / A4B | ~3B / ~2.5B / ~4B active params | 激活参数量后缀：如 qwen4-35b-a3b = 35B 总参 / ~3B 激活。决定解码速度。 |
| MTP | Multi-Token Prediction | 多 token 预测头（qwen3-coder / qwen4 系列带 MTP，加速解码）。 |
| thinking | reasoning mode | 思考模式：模型先输出 `reasoning_content`（推理轨迹）再给正文；非思考模型（qwen3-coder-30b）直接作答。探测/超时预算要考虑推理耗时。 |
| reasoning effort | low / high / xhigh | 推理强度档位（qwen4-35b-a3b、gemma4 支持）。 |
| ctx / context length | context window | 上下文窗口（token 数），目录里的 `context_length`。 |
| tok/s | tokens per second | 每秒 token 吞吐；分 prefill（预填充，读提示词）与 decode（解码，逐 token 生成）。 |
| QAT | Quantization-Aware Training | 量化感知训练：训练时就模拟量化误差（gemma4-26b-a4b 为 QAT Q4_0）。 |
| bpw | bits per weight | 每权重比特数：量化强度指标（如 ~3.7bpw ≈ Q3 级）。越低越省显存、越可能掉质量。 |
| GGUF | GPT-Generated Unified Format | llama.cpp 生态的模型文件格式。 |
| UD (quant) | Unsloth Dynamic quant | Unsloth 动态量化命名（如 UD-Q3_K_XL：按层分配不同量化强度）。 |
| Q3_K_XL / Q4_0 | GGUF quant formats | GGUF 量化格式名（K-quant 系列 / 4-bit 块量化）。 |
| deprecated / successor | retired model + replacement | 退役 / 继任：目录中 `deprecated:true` 的模型及其 `successor`（如 qwen36-35b-mtp → qwen4-35b-a3b）。 |
| per-model concurrency | 1 request per model | 单模型并发 = 1：共享 iGPU，每个模型同时只服务一个请求；多代理并行只会排队或互相拖慢 37–60%。 |
| OpenAI-compatible | chat/completions convention | OpenAI 兼容接口：`/v1/chat/completions` 等；本地 router 在 LAN 上忽略鉴权（key 填 "none"）。 |
| tool calling | structured function calls | 工具调用：模型输出结构化 `tool_calls` 数组。CLI 代理的命脉，probe 的第 5 道门。 |
| engram | PLE memory table | 记忆表：qwen4-35b-a3b 除 MoE 主干外的大容量参数表（~20.5B）。 |

## 3. Hardware — 硬件

| Term | Expansion | 释义 |
|---|---|---|
| SoC | System on Chip | 片上系统：CPU + GPU + NPU 同一封装（本机为 AMD Strix Halo）。 |
| APU | Accelerated Processing Unit | 加速处理器：带强 iGPU 的 SoC（Strix Halo 即 APU）。 |
| iGPU | integrated GPU | 集成 GPU：与 CPU 共享内存/带宽，舰队所有模型跑在这上面。 |
| Strix Halo | AMD APU codename | 本机平台代号（Ryzen AI Max 系列）。 |
| gfx1151 | AMD GPU ISA target | AMD RDNA 3.5 的 GPU 架构目标名（ROCm/HIP 编译目标）。 |
| ROCm | Radeon Open Compute | AMD 的 GPU 计算栈（对应 NVIDIA 的 CUDA）。 |
| VRAM | video RAM | 显存；APU 上与系统内存共享（统一内存）。 |

## 4. CLI & tooling — 命令行与工具

| Term | Expansion | 释义 |
|---|---|---|
| CLI | Command-Line Interface | 命令行界面；本框架的 driver 都是驱动某个 CLI 编码代理。 |
| TUI | Text User Interface | 文本用户界面（如 nanobot 的 TUI；带 `--message` 时自动跳过）。 |
| CI / CD | Continuous Integration / Delivery (Deployment) | 持续集成 / 持续交付（部署）。weekly 的 Sandboxed Tests 即 CI 作业。 |
| GitHub Actions | CI service | GitHub 的 CI 服务（`.github/workflows`）。 |
| pytest | Python test runner | Python 测试运行器；验收与任务测试都靠它。 |
| jq | JSON processor | 命令行 JSON 处理工具。 |
| venv | virtual environment | Python 虚拟环境（hermes / smolagents / nanobot 驱动各自有 venv，gitignored）。 |
| pnpm | Node package manager | Node 包管理器（openclaw 需 `pnpm install && pnpm build` 一次性构建，约 12 分钟）。 |
| go build -tags sqlite | Go build tag | Go 构建标签：goclaw 二进制必须带 `-tags sqlite`，否则默认构建只支持 postgres。 |
| E2E | End-to-End | 端到端（测试/基准）。 |
| AST | Abstract Syntax Tree | 抽象语法树（legacy-migrate 任务的迁移工具用 AST 扫描）。 |
| CRUD | Create / Read / Update / Delete | 增删改查（feature-crud 任务：实现完整 CRUD 功能）。 |
| JSON / JSON5 / TOML / YAML | data/config formats | 数据与配置格式；各代理配置格式不同（kimi-code/reasonix 用 TOML，openclaw 用 JSON5 等）。 |
| API | Application Programming Interface | 应用程序接口。 |
| bearer / auth | token authentication | Bearer 鉴权；本地 router 在 LAN 上不需要（key="none"）。 |
| stdout / stderr | standard out / error | 标准输出 / 标准错误；每 run 的日志分别存档。 |

## 5. Repo & governance — 仓库与治理

| Term | Expansion | 释义 |
|---|---|---|
| §5.0 | governance clause 5.0 | 治理条款 §5.0：冻结（frozen）驱动机制——上游归档的驱动钉死版本、保留在网格中但全程标注。 |
| FROZEN | pinned driver state | 冻结状态：`DriverBase.frozen = True` 的驱动，结果里带 `"frozen": true`。 |
| driver | agent platform adapter | 驱动：`longrun/drivers/<name>.py`，负责准备 worktree、构建 ProcSpec、启动 CLI 代理、收集 usage 与工件。 |
| task spec | task definition | 任务规格：`tasks/<id>/` 下的 spec（fixture、验收测试、超时、成本上限）。5 个任务：gh-issue-001、refactor-multi、triage-burndown、feature-crud、legacy-migrate。 |
| submodule | git submodule | git 子模块：各 CLI 代理（aider、openclaw…）以子模块形式挂在 `coding-agents/` 下。 |
| tier | model tier env | 模型层环境：`local_model.env`（本地舰队）/ `cloud_model.env`（云端），source 后决定网格用哪组模型。 |

---
*Last updated: 2026-12-14 — generated during the post-fleet-update baseline run (`2026-12-13T21-08-22`).*