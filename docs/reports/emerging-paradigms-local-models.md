# Emerging Paradigms Deep-Dive (Q4-8) — P5: Local Model Integration as Default
**[中文](emerging-paradigms-local-models.zh-CN.md)** | English

**Report date:** 2026-12-26 · **ROADMAP item:** Q4-8 · **Seed:** `docs/reports/weekly/2026-09-08-submodule-weekly.md` §五.4
**Verdict:** **Emerging** · **Maturity:** **L2 — Emerging**

> "本地模型接入成标配 — PraisonAI 一周打通三大本地推理 + `llm=\"local\"`" — 2026-09-08 weekly digest

## Definition

Local inference runtimes (Ollama, LM Studio, llama.cpp, vLLM) treated as **first-class providers** — with auto-discovery of a running local server, capability probing (what the model actually supports), and a known-quirks table — rather than "point an OpenAI-compatible base URL at localhost and hope". The seed's claim was "local model integration as default".

## Implementations (code-level)

### PraisonAI — the most complete local runtime resolution layer

Code: `praisonai` @ `1170ac9` (2026-10-17 pin) · `praisonai/src/praisonai-agents/praisonaiagents/local/`

- `local/__init__.py` states the design contract: "Local model runtime resolution: what is running, what it can do, what it gets wrong." It is deliberately **not a transport and not a client** — it "produces data, never behaviour. No chat call, no retry, no request mutation, no process management, no disk writes." It is also a **dependency sink** (stdlib-only imports) so modules that bypass the LLM layer can adopt it.
- `discover.py` — `PROBES`, `probe_endpoint`, `discover()`, `models()`, `probe_table`, probe timeouts and total budget, `LOOPBACK_HOST`.
- `resolve.py` — precedence is explicit and authoritative: `spec > PRAISONAI_LOCAL_BASE_URL > OLLAMA_HOST > OPENAI_BASE_URL/OPENAI_API_BASE (only when local) > probe-table scan`; a named server that does not answer **raises** instead of silently using a different one ("the failure mode this package exists to prevent"); TTL + negative cache (env `PRAISONAI_LOCAL_TTL`, `PRAISONAI_LOCAL_NEG_TTL`); local-host check via ipaddress (loopback/private/link-local/`.localhost`/`.local`).
- `capabilities.py` — `Cap`, `Evidence`, `LocalEngine`, `default_caps`, `parse_ollama_capabilities`, `parse_lm_studio_models`, `parse_llama_cpp_props`, `parse_openai_models` — capability claims carry evidence.
- `quirktable.py` — `NOTES`, `Quirk`, `QuirkNote`, `Severity`, `all_notes`, `note` — "what it silently gets wrong".
- `target.py` (`build_target`, `parse_spec`, `select_model`, `parse_ollama_host`), `embed.py`.

### ZeroClaw — native Ollama provider

Code: `zeroclaw` `origin/master` @ 2026-12-25 · `crates/zeroclaw-providers/src/ollama.rs`, `crates/zeroclaw-config`, `crates/zeroclaw-api/src/model_provider.rs`

- Ollama is a first-class provider in the provider-agnostic list (README: Anthropic, OpenAI, OpenRouter, Ollama, …; `zeroclaw quickstart --model-provider ollama --model qwen2.5:7b`; "omit API key for local providers like ollama").
- Quirk fixes in the window: Ollama tool schemas keep `enum`/`items`/nested shape and `[]any` required fields (2026-11-20 digest); `strip_thinking` honored in the native Ollama provider (#1837, 2026-12-25 digest).

### NanoBot — model presets + Ollama guide

Code: `nanobot` @ `74942bd19` (2026-10-18 pin) · `nanobot/agent/model_presets.py`, `nanobot/config/schema.py`, `docs/guides/self-hosted-ai-agent.md`, `configure-ollama-prompt-cache.md`

- Explicit **model preset** catalog (`ModelPresetConfig`, `resolve_default_preset`, `load_model_preset_catalog`) so a local/self-hosted endpoint is a named selection, not an ad-hoc base URL; Ollama is documented in config schema and a dedicated guide.

### Others (breadth check)

- **AgentScope** and **GoClaw** both carry Ollama provider code (`grep -l ollama` hits ~19 files in agentscope, ~23 in goclaw) — Ollama support is common in the tracked set; the differentiating part is *discovery + capabilities + quirks*, which only PraisonAI ships.
- **NanoClaw** / **Dify**: minimal Ollama presence (2 files each) — configured-provider level only.

## What "as default" means here — and where the field actually is

| Layer | Who ships it |
|---|---|
| Local endpoint as a configured provider | Most of the tracked set (Ollama/llama.cpp/LM Studio/vLLM) — table stakes |
| Auto-discovery of a running local server | **PraisonAI** (`discover()` probe table; `Agent(llm="local")` in the Sept seed) |
| Capability probing with evidence | **PraisonAI** only (parse Ollama / LM Studio / llama.cpp capability responses) |
| Known-quirks table | **PraisonAI** only |
| Native provider with quirk fixes | **ZeroClaw** (`ollama.rs`), **NanoBot** presets, others |

So the *paradigm* is "local as a default target with discovery and capability truth", and only one platform fully implements it; the rest treat local as another provider. The seed's "成为标配" (becoming standard) is true at the provider layer, not at the auto-discovery layer.

## Durability re-check (09-08 → 12-25)

- **09-08** — seed: PraisonAI desktop bridging Ollama/LM Studio/vLLM with `llm="local"` auto-discovery; persistent per-identity spend ledger.
- **10-17** — PraisonAI checkout: `praisonaiagents/local/` package (discovery, resolution precedence, capabilities, quirk table) — the seed's work hardened into a dedicated package.
- **11-20** — GoClaw: Ollama tool schema shape fixes.
- **12-25** — ZeroClaw: `strip_thinking` honored in the native Ollama provider; provider wave continues; NanoBot/AgentScope/GoClaw all carry Ollama code.
- **Verdict:** alive and broader at the provider layer; the deeper "default local" layer still has one implementer.

## Maturity: L2 — Emerging

Ollama support is widespread (L4 on pure provider support if counted separately), but auto-discovery + capability probing + quirk handling is L1–L2 (PraisonAI only). The research question is whether auto-discovery generalizes or stays a PraisonAI differentiator.

## Open questions

- Does local-model discovery matter enough for other platforms to copy `Agent(llm="local")`? (Evidence through 12-25: no.)
- Does the quirk table generalize into a shared capability schema (context window, tool-call support, thinking modes)?
- Ties to memory (P2): local context-window/capability data is exactly what memory compaction/budgeting needs (cf. NanoBot's `configure-ollama-prompt-cache` guide).
