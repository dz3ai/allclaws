# AllClaws 沙盒化测试方案

本文档说明如何使用 Docker Compose + DeepEval + GitHub Actions 进行自动化 Agent 平台测试。

---

## 🏗️ 架构概览

```
┌─────────────────────────────────────────────────────────────┐
│                    GitHub Actions (CI/CD)                    │
│  - 每周日自动运行                                        │
│  - PR 触发增量测试                                      │
│  - 手动触发完整测试                                      │
└──────────────────────┬──────────────────────────────────────┘
                       │
                       ▼
┌─────────────────────────────────────────────────────────────┐
│                  Docker Compose 沙盒环境                      │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐            │
│  │ openclaw    │  │ zeroclaw    │  │ ironclaw    │            │
│  │ (Node:22)   │  │ (Rust)      │  │ (Rust)      │            │
│  └─────────────┘  └─────────────┘  └─────────────┘            │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐            │
│  │ goclaw      │  │ nanoclaw    │  │ nanobot     │            │
│  │ (Go)        │  │ (Node)      │  │ (Python)    │            │
│  └─────────────┘  └─────────────┘  └─────────────┘            │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐            │
│  │ DeepEval    │  │ Results     │  │ Nginx       │            │
│  │ Runner      │  │ Collector   │  │ Server      │            │
│  └─────────────┘  └─────────────┘  └─────────────┘            │
└─────────────────────────────────────────────────────────────┘
```

---

## 🚀 快速开始

### 1. 本地运行沙盒测试

```bash
cd test_framework

# 启动所有沙盒环境
docker-compose up -d

# 查看运行状态
docker-compose ps

# 运行测试
bash scripts/run_sandboxed_tests.sh

# 清理
docker-compose down
```

### 2. 运行单个平台测试

```bash
# 测试 OpenClaw
docker-compose exec openclaw-sandbox npm test

# 测试 ZeroClaw
docker-compose exec zeroclaw-sandbox cargo test

# 测试 GoClaw
docker-compose exec goclaw-sandbox go test ./...
```

### 3. 运行 DeepEval 评估

```bash
# 评审模型可以是任意 OpenAI 兼容端点上的聊天模型（CI 里是本地代理，见下文「免费额度的 LLM」）
export OPENAI_BASE_URL="https://open.bigmodel.cn/api/paas/v4"
export OPENAI_API_KEY="<你的 key>"
export FREE_LLM_MODEL="glm-4.7-flash"

pip install deepeval openai          # 或用 deepeval-runner 容器
python evals/run_evals.py --out results/evals-manual   # 写 evals.json / evals.md
```

`run_evals.py` 让被测模型回答套件里的四个问题，再让同一模型当评审打分
（Faithfulness / Answer Relevancy / Contextual Recall）。退出码：`0` 全部通过，
`2` 有指标低于阈值（质量问题），`1` 流水线本身跑不通（key、模型 id、端点）。

---

## 📊 GitHub Actions 工作流

### 自动触发

| 事件 | 说明 |
|------|------|
| `push to main` | 运行所有测试 |
| `pull_request` | 运行静态分析和基准测试 |
| `每周日 00:00` | 运行完整沙盒测试 |

### 手动触发

```bash
gh workflow run agent-tests.yml                      # 跑一遍（含 Sandboxed Tests）
gh workflow run agent-tests.yml -f strict=true       # 严格模式：评估低分 / canary 未解出也判失败
```

### 每周的 Sandboxed Tests 实际运行什么

`Sandboxed Tests` 只在**每周日**和**手动触发**时运行（push 只跑静态分析和基准）。它依次运行三组套件，
每组记录自己的结果，最后由「Summary and gate」一步决定任务成败：

| 套件 | 内容 | 是否涉及模型 | 失败条件 |
|------|------|:---:|------|
| 1 · longrun integrity | `scripts/ci_longrun_integrity.sh`：所有 driver 能构造启动参数、5 个任务 spec 校验通过、每个 fixture 在原始状态下自检通过、**每个参考补丁仍能解出任务** | 否 | 任一检查失败 |
| 2 · sandbox runtime tests | `scripts/run_sandbox_runtime_tests.sh`：每个平台沙盒容器里的工具链版本 vs 平台自己的 `go.mod` / `Cargo.toml` / `pyproject.toml` / `engines.node`，Go 平台跑 `go build ./...` | 否 | 出现 error / critical 级发现 |
| 3 · free-LLM suites | `scripts/ci_free_llm.sh`：经本地限流代理访问免费额度的模型 —— 一次探活、DeepEval 评估、一次真实的 longrun canary（aider × gh-issue-001） | **是（免费额度）** | 仅「接线」问题：key/模型 id/端点错误、代理或启动失败 |

关于第 3 组的判定：**评估得分低、canary 任务没解出，属于模型质量信号，只报告不失败**（免费模型会轮换）；
手动触发时勾选 `strict=true` 可以让它们也阻断。没有配置 `FREE_LLM_API_KEY` 时第 3 组整组跳过，任务保持绿色，
并在汇总里明确写出「skipped」。

结果：任务汇总（Summary）里有逐套件的表格和明细；产物 `sandboxed-tests-<run_id>` 包含
`test_framework/results/`（发现、评估、canary 结果）和 `test_framework/benchmark_results/longrun/`。

---

## 🆓 免费额度的 LLM

第 3 组套件不花钱：模型来自**有免费额度的 OpenAI 兼容服务**，默认是智谱 BigModel 的 `glm-4.7-flash`（输入、输出均免费，国内直连）。

### 启用（只需一步）

```bash
gh secret set FREE_LLM_API_KEY --repo dz3ai/allclaws     # 粘贴免费套餐的 API key
```

（或在仓库 Settings → Secrets and variables → Actions 里添加。）

### 默认值与切换服务商

| 配置 | 默认 | 说明 |
|------|------|------|
| Secret `FREE_LLM_API_KEY` | — | 必填；未设置则第 3 组跳过 |
| Variable `FREE_LLM_BASE_URL` | `https://open.bigmodel.cn/api/paas/v4` | 任意 OpenAI 兼容端点（含 `/v1`） |
| Variable `FREE_LLM_MODEL` | `glm-4.7-flash` | 服务商自己的模型 id，原样透传 |
| Variable `FREE_LLM_EMBED_MODEL` | 空 | 预留；当前 DeepEval 4.x 的三项指标都只用 LLM |

默认 key 的领取：[open.bigmodel.cn](https://open.bigmodel.cn) → 控制台 → API Keys → 创建（选**标准模型** API 的密钥类型）。

换服务商只需改两个仓库 Variable，例如 Groq Free 套餐：

```bash
gh variable set FREE_LLM_BASE_URL --body "https://api.groq.com/openai/v1"
gh variable set FREE_LLM_MODEL     --body "openai/gpt-oss-120b"
```

2026-12-06 核实过的情况：GitHub Models 已于 2026-07-30 停服（所有路径只返回 `OK`），不可用；
智谱 `glm-4.7-flash` 输入输出免费、并发上限约 1（代理会串行化并按需等待）；Groq Free 套餐无需绑卡，限额按模型公布
（请求/分钟、请求/天、token/分钟、token/天）；OpenRouter 的 `:free` 模型 20 次/分钟、每天 50 次（累计充值满 $10 后 1000 次/天）；
Pollinations 匿名访问实测约 30 秒一次，跑不了 agent 循环。**免费档的模型会轮换**——探活一步会在模型 id 失效时立刻报错。

### 为什么有一个本地代理

免费额度用 `429 + Retry-After` 限速，而 aider 这类 harness 不会等待 429，也不应该持有真实 key。
所以 harness 只和本机代理（`scripts/free_llm_proxy.py`，`http://…:8787/v1`，哑 key）对话，
代理负责：注入真实 key（只在代理进程内存里，不写日志）、串行化上游请求、按 `Retry-After` 重试 429/5xx。
`deepeval-runner` 容器通过 `host.docker.internal` 访问它。

### 本地运行第 3 组

```bash
cd test_framework
docker compose up -d
FREE_LLM_API_KEY=... bash scripts/ci_free_llm.sh          # 结果写到 results/free_llm/
```

---

## 🧪 测试类型

### 1. 静态分析 (Static Analysis)

检查项目健康度：
- ✅ LICENSE, README, CHANGELOG
- ✅ 构建配置 (package.json, Cargo.toml)
- ✅ CI/CD 配置

### 2. 基准测试 (Benchmarks)

测量平台规模：
- 📁 仓库大小
- 📝 代码行数
- 📦 依赖数量
- 🧪 测试文件数量

### 3. DeepEval 评估

评估 Agent 能力：
- 🎯 Faithfulness (忠实度)
- 📌 Relevancy (相关性)
- 📚 Contextual Recall (上下文召回)

---

## 📁 文件结构

```
test_framework/
├── docker-compose.yml          # 沙盒环境定义
├── evals/                       # DeepEval 评估
│   ├── agent_eval.py           # 评估套件（用例、指标）
│   ├── run_evals.py            # 评估入口：被测模型回答 → 评审打分 → evals.json / evals.md
│   ├── config.yaml             # 早期设计遗留（当前代码不读取）
│   └── requirements.txt        # Python 依赖
├── scripts/
│   ├── ci_longrun_integrity.sh   # 套件 1：longrun 完整性（不涉及模型）
│   ├── run_sandbox_runtime_tests.sh  # 套件 2：沙盒运行时检查（不涉及模型）
│   ├── ci_free_llm.sh            # 套件 3：免费 LLM 探活 / 评估 / canary
│   ├── free_llm_proxy.py         # 限流代理：注入 key、串行化、等待 429
│   ├── ci_job_summary.sh         # 任务汇总 + 判定（gate）
│   └── run_sandboxed_tests.sh    # 本地组合脚本
└── ../.github/workflows/
    └── agent-tests.yml          # GitHub Actions 配置
```

---

## 🔧 配置说明

### Docker Compose 服务

| 服务 | 镜像 | 端口 | 说明 |
|------|------|------|------|
| `*-sandbox` | 语言原生 | - | 各平台测试沙盒 |
| `deepeval-runner` | Python 3.11 | - | 评估执行器 |
| `results-collector` | Nginx | 8080 | 结果服务器 |

### 环境变量

```bash
# 第 3 组套件（免费额度的 LLM）
FREE_LLM_API_KEY=...                      # 仅作为 GitHub Actions secret 使用
FREE_LLM_BASE_URL=https://open.bigmodel.cn/api/paas/v4
FREE_LLM_MODEL=glm-4.7-flash

# 直接运行 evals/run_evals.py 时：任意 OpenAI 兼容端点 + 该端点的 key
OPENAI_BASE_URL=...
OPENAI_API_KEY=...
```

`evals/config.yaml` 里的 `DEEPEVAL_API_KEY` / 固定模型名是早期设计遗留，当前代码不读取它们。

---

## 📈 结果查看

### 本地测试

```bash
# 查看最新结果
cat test_framework/results/latest/results.md
cat test_framework/benchmark_results/latest/benchmark_results.md

# 或通过 Nginx 服务器
http://localhost:8080
```

### CI/CD 结果

1. 进入 GitHub Actions 页面
2. 选择最近的 `agent-tests` 工作流
3. 下载 Artifacts 查看

---

## 🛠️ 故障排除

### 沙盒无法启动

```bash
# 检查日志
docker-compose logs [service-name]

# 重建
docker-compose down
docker-compose up -d --build
```

### DeepEval API 错误

```bash
# 检查 API 密钥
echo $OPENAI_API_KEY

# 测试连接
curl https://api.openai.com/v1/models
```

### Submodule 未初始化

```bash
git submodule update --init --recursive
```

---

## 📚 相关资源

- [DeepEval 文档](https://docs.confident-ai.com/)
- [Docker Compose 文档](https://docs.docker.com/compose/)
- [GitHub Actions 文档](https://docs.github.com/en/actions)
