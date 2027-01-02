# Unified Platform Comparison: All 30 AI Agent Platforms

**[中文](platform_comparison.zh-CN.md)** | English

> Standardized architecture comparison across all 30 Tier-1 platforms tracked by AllClaws — 9 claw ecosystem platforms, 15 external frameworks, 5 CLI coding agents, and 1 personal AI harness platform. Updated January 2027 (counts reconciled to the Q1 2027 governance review and opencode's same-day off-cycle admission: OpenFang archived §5.0, ClawTeam demoted to Tier 2, opencode admitted #32).

---

## Overview

This document provides a standardized, side-by-side architecture comparison of all 29 AI agent platforms tracked by the AllClaws research project. Each platform entry follows a uniform format covering classification, design principles, core architecture, and an architecture diagram (where available).

The 30 platforms divide into four groups:

- **Claw Ecosystem (10):** Platforms originating within or closely associated with the Claw/OpenClaw ecosystem.
- **External Frameworks (16):** Industry-reference frameworks tracked for ecosystem comparison.
- **CLI Coding Agents (5):** AI-powered terminal-based coding assistants (aider, copilot-cli, codex, pi, opencode).
- **Personal AI Harness (1):** Desktop-native personal agent harness (openhuman).

### Key Cross-Cutting Patterns (August 2026)

**Convergence — what all platforms agree on:**
1. Streaming responses are table stakes
2. Multi-LLM provider support is the norm
3. Security sandboxing is essential (containers, WASM, or isolation layers)
4. Cross-session memory/persistence is universal

**Divergence — where the ecosystem is splitting:**
1. **MCP** — Native vs. Adapter vs. Resistant
2. **Deployment** — Local-first vs. Cloud
3. **Use case** — Personal-Force-Multiplier vs. Enterprise-Automation
4. **Architecture** — Single-agent vs. Multi-agent

**The defining trend of 2026:** The fork between personal-force-multiplier and enterprise-automation paradigms.

---

## Taxonomy

### By Field (Use Case)

| Field | Description | Examples |
|-------|-------------|----------|
| **Personal-Force-Multiplier** | Single user or small team; CLI-first; local deployment | OpenClaw, Nanobot, SmolAgents, ZeroClaw, NanoClaw, aider, copilot-cli, codex, openhuman |
| **Enterprise-Automation** | Multi-user; cloud-deployed; governance focus | GoClaw, LangGraph, Swarms, HiClaw, CrewAI |
| **Personal/Enterprise (Hybrid)** | Spans both paradigms | IronClaw |
| **Academic** | Research and education focused | Claw-AI-Lab |

### By MCP Relationship

| Status | Meaning | Examples |
|--------|---------|----------|
| **Native** | Framework built around MCP protocol | Hermes-Agent, AgentScope, OpenWorker, openhuman |
| **Adapter** | MCP supported as integration layer | OpenClaw, GoClaw, IronClaw, ZeroClaw, HiClaw |
| **Resistant** | Explicitly avoids MCP overhead | NanoClaw |
| **None** | No MCP integration | Nanobot |
| **N/A** | Domain-specific; MCP not relevant | Claw-AI-Lab |

---

## Part 1: Claw Ecosystem (9 Platforms)

---

## OpenClaw

**Classification:** TypeScript | ~340K stars | Personal-Force-Multiplier
**Repository:** [github.com/openclaw/openclaw](https://github.com/openclaw/openclaw)
**Status:** Active

### Overview

OpenClaw is the foundational TypeScript CLI application for autonomous AI agents. It supports 37+ messaging channels, an extensive plugin ecosystem, and cross-platform deployment including mobile (iOS/Android). Governance is settled under the OpenClaw Foundation (501(c)(3)); upstream describes OpenAI as "a donor, not an owner".

### Key Principles

- TypeScript (ESM), strict typing, no `any`
- Functional array methods, early returns, `const` over `let`
- Formatting via Oxlint/Oxfmt
- No prototype mutation for class behavior
- Concise files (~700 LOC), extract helpers

### Core Architecture

- **Language:** TypeScript (ESM)
- **Entry Point:** CLI via `src/cli` (+ `openclaw.mjs` bin)
- **Architecture Pattern:** Single-agent with channel/plugin extensions
- **Key Modules:** `src/plugin-sdk` (provider-web-search/fetch and the plugin SDK), `src/infra`, `src/media`, `src/channels` (generic channel pipeline machinery), `src/mcp/` (core MCP module: channel-bridge, tools-serve, plugin-tools MCP client), channel products as extensions (`extensions/telegram`, `extensions/discord`, `extensions/slack`, `extensions/signal`, `extensions/imessage`, `extensions/msteams`, `extensions/matrix`, `extensions/zalo`, …)
- **MCP Status:** Adapter — core `src/mcp/` module (no longer plugin-only)
- **Deployment:** Cross-platform (Mac, Windows, Linux, iOS, Android)
- **LLM Support:** Web provider
- **Memory:** Not specified
- **Database:** Not specified
- **Security:** CLI security, redaction
- **Testing:** Vitest (coverage 70%), e2e, live tests

### Architecture Diagram

```mermaid
graph TD
    A[CLI Entry: src/cli] --> B[Commands: src/commands]
    B --> C[Plugin SDK: src/plugin-sdk]
    B --> D[Infra: src/infra]
    B --> E[Media Pipeline: src/media]
    B --> F[Channel Pipeline: src/channels]
    B --> M[Routing: src/routing]
    B --> P[Core MCP: src/mcp]
    B --> N[Extensions: extensions/*]
    N --> G[Telegram]
    N --> H[Discord]
    N --> I[Slack]
    N --> J[Signal]
    N --> K[iMessage]
    N --> O[MSTeams, Matrix, Zalo, ...]
```

---

## ClawTeam

**Classification:** Python | ~1.5K stars | Personal-Force-Multiplier
**Repository:** [github.com/win4r/ClawTeam-OpenClaw](https://github.com/win4r/ClawTeam-OpenClaw)
**Status:** Demoted to Tier 2 (2027-01-02, Q1 2027 review — governance §5 demotion path)

No substantive upstream commit since v0.3.0+openclaw2 (2026-07-03); November–December 2026 activity was README/Bilibili promotion only. Stale under the 4-month rule, but cited in 10 research reports — `harness-engineering-comparison` names ClawTeam the coordination-engineering reference — so the demotion path applies instead of archival. Submodule, config.json, benchmark, docker-compose, CI-matrix and weekly-tracker entries are removed (tracker 7 → 6 projects). The LangGraph/ClawTeam/GoClaw and CrewAI/ClawTeam aspect comparisons retained in this document are kept as written.

---

## GoClaw

**Classification:** Go 1.26 | ~1.3K stars | Enterprise-Automation
**Repository:** [github.com/nextlevelbuilder/goclaw](https://github.com/nextlevelbuilder/goclaw)
**Status:** Active

### Overview

GoClaw is a multi-agent AI gateway deployed as a single Go binary (~25 MB) with zero runtime dependencies. It orchestrates agent teams, inter-agent delegation, and quality-gated workflows across 20+ LLM providers with full multi-tenant PostgreSQL isolation (an SQLite-only build mode, `-tags sqliteonly`, compiles out the PostgreSQL dependency for lightweight deployments).

### Key Principles

- Agent Teams & Orchestration with shared task boards
- Multi-tenant PostgreSQL with per-user workspaces
- Single binary deployment (~25 MB)
- 5-layer production security defense
- 20+ LLM providers with native Anthropic support

### Core Architecture

- **Language:** Go 1.26
- **Entry Point:** root `main.go` (`cmd/` holds the ~110-file cobra command package)
- **Architecture Pattern:** Multi-agent gateway with lane-based scheduler
- **Key Modules:** gateway (WS + HTTP), agent loop (think-act-observe), providers (Anthropic native, OpenAI-compat, 20+ total), tool registry (fs, exec, web, memory, MCP), store (PostgreSQL; SQLite-only build via `-tags sqliteonly`), channels (Telegram, Discord, Slack, WhatsApp, Feishu, Zalo, Facebook, Bitrix24, Pancake), scheduler (lane-based), skills (SKILL.md + BM25), memory (pgvector)
- **MCP Status:** Adapter — stdio/SSE/streamable-http
- **Deployment:** Binary + Docker (~50 MB Alpine)
- **LLM Support:** 20+ providers
- **Memory:** PostgreSQL + pgvector (hybrid search)
- **Database:** PostgreSQL 15+ (default; optional SQLite-only build mode)
- **Security:** 5-layer defense — rate limiting, prompt injection, SSRF protection, shell deny, AES-256-GCM
- **Testing:** `go test`, integration tests with race detector

### Architecture Diagram

```mermaid
graph TB
    subgraph Clients
        WEB["Web Dashboard"]
        TG["Telegram"]
        DC["Discord"]
        SL["Slack"]
        API["HTTP API"]
    end
    subgraph Gateway["GoClaw Gateway"]
        WS["WebSocket RPC"]
        REST["HTTP Server"]
        CM["Channel Manager"]
        BUS["Message Bus"]
        SCHED["Lane-based Scheduler"]
        ROUTER["Agent Router"]
        LOOP["Agent Loop"]
        TOOLS["Tool Registry"]
        LLM["LLM Providers"]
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

**Classification:** Rust | Rapid growth | Personal/Enterprise (Hybrid)
**Repository:** [github.com/nearai/ironclaw](https://github.com/nearai/ironclaw)
**Status:** Active (Reborn architecture; the December 2026 pin is the upstream main tip of 2026-09-10)

### Overview

IronClaw is a Rust-based secure personal AI assistant that prioritizes data protection and self-expanding capabilities. During 2026 the codebase completed a full engine migration: the v1 monolith and the later engine v2 were both removed in favor of the **Reborn Agent Architecture** — a 60+-crate Cargo workspace organized into 10 crate families (kernel, lanes, loop, substrates, domains, extensions, events, app, product, contracts), with a seven-layer dependency matrix enforced by `ironclaw_architecture_tests`. The `old_engine_v2` tag anchored at the tracked pin marks the retired engine line, not the current design.

### Key Principles

- Security first with defense in depth
- Your data stays yours (local, encrypted, no telemetry)
- Self-expanding capabilities through dynamic tool building
- Reborn crate architecture — layered dependency matrix enforced by architecture tests
- Event-sourced state via the `ironclaw_event_*` crate family

### Core Architecture

- **Language:** Rust (Cargo workspace, 60+ crates in 10 families)
- **Entry Point:** `crates/app/ironclaw_cli/src/main.rs` (workspace default member; the former root `src/` tree no longer exists)
- **Architecture Pattern:** Single-agent on the Reborn architecture (kernel → lanes → loop), event-sourced
- **Key Modules:** kernel/loop crates (agent orchestration), lanes (`ironclaw_wasm` WASM sandbox via wasmtime, `ironclaw_mcp`), substrates (PostgreSQL via deadpool/tokio-postgres; first-class libsql via `ironclaw_libsql_runtime`), extensions (registry/host/manager + Telegram, Slack, web-app packages), events (event sourcing), product crates (webui, OpenAI-compatible endpoint)
- **MCP Status:** Adapter — dedicated MCP lane alongside WASM tools
- **Deployment:** Cross-platform (Mac, Win, Linux)
- **LLM Support:** Multi-provider (NEAR AI, OpenAI-compatible)
- **Memory:** PostgreSQL or libsql with vector + full-text search
- **Database:** PostgreSQL 15+ or libsql (SQLite-compatible)
- **Security:** WASM sandbox with capability-based permissions, credential injection at the host boundary, prompt injection defense, no telemetry
- **Testing:** `cargo test`, integration tests with testcontainers, architecture tests enforcing the crate dependency matrix

### Architecture Diagram

```mermaid
graph TD
    A[CLI Entry: ironclaw_cli] --> B[App Crate]
    B --> C[Kernel]
    C --> D[Agent Loop]
    D --> E[Lanes]
    E --> F[WASM Sandbox: ironclaw_wasm]
    E --> G[MCP Lane: ironclaw_mcp]
    E --> H[Built-in Tools]
    D --> I[Extensions: registry/host/manager]
    I --> I1[Telegram]
    I --> I2[Slack]
    I --> I3[Web App]
    D --> J[Substrates]
    J --> J1[PostgreSQL]
    J --> J2[libsql Runtime]
    C --> K[Event Sourcing: ironclaw_event_*]
    B --> L[Product: WebUI + OpenAI-compat]
```

---

## NanoClaw

**Classification:** TypeScript (Node.js) | Docker Partnership | Personal-Force-Multiplier
**Status:** Active — v2 architecture (v2026.10.0-17, October 2026 pin)

### Overview

NanoClaw is a personal Claude assistant. Since the v2 rewrite (documented in `docs/v1-to-v2-changes.md`), it is no longer "one Node process with one SQLite file and native channel adapters": v2 is a **host that spawns per-session Docker containers**, splits state across a central database plus per-session database pairs, routes messages through an explicit entity model (many-to-many agent↔group mapping with `user_roles` owner/admin), and installs channels as skills. WhatsApp remains the flagship channel (via Baileys), with Discord and Telegram adapters pluggable through the channel registry.

### Key Principles

- Host + per-session container isolation (v2)
- Explicit entity model with role-based access (owner/admin)
- Channels installed as skills via a pluggable registry
- Central + per-session state split
- Claude Agent SDK executing inside containers

### Core Architecture

- **Language:** TypeScript (Node.js)
- **Entry Point:** `src/index.ts`
- **Architecture Pattern:** Host orchestrator spawning per-session containers (v2)
- **Key Modules:** host orchestrator, entity-model router, channel registry (`src/channels/channel-registry.ts`; WhatsApp via Baileys, Discord, Telegram adapters), container runner (`src/container-runner.ts`, Docker driver), Claude Agent SDK runner (`container/agent-runner/`, @anthropic-ai/claude-agent-sdk), central + per-session SQLite (better-sqlite3), task scheduler
- **MCP Status:** Resistant — CLI-first, container-based, direct tool execution preferred
- **Deployment:** macOS (launchctl) + per-session Docker containers
- **LLM Support:** Claude Agent SDK
- **Memory:** Per-session and per-group CLAUDE.md files
- **Database:** SQLite (central + per-session pair)
- **Security:** Per-session container isolation; owner/admin user roles
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TD
    A[Host: src/index.ts] --> B[Entity-Model Router]
    A --> C[Channel Registry]
    C --> C1[WhatsApp: Baileys]
    C --> C2[Discord Adapter]
    C --> C3[Telegram Adapter]
    B --> D[Container Runner: per-session Docker]
    D --> E[Claude Agent SDK in Container]
    E --> F[Per-Session Filesystem + SQLite]
    E --> G[Per-Group Memory: CLAUDE.md]
    A --> H[Central DB: SQLite]
    A --> I[Task Scheduler]
```

---

## Nanobot

**Classification:** Python 3.11+ | ~37K stars | Personal-Force-Multiplier
**Status:** Active

### Overview

Nanobot began as an ultra-lightweight personal AI assistant ("~4,000 LOC core, 99% smaller than OpenClaw") but has grown far beyond that framing: as of the December 2026 pin the `nanobot/agent/` package alone is ~25,000 lines (whole package ~177k), with new `gateway/`, `sdk/`, `bus/`, `audio/`, `apps/`, `tui/` and `webui/` subsystems. Installed via `pip install nanobot-ai`.

### Key Principles

- Started ultra-lightweight (~4,000 LOC core in 2026-05; ~25k LOC in the agent package by December 2026)
- Research-ready with clean, readable code
- Easy one-click deployment
- MCP protocol support
- Multiple LLM providers via LiteLLM

### Core Architecture

- **Language:** Python 3.11+
- **Entry Point:** `nanobot/__main__.py` (CLI via Typer)
- **Architecture Pattern:** Single-agent with subagent support
- **Key Modules:** agent orchestrator, channels (18: Telegram, Discord, Slack, WhatsApp, Feishu, QQ, Email, Matrix, DingTalk, Linear, Mattermost, MoChat, MS Teams, NapCat, Signal, WebSocket, WeCom, Weixin), providers (LiteLLM), skills (ClawHub), session manager, MCP bridge, plus gateway/, sdk/, bus/, audio/, apps/, tui/, webui/ subsystems
- **MCP Status:** None — MCP bridge available but not core
- **Deployment:** Cross-platform (Python + Docker)
- **LLM Support:** Multiple via LiteLLM (Anthropic, OpenAI, DeepSeek, Qwen, Moonshot, etc.)
- **Memory:** Session history with configurable retention
- **Database:** SQLite
- **Security:** Security hardening
- **Testing:** tests/ directory

### Architecture Diagram

```mermaid
graph TB
    A[CLI Entry: __main__.py] --> B[Agent Orchestrator]
    B --> C[Reasoning Engine]
    C --> D[Tool Execution]
    D --> D1[Skills]
    D --> D2[MCP Bridge]
    B --> E[Session Manager]
    B --> F[Cron Scheduler]
    B --> G[Channel Manager]
    G --> G1[Telegram]
    G --> G2[Discord]
    G --> G3[Slack]
    G --> G4[WhatsApp]
    G --> G5[Feishu]
    G --> G9[CLI]
    B --> H[Provider Manager]
    H --> H1[Anthropic]
    H --> H2[OpenAI]
    H --> H3[DeepSeek]
    B --> I[ClawHub Integration]
```

---

## ZeroClaw

**Classification:** Rust | ~29K stars | Personal-Force-Multiplier
**Status:** Active — microkernel transition in progress (v0.8.5-273 at the December 2026 pin; upstream shipping v0.9.x with OIDC/ADR-016 and the zerocode app)

### Overview

ZeroClaw is a Rust-first autonomous agent runtime designed for high performance and efficiency — <5MB RAM, <10ms cold start. Uses trait-driven, modular architecture for pluggable components. Current performance leader in the ecosystem.

### Key Principles

- KISS (Keep It Simple, Stupid)
- YAGNI + DRY + Rule of Three
- SRP + ISP (Single Responsibility + Interface Segregation)
- Fail Fast + Explicit Errors
- Secure by Default + Least Privilege
- Determinism + Reproducibility

### Core Architecture

- **Language:** Rust
- **Entry Point:** `src/main.rs`
- **Architecture Pattern:** Single-agent with trait-based extensions
- **Key Modules:** workspace crates in a **microkernel transition** (implementation migrating from `src/` monolith into publish-capped crates; `src/providers` is now a thin shell), config, agent orchestration, gateway (webhook server), security (policy, pairing, secrets), memory (markdown/sqlite + embeddings), providers (20+ native provider crates + a compatible-models catalog), channels (50+ channel implementations: telegram/matrix/discord/slack/signal/imessage/irc/line/lark/dingtalk/qq/nostr/bluesky/reddit/notion/gmail/amqp, …), tools (shell, file, memory, browser), peripherals (STM32, RPi GPIO), and the newer `apps/`: zerocode (coding agent), zerorelay, tauri (desktop)
- **MCP Status:** Adapter — stdio/SSE
- **Deployment:** Native (Linux, etc.); cross-platform
- **LLM Support:** 20+ native provider crates + compatible-models catalog
- **Memory:** Markdown/SQLite with embeddings and vector merge
- **Database:** SQLite
- **Security:** First-class, internet-adjacent; policy-based
- **Testing:** Rust tests

### Architecture Diagram

*No diagram available in source.*

---

## HiClaw (AgentTeams)

**Classification:** Python (Manager) + Go (K8s Controller) + Shell | Active development | Enterprise-Automation
**Status:** Active — renamed upstream to **AgentTeams** (helm registry `agentteams/`); v1.2.5 + Dashboard v1.3.1 at the December 2026 pin

### Overview

HiClaw is an enterprise-grade multi-agent runtime bringing Kubernetes-style declarative resources to AI agent orchestration, developed upstream under the name **AgentTeams**. Manager-Workers architecture with team templates, a worker template marketplace, and a Nacos-based skill registry. The tracked pin adds an `agentteams-controller` (Kubernetes controller + Helm chart) and a Dashboard; the manager's default runtime is `openclaw`, with QwenPaw (`qwenpaw`) as the recommended local runtime since v1.2.3, alongside hermes/deepseek-harness/openhuman worker harnesses.

### Key Principles

- Kubernetes-style declarative resources (YAML Worker/Team/Human)
- Manager-Workers orchestration pattern
- Enterprise-grade multi-tenant support
- Worker template marketplace + multi-harness workers
- Nacos-based skill discovery

### Core Architecture

- **Language:** Python (manager: `manager/src/agentteams_manager/`) + Go (Kubernetes controller: `agentteams-controller/`) + Shell
- **Entry Point:** `hiclaw` CLI with Docker Compose / Helm
- **Architecture Pattern:** Manager-Workers
- **Key Modules:** Worker/Team/Human YAML resources, Manager runtime (default `openclaw`; optional CoPaw/QwenPaw), Nacos skills registry, worker template marketplace, `agentteams-controller` (K8s controller + Helm chart), Dashboard
- **MCP Status:** Adapter
- **Deployment:** Docker Compose (dev), Helm / Kubernetes (production)
- **LLM Support:** Gateway-managed
- **Memory:** MinIO shared filesystem
- **Database:** Tuwunel (Matrix) state store + MinIO object storage — the bundled stack is Tuwunel + MinIO + Higress gateway + controller; no PostgreSQL in the bundled stack
- **Security:** Gateway credential isolation; multi-tenant workspace isolation
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TB
    A[CLI Entry: hiclaw] --> B[Resource Manager]
    B --> C[Worker Resources: YAML]
    B --> D[Team Resources: YAML]
    B --> E[Human Resources: HITL]
    C --> F[Worker Templates]
    C --> F1[Worker Harnesses: hermes / deepseek / openhuman / qwenpaw]
    D --> G[Team Definitions]
    E --> H[Human Agents]
    B --> I[Manager Runtime: openclaw / QwenPaw]
    I --> J[Nacos Skills Registry]
    I --> K[Tuwunel State Store]
    I --> L[MinIO File Storage]
    B --> M[agentteams-controller: K8s + Helm]
    B --> N[Dashboard]
```

---

## Hermes-Agent

**Classification:** Python | Research-backed | Personal-Force-Multiplier
**Status:** Active

### Overview

Hermes-Agent is a research-backed personal AI agent implementing advanced context management — context compaction, resolved questions tracking, and context separators. AllClaws verification (May 2026) found it delivers on infrastructure but overstates "self-improving" claims.

### Key Principles

- Research-backed prompt engineering
- Context compaction to prevent stale answers
- Resolved questions tracking
- Clear context separators
- Competitor-inspired techniques

### Core Architecture

- **Language:** Python
- **Entry Point:** `hermes` CLI
- **Architecture Pattern:** Single-agent with context management
- **Key Modules:** Context compaction engine, resolved questions tracker, context separator system, prompt engineering layer, conversation manager, tool executor (MCP + custom tools)
- **MCP Status:** Native — MCP integration for tool execution
- **Deployment:** Linux, macOS, cloud
- **LLM Support:** Anthropic, OpenAI, OpenRouter
- **Memory:** Conversation history + file-based persistence
- **Database:** SQLite
- **Security:** Research-backed safety checks
- **Testing:** pytest

### Architecture Diagram

```mermaid
graph TD
    A[CLI Entry: hermes] --> B[Context Manager]
    B --> C[Context Compaction]
    B --> D[Resolved Questions Tracker]
    B --> E[Context Separators]
    A --> F[Prompt Engineering Layer]
    F --> G[Competitor-Inspired Prompts]
    F --> H[Safety Checks]
    A --> I[Conversation Manager]
    I --> J[Session Persistence]
    I --> K[History Management]
    A --> L[Tool Executor]
    L --> M[MCP Servers]
    L --> N[Custom Tools]
    A --> O[Channel Manager]
    O --> P[Telegram]
    O --> Q[Discord]
```

---

## Claw-AI-Lab

**Classification:** Python 3.11+ + Node.js 18+ | Academic | Academic
**Status:** Active

### Overview

Claw-AI-Lab is a lab-native multi-agent research platform for interactive, scalable AI-driven science. Create a full AI research lab from a single prompt with customizable roles and FIFO-based scheduling across three research modes: Explore, Discussion, Reproduce.

### Key Principles

- Lab-native multi-agent research platform
- FIFO-based scheduling for parallel execution
- Human-in-the-loop with intervention capabilities
- Cross-project knowledge sharing
- Three research modes: Explore, Discussion, Reproduce

### Core Architecture

- **Language:** Python 3.11+ (backend), Node.js 18+ (frontend)
- **Entry Point:** `start.sh`
- **Architecture Pattern:** Multi-agent research pipeline (FIFO-scheduled)
- **Key Modules:** multi-agent orchestrator, Claw Code Harness, sandbox executor, knowledge base (Markdown/Obsidian), React web dashboard, LLM provider manager with fallback chain
- **MCP Status:** N/A
- **Deployment:** Cross-platform (Python + Node.js)
- **LLM Support:** Multi-model with fallback chain
- **Memory:** Knowledge base (Markdown/Obsidian)
- **Database:** Project-based storage
- **Security:** HITL gates + sandboxed execution
- **Testing:** End-to-end pipeline testing

### Architecture Diagram

```mermaid
graph TB
    A[start.sh Entry] --> B[Backend Python]
    A --> C[Frontend Node.js]
    B --> D[Multi-Agent Orchestrator]
    D --> E[Claw Code Harness]
    D --> F[Sandbox Executor]
    D --> G[Knowledge Base]
    D --> H[LLM Provider Manager]
    E --> I[Local Codebases]
    F --> L[Experiment Runner]
    C --> M[Web Dashboard]
    M --> N[Event Stream]
    M --> P[Artifact Inspector]
    M --> Q[Rollback & Resume]
    H --> R[Primary Model]
    H --> S[Coding Model]
    H --> T[Image Model]
    H --> U[Fallback Chain]
```

---

## Part 2: External Frameworks (15 Platforms)

---

## SmolAgents

**Classification:** Python | ~26.7K stars | Personal-Force-Multiplier
**Repository:** [github.com/huggingface/smolagents](https://github.com/huggingface/smolagents)
**Status:** Active

### Overview

Hugging Face's ultra-lightweight AI agent library (~1,000 LOC core). Its defining characteristic is the code-first paradigm — agents express actions as executable Python code rather than abstract tool calls. Demonstrates how minimal an agent framework can be.

### Key Principles

- Minimal core (~1,000 lines)
- Code-first paradigm — agents write and execute Python
- Zero-to-hero simplicity
- Hugging Face ecosystem integration
- E2B sandbox execution

### Core Architecture

- **Language:** Python
- **Entry Point:** Library import (`from smolagents import CodeAgent`)
- **Architecture Pattern:** Single-agent (code generation)
- **Key Modules:** CodeAgent, HfApiModel, sandboxed tool execution, memory system
- **MCP Status:** N/A
- **Deployment:** Hybrid
- **LLM Support:** Hugging Face inference API (free tier)
- **Memory:** Conversation context and results tracking
- **Database:** Not specified
- **Security:** E2B sandbox
- **Testing:** Not specified

### Claw Ecosystem Comparison

| Aspect | SmolAgents | Nanobot | NanoClaw |
|--------|------------|---------|----------|
| **Core LOC** | ~1,000 | ~4,000 | ~10,600 |
| **Paradigm** | Code generation | Tool calling | Container-first |
| **Sandbox** | E2B | Native | Docker |
| **Ecosystem** | Hugging Face Hub | Custom | Custom |

---

## LangGraph

**Classification:** Python, TypeScript | Enterprise adoption | Enterprise-Automation
**Repository:** [github.com/langchain-ai/langgraph](https://github.com/langchain-ai/langgraph)
**Status:** Active

### Overview

Graph-based orchestration framework for stateful, multi-agent AI applications. Built on LangChain, it models AI workflows as directed graphs with checkpointing for persistence. Enterprise leader via LangChain ecosystem.

### Key Principles

- Graph-based workflows
- Stateful execution with checkpointing
- Human-in-the-loop patterns
- Parallel execution support
- Enterprise-ready production patterns

### Core Architecture

- **Language:** Python, TypeScript
- **Entry Point:** Library import
- **Architecture Pattern:** Graph-orchestration
- **Key Modules:** StateGraph (typed state), Nodes (agents/tools), Edges (conditional routing), Checkpointing, Subgraphs
- **MCP Status:** N/A
- **Deployment:** Cloud
- **LLM Support:** Via LangChain ecosystem
- **Memory:** Built-in checkpointing
- **Database:** Not specified
- **Security:** Not specified
- **Testing:** Not specified

### Claw Ecosystem Comparison

| Aspect | LangGraph | ClawTeam | GoClaw |
|--------|-----------|----------|--------|
| **Orchestration** | Graph-based | Leader-worker | Team-based |
| **State** | Checkpointed | Git worktrees | PostgreSQL |
| **Type Safety** | Typed state | Untyped | Go types |

---

## CrewAI

**Classification:** Python | Active development | Enterprise-Automation
**Repository:** [github.com/crewaiinc/crewai](https://github.com/crewaiinc/crewai)
**Status:** Active

### Overview

Python framework for orchestrating role-playing autonomous AI agents. Each agent has a defined role, goal, and backstory. Pioneered the role-based approach to multi-agent systems.

### Key Principles

- Role-based agents (role, goal, backstory)
- Automatic task delegation
- Sequential/parallel workflows
- External tool usage
- Human-in-the-loop approval

### Core Architecture

- **Language:** Python
- **Entry Point:** Library import (`from crewai import Agent, Task, Crew`)
- **Architecture Pattern:** Multi-agent (Role-based)
- **Key Modules:** Agent (role-based entity), Task (work unit), Crew (agent collection), Process (sequential/parallel/hierarchical)
- **MCP Status:** N/A
- **Deployment:** Hybrid
- **LLM Support:** Not specified
- **Memory:** In-memory state
- **Database:** Not specified
- **Security:** HITL approval gates
- **Testing:** Not specified

### Claw Ecosystem Comparison

| Aspect | CrewAI | ClawTeam |
|--------|--------|----------|
| **Coordination** | Role-based stories | Leader-worker |
| **State** | In-memory | Git worktrees |
| **Communication** | Direct messages | Inbox system |
| **Isolation** | Process-level | Filesystem (worktrees) |

---

## Swarms

**Classification:** Python | ~5K stars | Enterprise-Automation
**Repository:** [github.com/kyegomez/swarms](https://github.com/kyegomez/swarms)
**Status:** Active

### Overview

Enterprise-grade, production-ready multi-agent orchestration framework. Focuses on scalability and reliability for large-scale deployments. Describes itself as "the most reliable, scalable, and flexible multi-agent orchestration framework."

### Key Principles

- Enterprise-grade reliability
- Large-scale agent deployments
- Async sub-agents (v10+)
- SkillOrchestra for capabilities
- "Agentic economy" vision

### Core Architecture

- **Language:** Python
- **Entry Point:** Library import
- **Architecture Pattern:** Multi-agent (Async orchestration)
- **Key Modules:** Swarm (agent collection), Orchestrator (lifecycle), Skills (reusable capabilities), Tools (external integrations)
- **MCP Status:** N/A
- **Deployment:** Cloud
- **LLM Support:** Not specified
- **Memory:** Not specified
- **Database:** Not specified
- **Security:** Not specified
- **Testing:** Not specified

### Claw Ecosystem Comparison

| Aspect | Swarms | GoClaw | HiClaw |
|--------|--------|--------|--------|
| **Target** | Enterprise orchestration | Multi-agent gateway | Multi-agent runtime |
| **Language** | Python | Go | Go + Shell |
| **Architecture** | Async skills | Lane-based scheduler | Manager-workers |

---

## OpenAgents

**Classification:** TypeScript | Active development | Enterprise-Automation
**Repository:** [github.com/openagents-org/openagents](https://github.com/openagents-org/openagents)
**Status:** Active

### Overview

TypeScript-based framework for distributed AI agent networks. Philosophy: "Your agents are everywhere" — agents across distributed infrastructure handle databases, marketing, and user replies. Demonstrates TypeScript as a first-class agent framework language.

### Key Principles

- Distributed agents on different servers
- TypeScript-first implementation
- Cloud-native design
- Multi-location deployment

### Core Architecture

- **Language:** TypeScript
- **Entry Point:** Library import
- **Architecture Pattern:** Multi-agent (Distributed network)
- **Key Modules:** Agent workspace, network coordination, cloud integration
- **MCP Status:** N/A
- **Deployment:** Cloud (distributed)
- **LLM Support:** Not specified
- **Memory:** Not specified
- **Database:** Not specified
- **Security:** Not specified
- **Testing:** Not specified

---

**Status:** Archived upstream (verified 2027-01-02) — removed from the catalog at the Q1 2027 review (governance §5.0). Matrix entries are removed; see the historical appendix.

---

## kimi-code

**Classification:** TypeScript | ~1.4K stars | Personal-Force-Multiplier
**Repository:** [github.com/MoonshotAI/kimi-code](https://github.com/MoonshotAI/kimi-code)
**Status:** Active

### Overview

MoonshotAI's next-generation agent framework built as a monorepo with plugin architecture and MCP support. Provides extensible tooling and agent orchestration capabilities for building custom AI agents.

### Key Principles

- Monorepo architecture for cohesive development
- Plugin architecture for extensibility
- MCP (Model Context Protocol) support
- MIT open source license

### Core Architecture

- **Language:** TypeScript
- **Entry Point:** Library/CLI
- **Architecture Pattern:** Plugin-based agent framework (monorepo)
- **Key Modules:** Agent core, plugin registry, MCP integration, tool system
- **MCP Status:** Adapter — MCP support via plugin architecture
- **Deployment:** Cross-platform
- **LLM Support:** MoonshotAI (Kimi)
- **Memory:** Not specified
- **Database:** Not specified
- **Security:** Not specified
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TD
    A[Entry Point] --> B[Agent Core]
    B --> C[Plugin Registry]
    C --> C1[Plugin A]
    C --> C2[Plugin B]
    C --> C3[Plugin N]
    B --> D[MCP Integration]
    B --> E[Tool System]
    B --> F[LLM Provider]
```

---

## AgentScope

**Classification:** Python 3.11+ | ~25.8K stars | Personal/Enterprise (Hybrid)
**Repository:** [github.com/agentscope-ai/agentscope](https://github.com/agentscope-ai/agentscope)
**Status:** Active

### Overview

Alibaba's production-ready multi-agent framework with event-driven streaming, native MCP support, fine-grained permission control, and multi-tenant FastAPI serving. Designed to leverage rising model capability with minimal orchestration overhead.

### Key Principles

- Event-driven streaming architecture
- Minimal orchestration — leverage model reasoning, don't constrain it
- Multi-tenancy & multi-session isolation
- Fine-grained permission system for tool/resource control
- Extensible middleware composable into the agent loop

### Core Architecture

- **Language:** Python 3.11+
- **Entry Point:** Library import (`from agentscope.agent import Agent`) or FastAPI service
- **Architecture Pattern:** Multi-agent (event-driven, streaming)
- **Key Modules:** Agent (ReAct loop), Model (11 provider packages: DashScope, OpenAI chat/response, Anthropic, DeepSeek, Gemini, MiniMax, Moonshot, Ollama, Volcengine, xAI), Tool/Toolkit (built-in + MCP), Workspace (6 sandbox backends: local, Docker, E2B, Kubernetes, Bubblewrap, Apple Containers; plus Daytona), Permission engine, Event bus, Middleware (tracing, long-term memory mem0, model router, RAG, budget, TTS), App (FastAPI service with storage/sessions/teams); newer top-level modules: classifier, console, credential, asr, realtime, tui, sop, skill, rag, pipeline, embedding
- **MCP Status:** Native — built-in MCP client (stdio + HTTP/SSE/streamable)
- **Deployment:** Hybrid — local library + FastAPI production service
- **LLM Support:** DashScope (Qwen), OpenAI, Anthropic, DeepSeek, Gemini, MiniMax, Moonshot, Ollama, Volcengine, xAI
- **Memory:** In-conversation state + long-term memory via mem0 middleware
- **Database:** Redis (optional, for service storage); in-memory otherwise
- **Security:** Permission engine (bypass/ask modes, rule-based), workspace sandboxes (local/Docker/E2B/K8s/Bubblewrap/Apple Containers)
- **Testing:** ~122,500 lines of tests across 200+ files (December 2026 count; up from ~42,800 in the August note)

### Architecture Diagram

```mermaid
graph TB
    A[Library Import / FastAPI Entry] --> B[Agent ReAct Loop]
    B --> C[Event Bus]
    C --> D[Model Providers]
    C --> E[Tool Execution]
    E --> E1[Built-in Tools]
    E --> E2[MCP Servers]
    E --> E3[Workspace Sandbox]
    E3 --> E3a[Local]
    E3 --> E3b[Docker]
    E3 --> E3c[E2B]
    B --> F[Permission Engine]
    B --> G[Middleware Stack]
    G --> G1[OpenTelemetry]
    G --> G2[Long-term Memory mem0]
    G --> G3[Budget Control]
    G --> G4[TTS]
    B --> H[Storage]
    H --> H1[Redis]
    H --> H2[In-memory]
```

### Claw Ecosystem Comparison

| Aspect | AgentScope | LangGraph | AutoGen |
|--------|-----------|-----------|---------|
| **Architecture** | Event-driven streaming | Graph-orchestration | Conversational messages |
| **MCP** | Native | N/A | N/A |
| **Sandbox** | Local/Docker/E2B | Not specified | Docker |
| **Multi-tenancy** | Built-in (FastAPI + Redis) | Not specified | Not specified |
| **LLM Providers** | 11 | Via LangChain | Various |

*AutoGen was archived upstream in October 2026 and removed from the catalog (historical appendix); this comparison is retained as written.*

---

## eliza

**Classification:** TypeScript | ~18.7K stars | Apache-2.0 | Personal/Enterprise
**Repository:** [github.com/elizaOS/eliza](https://github.com/elizaOS/eliza)
**Version:** v2.0.4
**Status:** Active (5 commits/day)

### Overview

eliza is a monorepo "agentic operating system" built in TypeScript. It packages 27 sub-packages (agent, core, app, cli, plugins, …) into a plugin-first agent OS. Ships connectors for social, crypto, and messaging channels (Discord, Telegram, Slack) and supports multi-platform deployment. Everything in eliza is a plugin — from channels to model providers to character definitions. (An earlier version of this entry listed `os` and `lifeops` as packages; the December 2026 audit found they are runtime modules inside `core`/`app` — e.g. `core/src/lifeops-passive-connectors.ts` — not standalone packages.)

### Key Principles

- Plugin-first architecture — channels, providers, and characters are all plugins
- Monorepo "agentic OS" with 27 cohesive packages
- TypeScript throughout (agent, core, app, cli, plugins)
- Multi-platform deployment with social/crypto/messaging connectors
- Character-driven agent definitions

### Core Architecture

- **Language:** TypeScript
- **Entry Point:** Monorepo package (agent/core/os entry points)
- **Architecture Pattern:** Plugin-based agent operating system (monorepo)
- **Key Modules:** agent, core (incl. lifeops passive connectors), app, cli, plugins (27 packages); channel plugins (Discord, Telegram, Slack); model provider plugins; character definition plugins
- **MCP Status:** Adapter — via plugin integration
- **Deployment:** Multi-platform (cross-platform)
- **LLM Support:** Multi-provider via plugins
- **Memory:** Plugin-based memory (not specified in detail)
- **Database:** Not specified
- **Security:** Not specified
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TB
    A[Monorepo Entry] --> B[core]
    A --> C[agent]
    A --> D[app]
    A --> E[cli]
    A --> F[plugins]
    F --> F1[Channel Plugins]
    F1 --> F1a[Discord]
    F1 --> F1b[Telegram]
    F1 --> F1c[Slack]
    F --> F2[Model Provider Plugins]
    F --> F3[Character Definition Plugins]
    C --> G[Agent Loop]
    G --> H[Plugin Registry]
    H --> F
```

---

## agent-zero

**Classification:** Python | ~18.3K stars | Custom non-standard license | Personal
**Repository:** [github.com/agent0ai/agent-zero](https://github.com/agent0ai/agent-zero)
**Version:** v2.14 (tag-exact at the December 2026 pin)
**Status:** Active (upstream main at v2.16)

### Overview

agent-zero is a single-agent autonomous framework with a deliberately flat architecture. A single `agent.py` entry point orchestrates a general-purpose autonomous assistant, complemented by a web UI (`run_ui.py`). Tool execution is Docker-isolated, and the agent learns across sessions via memory-based persistence.

### Key Principles

- Minimal footprint — single `agent.py` entry point
- Flat architecture (no deep package nesting)
- Docker-isolated tool execution
- Memory-based learning across sessions
- General-purpose autonomous assistant with web UI

### Core Architecture

- **Language:** Python
- **Entry Point:** `agent.py` (or `run_ui.py` for web UI)
- **Architecture Pattern:** Single-agent autonomous loop
- **Key Modules:** agent.py, models.py, prompts/, plugins/, extensions/, knowledge/, run_ui.py; newer top-level dirs: `agents/` (persona agents: agent0/default/developer/hacker/researcher/tiny-local), `skills/`, `tools/`, `api/`, `helpers/`, `lib/`, `security-review/`, `webui/`
- **MCP Status:** N/A
- **Deployment:** Local + Docker (for tool execution isolation)
- **LLM Support:** Multi-provider
- **Memory:** Cross-session memory-based learning
- **Database:** Not specified
- **Security:** Docker tool-execution isolation
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TD
    A[Entry: agent.py / run_ui.py] --> B[Agent Loop]
    B --> C[Reasoning Engine]
    B --> D[Tool Execution]
    D --> D1[Docker Isolation]
    B --> E[Memory Layer]
    E --> E1[Cross-session Memory]
    B --> F[Knowledge Base: knowledge/]
    B --> G[Plugins: plugins/]
    B --> H[Extensions: extensions/]
    A --> I[Web UI: run_ui.py]
```

---

## praisonai

**Classification:** Python | ~8.4K stars | MIT | Enterprise/Personal
**Repository:** [github.com/MervinPraison/PraisonAI](https://github.com/MervinPraison/PraisonAI)
**Version:** v4.7.15 (December 2026 pin; upstream v4.9.0)
**Status:** Extremely active (daily releases)

### Overview

PraisonAI is a multi-agent "AI Workforce" framework built as **nine packages in three tiers** (per `ARCHITECTURE.md`): the `praisonaiagents` core, seven tier-2 capability packages (`praisonai-mcp` MCP server host with auth and capability adapters, `praisonai-sandbox` Docker/E2B/Modal/Sandlock sandboxes, `praisonai-deploy`, `praisonai-bot`, `praisonai-train`, `praisonai-browser`, `praisonai-desktop`), and the `praisonai` wrapper. `src/` additionally ships desktop, mobile, TypeScript and Rust packages (13 packages total). It ships built-in memory and RAG, supports 100+ LLMs, and positions itself as "self-improving" (this claim warrants independent verification). A direct competitor to CrewAI, AutoGen, and LangGraph for enterprise multi-agent orchestration.

### Key Principles

- Multi-agent "AI Workforce" orchestration
- Nine packages in three tiers (core → capability packages → wrapper)
- Built-in memory + RAG across agents
- 100+ LLM provider support
- Cross-language SDKs (Python, TypeScript, Rust)
- Self-described "self-improving" capability (needs verification)

### Core Architecture

- **Language:** Python (+ TypeScript and Rust SDKs)
- **Entry Point:** Library import / CLI
- **Architecture Pattern:** Multi-agent orchestration (three-tier, nine-package model)
- **Key Modules:** `praisonaiagents` core (orchestration, memory subsystem, RAG pipeline, LLM provider abstraction), tier-2: `praisonai-mcp` (MCP server host, auth, capability adapters), `praisonai-sandbox` (Docker/E2B/Modal/Sandlock), `praisonai-deploy`, `praisonai-bot`, `praisonai-train`, `praisonai-browser`, `praisonai-desktop`; wrapper `praisonai`; plus desktop/mobile/Rust/TS packages
- **MCP Status:** Adapter — `praisonai-mcp` provides MCP server hosting
- **Deployment:** Hybrid (local + cloud)
- **LLM Support:** 100+ providers
- **Memory:** Built-in (cross-agent)
- **Database:** RAG-backed vector store
- **Security:** Sandbox tiers via praisonai-sandbox
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TB
    A[Entry: CLI / Library] --> B[Multi-agent Orchestrator]
    B --> C[Agent Workforce]
    B --> D[Memory Subsystem]
    B --> E[RAG Pipeline]
    B --> F[LLM Provider Abstraction]
    F --> F1[100+ Providers]
    B --> G[SDK Layer]
    G --> G1[Python SDK]
    G --> G2[TypeScript SDK]
    G --> G3[Rust SDK]
    D --> H[Vector Store]
```

---

## rocketride-server

**Classification:** Python/C++ | ~5.0K stars | MIT | Enterprise
**Repository:** [github.com/rocketride-org/rocketride-server](https://github.com/rocketride-org/rocketride-server)
**Version:** client-mcp v1.5.0 (monorepo 3.5.0; December 2026 pin)
**Status:** Active (updated today)

### Overview

rocketride-server is a high-performance AI pipeline engine with a C++ core and 150+ Python-extensible node packages. It is the only tracked platform with a native C++ execution engine. Pipelines are composed as node graphs rather than conversations. Ships with 20+ model-provider nodes, 10 storage nodes (vector/graph databases), a VS Code extension, TypeScript/Python SDKs, and Docker deployment.

### Key Principles

- C++ performance core with Python extensibility
- Node-based pipeline composition (node graph, not conversation)
- 150+ Python-extensible node packages
- Broad provider/storage support (20+ model-provider nodes, 10 storage nodes)
- First-class tooling — VS Code extension + multi-language SDKs

### Core Architecture

- **Language:** C++ core (CMake + vcpkg) + Python extensibility layer
- **Entry Point:** Server / SDK (TypeScript/Python)
- **Architecture Pattern:** Node-graph pipeline engine
- **Key Modules:** C++ execution core (`packages/server`, CMakeLists), 150+ Python node packages (`nodes/src/nodes/`: 21 `llm_*` provider nodes, 10 `db_*`/`graph_*` storage nodes), VS Code extension (`apps/vscode`), TypeScript SDK (`packages/client-typescript`), Python SDK (`packages/client-python`), MCP client (`packages/client-mcp` v1.5.0)
- **MCP Status:** Adapter — MCP client support (client-mcp v1.5.0)
- **Deployment:** Docker + server
- **LLM Support:** 13+ providers
- **Memory:** Vector-store backed (8+ supported)
- **Database:** 8+ vector databases
- **Security:** Docker isolation
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TB
    A[Server Entry / SDK] --> B[C++ Execution Core]
    B --> C[Node Graph Engine]
    C --> D[150+ Python-extensible Nodes]
    B --> E[Model Providers]
    E --> E1[13+ Providers]
    B --> F[Vector Databases]
    F --> F1[8+ Vector DBs]
    A --> G[Tooling]
    G --> G1[VS Code Extension]
    G --> G2[TypeScript SDK]
    G --> G3[Python SDK]
    A --> H[Docker Deployment]
```

---

---

## OpenWorker

**Classification:** Python / Rust / TypeScript | ~12K stars | Desktop-Native-Agent
**Repository:** [github.com/andrewyng/openworker](https://github.com/andrewyng/openworker)
**Status:** Active (v0.3.4 at the December 2026 pin)

### Overview

Andrew Ng's desktop-native agent coworker built on aisuite. Combines a Python agent engine with a React/Tauri desktop UI and a Rust speech-to-text sidecar, and since v0.3.x also runs as a **headless runtime and CLI** (`openworker up` / `openworker run`). Features approval-gated actions for all consequential operations (writes, sends, shell commands) and native MCP tool integration with per-tool control.

### Key Principles

- aisuite foundation (unified chat-completions API across LLM providers)
- Approval-gated actions (human-in-the-loop for consequential operations)
- MCP native (any MCP-compatible tool plugs in)
- BYO model (OpenAI, Anthropic, GLM, DeepSeek, Kimi, Qwen, Ollama)
- Context compaction (OPE-27: pure module + engine hook + failure policy + persistence)
- Desktop UI **and** headless runtime/CLI deployment modes

### Core Architecture

- **Language:** Python (engine), Rust (STT), TypeScript (GUI)
- **Entry Point:** Desktop application, or headless runtime + CLI
- **Architecture Pattern:** Single-agent, human-in-the-loop
- **Key Modules:** `coworker/` (agent engine, model providers, connectors, MCP client, memory, automations; newer subsystems: `headless/`, `automation/`, `teams/`, `server/` local agent server, `remote/`, `tui/`, `subscriptions/`, plus reviewer/risk/audit modules), `surfaces/gui/` (React + Tauri desktop app), `stt/` (Rust speech-to-text sidecar)
- **MCP Status:** Native — per-tool control with approval gates
- **Deployment:** Desktop application or headless runtime + CLI
- **LLM Support:** OpenAI, Anthropic, GLM, DeepSeek, Kimi, Qwen, Ollama
- **Memory:** Conversation context with compaction
- **Database:** Not specified
- **Security:** Approval gates for all consequential actions; Slack integration gated by approval/attendance switches

---

## Dify

**Classification:** Python + TypeScript | ~150K stars | Visual-Workflow-Platform
**Repository:** [github.com/langgenius/dify](https://github.com/langgenius/dify)
**Status:** Active (v1.17.1 at the December 2026 pin; upstream v1.21.0)

### Overview

Visual workflow platform for LLM applications. Drag-and-drop workflow nodes define agent behavior without code. Open-core licensing (modified Apache 2.0). The most commercially oriented platform tracked by AllClaws. Infrastructure: PostgreSQL, Redis, Weaviate (vector DB). Since late 2026 the repo also carries an agentic layer beyond the visual workflow: `dify-agent/` (a standalone Pydantic AI service with native capabilities and toolsets) and `dify-agent-runtime/` (a Go runtime with shellctl server, PTY sanitizer and SQLite exit recorder).

### Key Principles

- Visual pipeline (drag-and-drop workflow nodes, not code)
- Open-core licensing (modified Apache 2.0 with multi-tenant and LOGO restrictions)
- Skill packages (configurable upload limits, skills as deployable artifacts)
- Agentic layer: dify-agent (Pydantic AI) + dify-agent-runtime (Go)
- Multi-tenant platform-as-a-service

### Core Architecture

- **Language:** Python (backend, uv since v1.3.0; requires Python ~=3.13), TypeScript (React, pnpm), Go (`dify-agent-runtime/`)
- **Entry Point:** Docker Compose deployment
- **Architecture Pattern:** Visual workflow, platform-as-a-service (+ standalone agent service)
- **Key Modules:** `api/` (backend API, workflow engine, RAG), `web/` (visual workflow builder UI), `docker/` (middleware orchestration), `dify-agent/` (Pydantic AI agent service), `dify-agent-runtime/` (Go runtime: shellctl server, PTY sanitizer, SQLite exit recorder), `sdks/` (nodejs/php clients), `cli/` (Node CLI), `skills/` (difyctl)
- **MCP Status:** N/A
- **Deployment:** Docker Compose (self-hosted) or cloud
- **LLM Support:** OpenAI, Anthropic, GLM, DeepSeek, Qwen, Ollama, and 100+ providers
- **Memory:** Per-conversation session management
- **Database:** PostgreSQL, Redis, Weaviate (vector DB)
- **Security:** Multi-tenant workspace isolation

---

## Qwen-Agent

**Classification:** Python | ~16.9K stars | Model-Coupled-Framework
**Repository:** [github.com/QwenLM/Qwen-Agent](https://github.com/QwenLM/Qwen-Agent)
**Status:** Active

### Overview

Framework for building agents with Alibaba's Qwen models. Model-coupled design — the framework and model are co-designed, unlike model-agnostic frameworks. Includes a built-in web GUI, unlike most frameworks that delegate UI to separate projects.

### Key Principles

- Model-coupled design (optimized for Qwen model family)
- Co-designed framework + model synergy
- Built-in GUI (`qwen_agent/gui/`)
- setup.py packaging (consistent with Alibaba conventions)

### Core Architecture

- **Language:** Python
- **Entry Point:** CLI / library import / Web GUI
- **Architecture Pattern:** Model-coupled framework, single + multi-agent
- **Key Modules:** `qwen_agent/agents/` (ReAct, tool-calling), `qwen_agent/llm/` (Qwen, OpenAI-compatible), `qwen_agent/tools/` (built-in tools + registration), `qwen_agent/memory/` (conversation memory), `qwen_agent/multi_agent_hub.py` (multi-agent coordination)
- **MCP Status:** N/A
- **Deployment:** Hybrid (local + cloud)
- **LLM Support:** Qwen-2.5, Qwen-VL, OpenAI-compatible
- **Memory:** Conversation memory management
- **Database:** Not specified
- **Security:** Not specified

---

## browser-use

**Classification:** Python | ~109.7K stars | Computer-Use (Browser)
**Repository:** [github.com/browser-use/browser-use](https://github.com/browser-use/browser-use)
**Status:** Active (daily commits)
**Admitted:** August 18, 2026 — platform #35 (Tier 1), first computer-use representative, per governance Q4-7 ruling

### Overview

The leading browser-automation agent framework: an AI agent that autonomously interacts with the web via Chromium (CDP), processing DOM state and repeatedly querying an LLM to decide the next action until the task completes. Fills the computer-use category gap identified in the August 2026 coverage audit — the largest untracked paradigm in the ecosystem.

### Key Principles

- Browser-native agent loop (task → navigate → observe DOM → act → repeat)
- Pydantic v2 typed action schemas (robust validation + LLM-call integrity)
- Cloud/production duality — `@sandbox()` decorator promotes local code to managed production agents
- Model-agnostic via the first-party `browser_use/llm/` provider module (ChatBrowserUse, OpenAI, Anthropic, Google, Groq, Mistral, DeepSeek, Cerebras, AWS, Azure, plus LiteLLM as one option)

### Core Architecture

- **Language:** Python 3.11+
- **Entry Point:** library (`from browser_use import Agent`) + `browser-use` CLI
- **Architecture Pattern:** Single-agent computer-use loop (browser actor + controller + DOM service)
- **Key Modules:** `browser_use/agent/` (agent loop, message manager, views), `browser_use/browser/` (Chromium CDP session), `browser_use/controller/` (typed action registry), `browser_use/dom/` (DOM tree extraction + serialization), `browser_use/actor/`, `browser_use/beta/`
- **MCP Status:** Ships as MCP server (`mcp-name: com.browser-use/browser-use`) — browser control exposed as MCP tools for other agents
- **Deployment:** Local (uv/pip) or Browser-Use Cloud (`@sandbox`)
- **LLM Support:** Any LiteLLM provider; ChatBrowserUse recommended
- **Memory:** Task-scoped history; persistent cloud profiles (cookies/auth)
- **Database:** None local; cloud persistence
- **Security:** Sandboxed browser context; optional stealth proxies; profile isolation
- **Testing:** pytest + pre-commit

### Architecture Diagram

```mermaid
graph TD
    A[Task Input] --> B[Agent Loop]
    B --> C[Message Manager]
    B --> D[LLM: any provider]
    D --> E[Action Decision]
    E --> F[Controller: typed action registry]
    F --> G[Browser: Chromium CDP]
    G --> H[DOM Service: tree extraction]
    H --> I[Serialized page state]
    I --> B
    F --> J[ActionResult: structured]
    J --> B
    B --> K[Done / final answer]
```

## Part 3: CLI Coding Agents (5 Platforms)

---

## aider

**Classification:** Python | ~68K stars | Personal-Force-Multiplier
**Repository:** [github.com/paul-gauthier/aider](https://github.com/paul-gauthier/aider)
**Status:** Active (v0.86.3.dev-53 at the December 2026 pin)

### Overview

aider is an AI pair programming tool that works in your terminal, enabling developers to pair-program with LLMs to edit code in local git repositories. The most popular open-source AI coding assistant with ~68K GitHub stars.

### Key Principles

- Git-aware — automatically creates commits with sensible messages
- Multi-model — supports Claude, GPT-4, DeepSeek, and 20+ LLMs
- Code-gen paradigm — AI edits code directly in your repo
- Whole-repo context — map mode for large codebases
- Cost-effective architecture strategies (map, architect modes)

### Core Architecture

- **Language:** Python
- **Entry Point:** `aider` CLI
- **Architecture Pattern:** REPL pair-programming with git integration
- **Key Modules:** LLM client, repo map, git integration, chat session, edit modes (whole, diff, architect)
- **MCP Status:** None
- **Deployment:** Local (pip install)
- **LLM Support:** 20+ providers (Anthropic, OpenAI, OpenRouter, local via ollama)
- **Memory:** Session-based (git history as context)
- **Database:** None (filesystem)
- **Security:** Local-only execution
- **Testing:** pytest

### Architecture Diagram

```mermaid
graph TD
    A[CLI Entry: aider] --> B[LLM Client]
    B --> C[Anthropic]
    B --> D[OpenAI]
    B --> E[Local Models]
    A --> F[Repo Map]
    A --> G[Git Integration]
    A --> H[Chat Session]
    H --> I[Whole Edit Mode]
    H --> J[Diff Edit Mode]
    H --> K[Architect Mode]
    A --> L[Session Memory]
```

---

## copilot-cli

**Classification:** Binary distribution (source not published in-repo) | GitHub-native | Personal-Force-Multiplier
**Repository:** [github.com/github/copilot-cli](https://github.com/github/copilot-cli) (moved from githubnext — link corrected 2026-12-19; the .gitmodules URL was already correct)
**Status:** Active (v1.0.98 at the December 2026 pin)

### Overview

copilot-cli is GitHub's Copilot-powered terminal agent that brings AI assistance directly to the command line. The tracked repository publishes documentation only — `README.md`, `changelog.md` and an `install.sh` bootstrap script (`curl … | bash`); no application source or package manifest is checked in, so module-level claims below describe the documented product rather than auditable code. Extensibility is MCP-first (ships with GitHub's MCP server by default, plus LSP support), and the CLI can expose itself as an **Agent Client Protocol (ACP)** server via `copilot --acp`.

### Key Principles

- GitHub-native — deep integration with GitHub workflows
- MCP-powered extensibility — GitHub's MCP server ships by default; LSP support
- ACP (Agent Client Protocol) server mode (`--acp`) for structured client interactions
- Terminal-first — works natively in shell environments
- GitHub Copilot infrastructure — leverages existing Copilot AI models

### Core Architecture

- **Language:** Binary distribution via `install.sh` (in-repo: README/changelog/install script only)
- **Entry Point:** CLI
- **Architecture Pattern:** Terminal agent with MCP extensibility (+ optional ACP server mode)
- **Key Modules:** Not auditable from the tracked repository (no source); documented surfaces: CLI, MCP server integration, ACP server mode, LSP
- **MCP Status:** Adapter — MCP-powered extensibility is the documented core; ACP is an optional server mode
- **Deployment:** Shell bootstrap script (`curl … | bash`); not npm
- **LLM Support:** GitHub Copilot
- **Memory:** Session-based
- **Database:** None
- **Security:** GitHub auth
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TD
    A[CLI Entry] --> B[MCP Client: GitHub MCP Server]
    B --> C[GitHub Copilot API]
    B --> D[Terminal UI]
    A --> E[ACP Server Mode: --acp]
    A --> F[GitHub Integration]
    F --> G[Repo Context]
    F --> H[PR/Issue Context]
```

---

## codex

**Classification:** Rust | ~86.9K stars | Personal-Force-Multiplier
**Repository:** [github.com/openai/codex](https://github.com/openai/codex)
**Status:** Active

### Overview

OpenAI's lightweight coding agent built in Rust (the `codex-rs` Cargo workspace). A terminal-based tool with layered OS sandboxed execution. The README no longer lists specific models; code and config default to the GPT-5 family (gpt-5.x variants), superseding the earlier GPT-4o/o3/o4-mini generation. Designed for fast iteration with minimal dependencies. Licensed under Apache-2.0.

### Key Principles

- Sandboxed execution — Landlock/seccomp on Linux (`linux-sandbox`), Seatbelt on macOS, `windows-sandbox-rs` on Windows, plus `execpolicy` and additional sandbox backends (`mxc-sandbox`, `bwrap`)
- Minimal dependencies — single binary, zero runtime overhead
- Fast iteration — optimized for rapid code-edit-test cycles
- Rust-native — performance and memory safety

### Core Architecture

- **Language:** Rust (`codex-rs` workspace, 100+ crates; Bazel build files alongside)
- **Entry Point:** `codex` CLI
- **Architecture Pattern:** CLI → LLM → sandboxed tool-execution loop
- **MCP Status:** Adapter — `codex-rs/codex-mcp` (MCP server) and `codex-rs/rmcp-client` (MCP client)
- **Deployment:** Local (single binary)
- **LLM Support:** GPT-5 family (gpt-5.x variants in code defaults; earlier GPT-4o/o3/o4-mini support retained for compat)
- **Memory:** Session-based
- **Database:** None
- **Security:** Layered OS sandboxing (Landlock/Seatbelt/Windows sandbox + exec policy)
- **Testing:** Not specified

---

## pi

**Classification:** TypeScript (Node.js 22.19+) | ~127.7K stars | MIT | Personal-Force-Multiplier
**Repository:** [github.com/earendil-works/pi](https://github.com/earendil-works/pi)
**Version:** v1.10.0 (tag-exact at the December 2026 admission pin)
**Status:** Active (created 2025-08; pushed daily; v1.10.0 shipped 2026-12-11)

### Overview

Pi is a minimal, self-extensible coding-agent CLI and TUI from Earendil Works (led by Mario Zechner/badlogic, with Armin Ronacher/mitsuhiko as the #2 contributor) — promoted from the harness-ecosystem track on 2026-12-19 after the form check confirmed a product-shaped surface: one-command installer (`pi.dev/install.sh`), interactive TUI (`pi` in any project directory), print/JSON automation modes, RPC control, and a TypeScript SDK. The runtime is the user's own terminal; there is deliberately no in-harness permission system ("boundaries are a deployment concern, not a harness concern") — isolation is externalized to containers or micro-VMs. Extensions, skills, prompt templates, and themes bundle as npm/git "Pi packages"; the agent can author its own extensions (the self-extension paradigm). OpenClaw integrates Pi as a runtime upstream. Notable maintainer policy: new-contributor issues/PRs are auto-closed by default and triaged daily (CONTRIBUTING.md).

### Key Principles

- Self-extension as paradigm — "pi can create extensions; ask it to build one for your use case"
- Minimal extensible core — powerful defaults; sub-agents and plan mode deliberately skipped (build or install a package)
- No in-harness permission system — boundaries externalized (Gondolin micro-VM extension, Docker, OpenShell sandbox patterns)
- Compaction engineering — cache-aware summarization; compaction/branch-summary requests use fresh session IDs and disable prompt-cache writes
- Vendor-neutral telemetry — typed contracts, reference adapter, conformance tests
- Supply-chain hardening — exact-pinned dependencies, reproducible offline builds

### Core Architecture

- **Language:** TypeScript (Node.js 22.19+)
- **Entry Point:** `pi` CLI (interactive TUI default; print/JSON automation modes; RPC server mode)
- **Architecture Pattern:** Coding-agent CLI (self-extensible, TUI product)
- **Key Modules:** npm packages `agent`, `ai`, `coding-agent` (CLI/TUI), `mcp`, `schema`, `durable`, `evals`, `env`, `codemode`, `chord`; hot-reloadable extensions from `~/.pi/agent/extensions/` or `.pi/extensions/`; append-only session entry log with tree branching
- **MCP Status:** Adapter — `packages/mcp` (+ `packages/coding-agent/docs/mcp.md`)
- **Deployment:** Local (installer or npm; no daemon)
- **LLM Support:** Multi-provider (vendor-neutral ai layer)
- **Memory:** Session entry log; tree-branch navigation
- **Database:** None (session files)
- **Security:** No in-harness permissions; containerization patterns documented (Gondolin micro-VM, Docker, OpenShell)
- **Testing:** Faux-provider test suite (no real API calls in CI)

### Admission Notes (2026-12-19)

Admitted as Tier-1 platform #31 (governance §7: form check passed — TUI + coding-agent CLI clear the harness-only bar). Submodule pinned to v1.10.0 at `coding-agents/cli-agents/pi`; benchmark driver deferred until one exists (§9). The harness-lineage section is retained in `agent_harnesses.md`.

---

## OpenCode

**Classification:** Rust + TypeScript | ~238.9K stars | Personal-Force-Multiplier
**Repository:** [github.com/anomalyco/opencode](https://github.com/anomalyco/opencode) (sst/opencode redirects here — org rename, noted 2027-01-02; the same rename pattern that hid OpenHands from the Q4 sweep)
**Version:** v2.7.0 (`0bca64a0`, tag-exact at the January 2027 admission pin)
**Status:** Active (created 2025-04-30; pushed daily; v2.7.0 shipped 2026-12-29; Tier-1 platform #32, admitted off-cycle 2027-01-02, pinned v2.7.0 on `dev`)

### Overview

OpenCode is "the open source AI coding agent" — a provider-agnostic coding agent with a client-server architecture: a TUI and CLI front end over a local server runtime, installable via `@opencode/cli` (npm, brew, pacman, mise, nix, or the opencode.ai install script). Two built-in agents ship out of the box (full-access **build**; read-only **plan**, which denies file edits and asks permission before running bash) plus a **general** subagent for complex searches and multistep tasks (`@general`), and a desktop application is in beta. The repository is a TypeScript application with a second Rust CLI release train running in parallel (`cli-rs-v0.1.0-preview.12`, 2027-01-01) — a Rust rewrite of the CLI is visibly in progress (Rust ~65 MB vs TypeScript ~44 MB of tracked code). Docs at opencode.ai.

### Key Principles

- Client-server architecture — TUI/CLI/desktop surfaces over one local agent server
- Provider-agnostic — works with any LLM provider rather than coupling to one vendor's models
- Config-driven extensibility — MCP servers defined in `opencode.json(c)` (`mcp.servers`) or added via `opencode mcp add`; tools, prompts, and resources surface to the agent (through Code Mode by default)
- Built-in agent modes — full-access build vs read-only plan, switchable with `Tab`; permission prompts before destructive actions in plan mode
- Open source core — MIT-licensed; self-hosted local runtime, no vendor lock-in

### Core Architecture

- **Language:** TypeScript (server/TUI/CLI) with a growing Rust CLI (`cli-rs` preview releases; Rust ~65 MB vs TypeScript ~44 MB of tracked code)
- **Entry Point:** `opencode` CLI/TUI (`opencode mcp add|list|auth` subcommands; desktop app beta)
- **Architecture Pattern:** Coding agent (client-server, provider-agnostic)
- **Key Modules:** Agent server runtime, TUI client, CLI, provider layer, config system (`opencode.json(c)`, schema at opencode.ai/config.json), MCP client integration, desktop app (`packages/desktop`, beta)
- **MCP Status:** Adapter — MCP client for config-defined servers (`mcp.servers` / `opencode mcp add`); local stdio + remote Streamable HTTP transports, OAuth (PKCE, CIMD, DCR) with credentials stored outside project config, protocol-version probing (2026-07-28 revision with legacy fallback), shared cross-directory connections; no documented MCP server mode (evidence: opencode.ai/docs/mcp-servers, the project's own docs)
- **Deployment:** Local (install script `curl … | bash`, npm `@opencode/cli`, brew/pacman/mise/nix; desktop app beta)
- **LLM Support:** Provider-agnostic (multi-provider)
- **Memory:** Session-based
- **Database:** Not specified
- **Security:** Agent permission modes (plan denies edits and prompts before bash; build is full-access); MCP OAuth credentials stored outside project configuration
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TD
    A[CLI Entry: opencode] --> B[Local Server Runtime]
    B --> C[TUI Client]
    B --> D[Desktop App Beta]
    B --> E[Agent Modes: build / plan / general]
    E --> F[Provider Layer: any LLM]
    E --> G[Tool Execution]
    E --> H[MCP Client: mcp.servers]
    H --> I[Local stdio Servers]
    H --> J[Remote HTTP Servers + OAuth]
    A --> K[Session Storage]
```

### Admission Notes (2027-01-02)

Admitted as Tier-1 platform #32 (off-cycle admission by user ruling — CLI Coding Agents category form check: TUI + coding-agent CLI). Submodule pinned to v2.7.0 (`0bca64a0`, branch `dev`) at `coding-agents/cli-agents/opencode`. The owner uses it daily alongside pi and dsh.

---

## Part 4: Personal AI Harness (1 Platform)

---

## openhuman

**Classification:** Rust | GPL-3.0 | Personal-Force-Multiplier
**Status:** Active (early beta; v0.63.31 at the December 2026 pin)

### Overview

openhuman (tinyhumansai) is a local-first personal AI harness — "a brain that remembers everything, a fantastic orchestrator, a deep researcher." It is a Tauri desktop application backed by a Rust Cargo workspace, built around a persistent memory system (Memory Tree with Obsidian integration and 20-minute auto-fetch), tinyflows workflow automation, and a tinyagents graph execution engine. An earlier version of this entry described it as an academic "Human Digital Twin" platform; the December 2026 audit found that characterization did not match the repository, and this section was rewritten from the source tree.

### Key Principles

- Local-first personal AI, human in the loop by design
- Memory-first "brain" — Memory Tree + Obsidian auto-fetch
- MCP-first integrations: 5,000+ MCP servers, 100+ OAuth connectors, 90,000+ skills
- Tinyflows (workflow automation) + tinyagents (graph execution) engines
- Rust workspace with a Tauri desktop shell (Linux GTK/WebKit build)

### Core Architecture

- **Language:** Rust (Cargo workspace, 7 crates) + Tauri desktop shell
- **Entry Point:** `openhuman-app` (desktop shell), `openhuman-cli`, `openhuman-tui`
- **Architecture Pattern:** Desktop-native personal agent harness (memory + orchestration + deep research)
- **Key Modules:** `crates/openhuman-core` (memory brain; tinyflows-sqlite storage + engine checkpointer), `crates/openhuman-app` (Tauri desktop shell), `crates/openhuman-cli`, `crates/openhuman-tui`, `crates/openhuman-embed` (embeddings), `crates/openhuman-rpc`, `crates/openhuman-tinyhumans`; vendored `tinyagents-harness` (sqlite + multimodal features)
- **MCP Status:** Native — MCP servers are the primary extensibility mechanism (5,000+)
- **Deployment:** Desktop (Tauri) + optional Docker (Dockerfile / docker-compose.yml)
- **LLM Support:** Multi-provider via the harness
- **Memory:** Memory Tree (Obsidian-integrated) with SQLite persistence
- **Database:** SQLite (rusqlite bundled; tinyflows-sqlite backend)
- **Security:** Local-first execution; OAuth-scoped connectors
- **Testing:** Not specified

### Architecture Diagram

```mermaid
graph TD
    A[Tauri Desktop: openhuman-app] --> B[Core: openhuman-core]
    A --> C[CLI: openhuman-cli]
    A --> D[TUI: openhuman-tui]
    B --> E[Memory Tree + Obsidian]
    B --> F[tinyflows Workflows]
    B --> G[tinyagents Graph Engine]
    B --> H[SQLite: tinyflows-sqlite]
    B --> I[Embeddings: openhuman-embed]
    G --> J[MCP Servers: 5,000+]
    G --> K[OAuth Connectors: 100+]
    C --> B
    D --> B
```

---

## Part 5: Cross-Platform Comparison Matrices

### Language & Field Matrix

| Platform | Language | Field | Stars |
|----------|----------|-------|-------|
| OpenClaw | TypeScript | Personal-Force-Multiplier | ~340K |
| GoClaw | Go 1.26 | Enterprise-Automation | ~1.3K |
| IronClaw | Rust | Personal/Enterprise (Hybrid) | Growing |
| NanoClaw | TypeScript (Node.js) | Personal-Force-Multiplier | N/A |
| Nanobot | Python 3.11+ | Personal-Force-Multiplier | ~37K |
| ZeroClaw | Rust | Personal-Force-Multiplier | ~29K |
| HiClaw (AgentTeams) | Python + Go + Shell | Enterprise-Automation | N/A |
| Hermes-Agent | Python | Personal-Force-Multiplier | N/A |
| Claw-AI-Lab | Python 3.11+ + Node.js 18+ | Academic | N/A |
| SmolAgents | Python | Personal-Force-Multiplier | ~26.7K |
| LangGraph | Python/TypeScript | Enterprise-Automation | N/A |
| CrewAI | Python | Enterprise-Automation | N/A |
| Swarms | Python | Enterprise-Automation | ~5K |
| OpenAgents | TypeScript | Enterprise-Automation | N/A |
| AgentScope | Python 3.11+ | Personal/Enterprise (Hybrid) | ~25.8K |
| aider | Python | Personal-Force-Multiplier | ~68K |
| copilot-cli | Binary (install.sh) | Personal-Force-Multiplier | N/A |
| openhuman | Rust | Personal-Force-Multiplier | N/A |
| kimi-code | TypeScript | Personal-Force-Multiplier | ~1.4K |
| codex | Rust | Personal-Force-Multiplier | ~86.9K |
| pi | TypeScript | Personal-Force-Multiplier | ~127.7K |
| opencode | Rust + TypeScript | Personal-Force-Multiplier | ~238.9K |
| eliza | TypeScript | Personal/Enterprise (Hybrid) | ~18.7K |
| agent-zero | Python | Personal-Force-Multiplier | ~18.3K |
| praisonai | Python | Enterprise-Automation | ~8.4K |
| rocketride-server | Python/C++ | Enterprise-Automation | ~5.0K |
| browser-use | Python | Computer-Use (Browser) | ~109.7K |
| OpenWorker | Python / Rust / TS | Desktop-Native-Agent | ~12K |
| Dify | Python + TypeScript (+ Go) | Visual-Workflow-Platform | ~150K |
| Qwen-Agent | Python | Model-Coupled-Framework | ~16.9K |

### MCP Adoption Matrix

| MCP Status | Platforms |
|------------|-----------|
| **Native** | Hermes-Agent, AgentScope, OpenWorker, openhuman |
| **Adapter** | OpenClaw, GoClaw, IronClaw, ZeroClaw, HiClaw (AgentTeams), kimi-code, eliza, rocketride-server, copilot-cli, codex, pi, opencode, praisonai |
| **Resistant** | NanoClaw |
| **MCP server** | browser-use |
| **None (optional bridge)** | Nanobot |
| **N/A** | Claw-AI-Lab, SmolAgents, LangGraph, CrewAI, Swarms, OpenAgents, aider, agent-zero, Dify, Qwen-Agent |

### Architecture Pattern Matrix

| Pattern | Platforms |
|---------|-----------|
| **Single-agent** | OpenClaw, IronClaw, NanoClaw, Nanobot, ZeroClaw, Hermes-Agent |
| **Gateway/Teams** | GoClaw |
| **Manager-Workers** | HiClaw (AgentTeams) |
| **Role-based multi-agent** | CrewAI |
| **Async orchestration** | Swarms |
| **Distributed network** | OpenAgents |
| **Graph-orchestration** | LangGraph |
| **Event-driven multi-agent** | AgentScope |
| **Code generation** | SmolAgents |
| **Research pipeline** | Claw-AI-Lab |
| **Pair-programming (REPL)** | aider |
| **Terminal agent (MCP + ACP server mode)** | copilot-cli |
| **Plugin-based framework** | kimi-code |
| **Terminal agent (sandboxed)** | codex |
| **Coding-agent CLI (self-extensible, TUI)** | pi |
| **Coding agent (client-server, provider-agnostic)** | opencode |
| **Plugin-based agent OS (monorepo)** | eliza |
| **Desktop-native (human-in-loop)** | OpenWorker |
| **Desktop AI harness (MCP-first)** | openhuman |
| **Visual workflow pipeline** | Dify |
| **Model-coupled framework** | Qwen-Agent |
| **Single-agent autonomous** | agent-zero |
| **Multi-agent Workforce** | praisonai |
| **Node-graph pipeline engine** | rocketride-server |
| **Computer-use (browser)** | browser-use |

### Emerging Paradigm Adoption Matrix (Q4-8, December 2026)

| Paradigm | Maturity | Platforms with evidence |
|----------|----------|--------------------------|
| **Append-only DAG session logs** | L3 — Consolidating | Pi (session tree v3), Codex (rollout JSONL + ThreadStore, fork/revert), OpenClaw (turn durability), kimi-code (agent-core-v2 event bus); Reasonix schema-2 (frozen, archived) |
| **Layered memory pipelines** | L3 — Consolidating | Codex (Memory v2), NanoBot (Dream), IronClaw (AfterTurn), OpenClaw (memory search), ZeroClaw (injection provenance) |
| **Subagent observability** | L3 — Consolidating | Hermes-Agent (dock + lifecycle contracts), IronClaw (receipt spawns), kimi-code (scope engine), OpenClaw (durable subagent turns), NanoBot (SubagentStatus), ZeroClaw (delegate visibility), HiClaw (model routing) |
| **Realtime voice agents** | L2 — Emerging | AgentScope (realtime package, 4 providers), OpenClaw (voice-call + Talk), ZeroClaw (voice notes/TTS), NanoBot (voice input) |
| **Local model integration as default** | L2 — Emerging | PraisonAI (discovery + capability probing + quirks), ZeroClaw (native Ollama), NanoBot (model presets); Ollama as a provider is widespread |

*Maturity: L1 experimental · L2 emerging · L3 consolidating · L4 standard. Source: Q4-8 deep-dive, `docs/reports/emerging-paradigms-*.md` (2026-12-26).*

### Deployment & Database Matrix

| Platform | Deployment | Database | Containerization |
|----------|------------|----------|------------------|
| OpenClaw | Cross-platform (Mac, Win, Linux, mobile) | Not specified | Not specified |
| GoClaw | Binary + Docker | PostgreSQL 15+ | Docker sandbox |
| IronClaw | Cross-platform | PostgreSQL or libsql | WASM sandbox |
| NanoClaw | macOS + containers | SQLite | Linux VMs/containers |
| Nanobot | Cross-platform (Python + Docker) | SQLite | Docker |
| ZeroClaw | Native (Linux, etc.) | SQLite | None |
| HiClaw (AgentTeams) | Docker + Kubernetes | Tuwunel (Matrix) + MinIO | Docker/K8s |
| Hermes-Agent | Linux, macOS, cloud | SQLite | None |
| Claw-AI-Lab | Cross-platform | Project-based | Sandbox executor |
| SmolAgents | Hybrid | Not specified | E2B sandbox |
| LangGraph | Cloud | Not specified | Not specified |
| CrewAI | Hybrid | Not specified | Not specified |
| Swarms | Cloud | Not specified | Not specified |
| OpenAgents | Cloud (distributed) | Not specified | Not specified |
| AgentScope | Hybrid (local + FastAPI) | Redis (optional) / in-memory | Docker / E2B |
| aider | Local CLI | SQLite | None |
| copilot-cli | Local CLI | GitHub API | None |
| openhuman | Desktop (Tauri) + optional Docker | SQLite (rusqlite) | Docker (optional) |
| kimi-code | Cross-platform | Not specified | Not specified |
| codex | Local (single binary) | None | Sandboxed execution |
| pi | Local (installer / npm; Node 22.19+) | None (session files) | None (isolation externalized) |
| opencode | Local (install script / npm; desktop app beta) | Not specified | Not specified |
| eliza | Multi-platform (cross-platform) | Not specified | Not specified |
| agent-zero | Local + Docker | Not specified | Docker (tool isolation) |
| praisonai | Hybrid (local + cloud) | RAG-backed vector store | Not specified |
| rocketride-server | Docker + server | 8+ vector databases | Docker |
| OpenWorker | Desktop application + headless CLI | Not specified | Not specified |
| Dify | Docker Compose (self-hosted) or cloud | PostgreSQL, Redis, Weaviate | Docker |
| Qwen-Agent | Hybrid (local + cloud) | Not specified | Not specified |
| browser-use | Local / Cloud sandbox | None (cloud persistence) | Chromium sandbox |

### Full 30-Platform Comparison Table

| Platform | Language | Stars | MCP | Architecture | Deployment | Field |
|----------|----------|-------|-----|-------------|------------|-------|
| OpenClaw | TypeScript | ~340K | Adapter | Single + plugins | Cross-platform | Personal |
| GoClaw | Go | ~1.3K | Adapter | Gateway + Teams | Binary + Docker | Enterprise |
| IronClaw | Rust | Growing | Adapter | Single + WASM | Cross-platform | Hybrid |
| NanoClaw | TypeScript | N/A | Resistant | Single + containers | macOS + containers | Personal |
| Nanobot | Python | ~37K | None | Single + subagent | Cross-platform | Personal |
| ZeroClaw | Rust | ~29K | Adapter | Single + traits | Native | Personal |
| HiClaw (AgentTeams) | Py+Go+Shell | N/A | Adapter | Manager-Workers | Docker/K8s | Enterprise |
| Hermes-Agent | Python | N/A | Native | Single + context | Linux/macOS/cloud | Personal |
| Claw-AI-Lab | Py+Node.js | N/A | N/A | Research pipeline | Cross-platform | Academic |
| SmolAgents | Python | ~26.7K | N/A | Code generation | Hybrid | Personal |
| LangGraph | Py/TS | N/A | N/A | Graph-orchestration | Cloud | Enterprise |
| CrewAI | Python | N/A | N/A | Role-based | Hybrid | Enterprise |
| Swarms | Python | ~5K | N/A | Async orchestration | Cloud | Enterprise |
| OpenAgents | TypeScript | N/A | N/A | Distributed | Cloud | Enterprise |
| AgentScope | Python | ~25.8K | Native | Event-driven multi-agent | Hybrid | Personal/Enterprise |
| aider | Python | ~68K | N/A | Pair-programming (REPL) | Local CLI | Personal |
| copilot-cli | Binary | N/A | Adapter | Terminal agent (MCP + ACP) | Local CLI | Personal |
| openhuman | Rust | N/A | Native | Desktop AI harness (MCP-first) | Desktop (Tauri) + Docker | Personal |
| kimi-code | TypeScript | ~1.4K | Adapter | Plugin-based framework | Cross-platform | Personal |
| codex | Rust | ~86.9K | Adapter | Terminal agent (sandboxed) | Local binary | Personal |
| pi | TypeScript | ~127.7K | Adapter | Coding-agent CLI (self-extensible, TUI) | Local (installer/npm) | Personal |
| opencode | Rust + TypeScript | ~238.9K | Adapter | Coding agent (client-server, provider-agnostic) | Local (install script/npm) | Personal |
| eliza | TypeScript | ~18.7K | Adapter | Plugin-based agent OS | Multi-platform | Personal/Enterprise |
| agent-zero | Python | ~18.3K | N/A | Single-agent autonomous | Local + Docker | Personal |
| praisonai | Python | ~8.4K | Adapter | Multi-agent Workforce | Hybrid | Enterprise |
| rocketride-server | Python/C++ | ~5.0K | Adapter | Node-graph pipeline engine | Docker + server | Enterprise |
| OpenWorker | Python / Rust / TS | ~12K | Native | Desktop-native (human-in-loop) | Desktop app + headless CLI | Personal |
| Dify | Python + TypeScript | ~150K | N/A | Visual workflow pipeline | Docker Compose / cloud | Enterprise |
| Qwen-Agent | Python | ~16.9K | N/A | Model-coupled framework | Hybrid | Personal |
| browser-use | Python | ~109.7K | MCP server | Computer-use (browser) loop | Local / Cloud | Personal/Enterprise |

---

## Historical Appendix — Archived and Demoted Platforms
Platforms leave the catalog under `docs/governance.md` §5 and are recorded here; research reports are left as written.

| Platform | Final release / last commit | Left the catalog | Rule | Note |
|---|---|---|---|---|
| kimi-cli | 1.52.0 (final; archived upstream 2026-09-21, superseded by kimi-code) | 2026-12-03 | §5.0 upstream archival | Python CLI coding agent with ACP support (~8.8K stars at tracking). Driver `longrun/drivers/kimi_cli.py` removed with it; its successor kimi-code stays tracked. |
| AutoGen | 0.7.5 (final; archived upstream October 2026 — "AutoGen is archived and no longer maintained") | 2026-12-03 | §5.0 upstream archival | Microsoft Research's multi-agent conversation framework (58.5K stars at tracking), in maintenance mode since April 2026. No submodule; its config.json and runtime-benchmark entries are removed. Cited by 10 research reports, which stay as written. |
| MaxClaw | last substantive commit 2026-06-13 (v0.1.2, 2026-03-18, is the newest tag) | 2026-12-03 | §5 stale-platform archival | Local-first Go agent (~189–228 stars). Stale 5.6 months, no benchmark driver, and no report conclusion depends on it — the first stale-platform removal under the 4-month rule. Removed from the weekly tracker (8 → 7 projects). |
| MetaGPT — **demoted to Tier 2** | last substantive commit 2026-01-21 (last release v0.8.2; ~69K stars) | 2026-12-03 | §5 demotion path | SOP role-playing multi-agent framework: stale 10.4 months but cited in 7 reports. Submodule, config.json and runtime-benchmark entries removed; its section stays in [external_frameworks.md](external_frameworks.md) as the Tier-2 record. |
| Reasonix | v2.61.0 (final; archived upstream 2026-11-12 — "no longer maintained… no further releases, fixes or issue triage") | 2026-12-03 | §5.0 upstream archival | DeepSeek-native terminal coding agent (~11.3K stars at tracking). Ranked 2nd (17/20) in the November 2026 two-tier grid and 6/10 on coder-30b, built from the 2026-09-22 pin `4d4700a` — the build the frozen driver keeps, so those grids stay reproducible; v2.61.0 itself was never benchmarked. Driver `longrun/drivers/reasonix.py` is FROZEN and labelled as such in every report. |
| ClawTeam — **demoted to Tier 2** | last substantive commit 2026-07-03 (v0.3.0+openclaw2; Nov–Dec 2026 activity README/Bilibili promo only) | 2027-01-02 | §5 demotion path | Multi-agent swarm coordination fork of OpenClaw (~1.5K stars at tracking — the 19.7K August figure was the original upstream, not the fork). Stale under the 4-month rule but cited in 10 reports; `harness-engineering-comparison` names it the coordination-engineering reference, so the MetaGPT demotion path applies. Submodule, config.json, runtime-benchmark, docker-compose, CI matrix and weekly-tracker entries removed; tracker 7 → 6 projects. |
| OpenFang | v0.6.9 (final, 2026-05-12; upstream repository archived — verified 2027-01-02, last push 2026-12-22, no stated reason) | 2027-01-02 | §5.0 upstream archival | Rust single-binary personal agent OS (~18.3K stars at tracking). Docs-backed: no submodule, but its config.json and runtime-benchmark entries are removed with it (the AutoGen precedent). Cited by 5 research reports, which stay as written. |

---

## See Also

- **Monthly Ecosystem Reports:** [_posts/](../_posts/) — Cross-cutting trends and platform updates
- **Latest Updates:** [docs/LATEST_UPDATES.md](../docs/LATEST_UPDATES.md) — Per-platform change tracking
- **Multi-Agent Coordination Research:** [multi_agent_coordination_research.md](multi_agent_coordination_research.md) — Deep-dive on coordination patterns
- **Research Roadmap:** [docs/ROADMAP.md](../docs/ROADMAP.md) — H2 2026 priorities
- **Original architecture docs (now superseded):** [architecture_comparison.md](architecture_comparison.md), [external_frameworks.md](external_frameworks.md)

---

*Last updated: January 2027*
*Platforms tracked: 30 (9 claw ecosystem + 15 external frameworks + 5 CLI coding agents + 1 personal AI harness)*
*Part of: AllClaws Personal AI Agent Ecosystem Research*
