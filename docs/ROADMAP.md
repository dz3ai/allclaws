# AllClaws Research Roadmap

**[中文](ROADMAP.zh-CN.md)** | English

> Strategic priorities and research focus areas for the second half of 2026.

---

## H2 2026 Priorities

### Theme: From Cataloguing to Understanding

The initial phase of AllClaws catalogued 34 platforms (reaching 35 by August 2026) and analyzed their architectures. The remaining H2 2026 (July-December) shifts focus **from what exists to how agents fail, interoperate, and mature in production.**

**Key Questions:**
1. How do agents fail in real-world production scenarios? Can we build a systematic taxonomy?
2. How are the protocol wars shaping agent interoperability (MCP vs A2A vs proprietary)?
3. What are the real economics of running agent systems — not just API costs but maintenance, review, and technical debt?
4. What does the Chinese AI agent ecosystem look like beyond the 34 currently tracked platforms?

---

## Q3 2026 (July-September)

### 1. Complete Unified Platform Comparison

**Status:** Completed ✅
**Target:** Complete architecture documentation for all 31 platforms (as reconciled by the Q4 2026 governance review and pi's 2026-12-19 admission; 29 after the Q1 2027 review — OpenFang archived §5.0, ClawTeam demoted — then 30 with opencode's same-day off-cycle admission (#32); the phase originally spanned the 34–35 platform catalog)

**Deliverables:**
- [x] `architecture/platform_comparison.md` — Unified comparison of all 31 platforms
- [x] Standardized format for each platform (classification, architecture, diagrams)
- [x] Cross-platform comparison matrices
- [x] Chinese translation (`platform_comparison.zh-CN.md`)

**Scope:**
- **Claw Ecosystem (9):** OpenClaw, GoClaw, IronClaw, NanoClaw, Nanobot, ZeroClaw, HiClaw, Hermes-Agent, Claw-AI-Lab
- **CLI Coding Agents (5):** aider, copilot-cli, codex, pi, opencode
- **Personal AI Harness (1):** openhuman
- **External Frameworks (15):** SmolAgents, LangGraph, CrewAI, Swarms, OpenAgents, kimi-code, AgentScope, Eliza, Agent Zero, PraisonAI, Rocketride, OpenWorker, Dify, Qwen-Agent, browser-use

### 2. MCP Ecosystem Deep-Dive

**Status:** Completed ✅
**Target:** Comprehensive analysis of MCP protocol adoption and resistance

**Research Questions:**
- What is the actual token overhead of MCP in production deployments?
- Which MCP servers are most widely adopted?
- How do MCP-native frameworks differ from MCP-adapter approaches?
- What is the rate of MCP adoption across the 34 tracked platforms?

**Deliverables:**
- MCP adoption report (native vs adapter vs resistant)
- Token cost analysis
- MCP server ecosystem catalog
- Recommendations for MCP evaluation

### 3. Enterprise Governance Frameworks Analysis

**Status:** Completed ✅
**Target:** Document emerging enterprise AI agent governance approaches

### 4. Evolutionary Harness Architectures

**Status:** ✅ Completed (July 2026)
**Target:** Analyze emerging research on harness evolution, auto-optimization, and harness-model co-evolution.

Leverages the HarnessX paper (arXiv 2606.14249, July 2026) as the primary academic reference for:
- Formal harness taxonomy (9 behavioral dimensions)
- Trace-driven harness evolution (AEGIS engine)
- Harness-model co-evolution via shared replay buffer
- Variant isolation for heterogeneous task sets

**Deliverables:**
- [x] `architecture/agent_harnesses.md` — New "Evolutionary Harness Architectures" section (July 2026)
- [x] HarnessX paper notes and findings captured

### 5. Agent Failure Mode Taxonomy

**Status:** Completed ✅ (July 2026)
**Target:** Build a systematic taxonomy of how AI agents break in production
**Report:** `docs/reports/failure-mode-taxonomy-2026.md`

Rather than cataloguing platforms, this focuses on **failure modes** — the concrete ways agents go wrong in real-world scenarios. Each failure mode is studied across multiple platforms.

**Research Questions:**
- What are the recurring failure patterns? (hallucination loops, tool misuse, context decay, infinite retries)
- Which failures are platform-specific vs universal?
- How do different architectures handle the same failure type?
- What recovery patterns work best?

**Deliverables:**
- Failure mode taxonomy (10-15 categories) with platform-specific examples
- Recovery pattern catalog
- Platform comparison by failure resilience
- Report: `docs/reports/failure-mode-taxonomy-2026.md`

### 6. China AI Agent Ecosystem Deep-Dive

**Status:** Completed ✅ (July 2026)
**Target:** Document the rapidly growing Chinese AI agent ecosystem
**Report:** `docs/reports/china-agent-ecosystem-2026.md`

Currently only AgentScope represents the Chinese ecosystem among 34 tracked platforms. Major active projects (Qwen-Agent, Dify, ModelScope, ByteDance agent tools) and the unique constraints of the GFW — limited access to OpenAI APIs, reliance on domestic models (GLM, Qwen, DeepSeek) — create a parallel ecosystem worth studying.

**Research Scope:**
- Map 10-15 active Chinese AI agent projects (open-source and notable closed-source)
- Analyze how the GFW shapes architecture decisions (local model preference, censorship bypass patterns)
- Compare Chinese agent design patterns vs Western equivalents
- Document government AI governance impact on agent development

**Deliverables:**
- Chinese ecosystem landscape report
- Architecture comparison: Chinese vs Western agent patterns
- Platform recommendations for AllClaws tracking (add 3-5 new platforms)
- Bilingual blog post (EN + ZH)

---

## Q4 2026 (October-December)

### 1. Personal-Force-Multiplier Case Studies

**Status:** Completed ✅ (July 2026)
**Target:** Document 1PC (one-person company) success stories
**Report:** `docs/reports/1pc-case-studies-2026.md`

**Research Scope:**
- Interview solo founders using AI agents
- Document workflows and toolchains
- Analyze cost/benefit vs traditional hiring
- Identify platform preferences in 1PC context

**Deliverables:**
- 5-10 case studies
- Common patterns analysis
- Platform recommendations for 1PCs
- ROI analysis

### 2. Runtime Performance Benchmarking

**Status:** Completed ✅ (May 2026)

**Current State:** Runtime benchmarks fully operational
- 59 metrics collected across 13+ platforms with real environments
- N=5 sampling with statistical analysis (mean, std dev, CV)
- Local test environments: Python venvs, Node modules, Go toolchain, Rust targets
- CI integration via `run_benchmarks.yml` (weekly cron + manual dispatch)
- Benchmark results gitignored (CI artifacts only)

**Metrics Tracked:**
- Cold start time (ms)
- Memory usage — active (MB)
- Response latency (p50, p95, p99)
- Token efficiency (output/input ratio)

**Deliverables:**
- [x] Performance comparison across 34 platforms
- [x] Benchmark methodology documentation (EN + ZH)
- [x] Performance regression detection (CI integration)
- [x] Local benchmark environment setup

### 3. "Self-Improving" Claims Verification Series

**Status:** Completed ✅
**Target:** Systematic verification of autonomous learning claims

**Following:** Hermes-Agent analysis (May 2026)

**Platforms to Verify:**
- Any platform claiming "self-improving" capabilities
- RL-based learning systems
- Adaptive skill systems
- Performance optimization claims

**Methodology:**
- Source code analysis
- Documentation vs implementation comparison
- Evidence of actual performance improvement over time

### 4. Long-Running Agent Benchmarks

**Status:** ✅ Completed (October 8, 2026) — [`docs/reports/long-running-benchmarks-2026.md`](reports/long-running-benchmarks-2026.md) — first live grid: 30 runs, 6 platforms × 4 scenarios, fatigue protocol operational, ~$0.40 spend; weekly CI workflow merged. Engine + drivers: [`test_framework/longrun/`](../test_framework/longrun/) · execution plan: [`docs/reports/long-running-benchmark-research-plan.md`](reports/long-running-benchmark-research-plan.md)
**Target:** Upgrade benchmark suite from micro-benchmarks to end-to-end task evaluation

Current benchmarks measure startup time and dependencies — informative but disconnected from real work. The next evolution tracks agents completing sustained, realistic tasks.

**Research Questions:**
- How do agents perform on tasks lasting 30+ minutes (GitHub issue resolution, multi-file refactoring)?
- What is the token cost vs outcome quality curve?
- How does technical debt accumulate across agent sessions?
- Can we detect "agent fatigue" — quality degradation over long sessions?

**Deliverables:**
- Long-running benchmark suite (5+ realistic task scenarios)
- Token cost modeling tool (estimated API spend per task type)
- Comparison of agent quality maintenance across platforms
- CI integration for weekly long-run benchmarking

### 5. Protocol Wars: MCP vs A2A vs Proprietary

**Status:** ✅ Completed (August 18, 2026) — [`docs/reports/protocol-wars-2026.md`](reports/protocol-wars-2026.md)
**Target:** Analyze the emerging battle over agent communication standards

**Key findings:** four contenders, three layers, no head-to-head war — MCP owns tools (13 impls), ACP owns client↔agent (5 impls, stealth winner), A2A owns discovery (1 production impl — eliza Feed), vendor APIs remain the default (30+). Layer adoption tracks the 1PC/enterprise fork; the one live conflict is MCP sampling expanding into A2A's delegation territory.

Google's Agent-to-Agent (A2A) protocol, Anthropic's MCP, and proprietary solutions from OpenAI/Cursor are vying to become the standard for how agents communicate and share tools. This is a foundational infrastructure decision affecting all 34 tracked platforms.

**Research Questions:**
- How do MCP, A2A, and proprietary protocols differ in latency, security, and expressiveness?
- Which platforms are adopting which protocol? Is bifurcation forming?
- What does protocol choice mean for agent composability?
- How does the protocol choice affect the 1PC vs Enterprise fork identified in H1 2026?

**Deliverables:**
- Protocol comparison matrix (MCP vs A2A vs proprietary)
- Platform adoption survey across 34 tracked projects
- Recommendations for protocol evaluation
- Report: `docs/reports/protocol-wars-2026.md`

### 6. Platform Governance & Quality Thresholds

**Status:** ✅ Completed (August 18, 2026) — [`docs/governance.md`](governance.md) (+ [中文](governance.zh-CN.md))
**Target:** Establish governance rules for a maturing platform catalog

Delivered rulings: 35-cap applies to Tier-1 only; three-tier tracking model (full platform / ecosystem sections / watchlist); admission criteria codified; minimum viable analysis defined; archival criteria + quarterly review process; 8 Q4-7 candidates pre-ruled (Pi → Tier 2, dsh → Tier 3 until 1.0).

**Research Questions:**
- Should AllClaws cap at 35 platforms? What are the admission criteria?
- How to handle platforms that go stale (last commit > 6 months)?
- What is a minimum viable platform analysis?
- When does a platform "earn" its own architecture doc vs a footnote?

**Deliverables:**
- Platform admission policy (documented criteria)
- Quarterly stale-platform review process
- Quality checklist for platform analysis
- Stale project archiving criteria and timeline

### 7. Category Coverage Gap-Closure (added August 2026)

**Status:** ✅ Completed (August 18, 2026) — browser-use admitted as platform #35 (first computer-use representative); Pi → Tier 2; dsh → Tier 3 until 1.0; UI-TARS verified stale (held); ChatDev/Letta → Tier-2 candidates pending; Mem0 held. Full rulings in [`docs/governance.md`](governance.md) §7.
**Target:** Close ecosystem category gaps that AllClaws's own research reports have identified but never tracked

An August 2026 coverage audit cross-referenced the tracking set against our own research reports and found several categories that are described in reports but absent from the tracking set. This item formalizes their evaluation and runs in coordination with Q4-6 governance (admission criteria, the 35-platform cap question).

**Research Questions:**
- Do computer-use / GUI agents deserve first-class category tracking? Do UI-TARS (ByteDance, 11.2K stars) and browser-use (~60K stars) represent a top-3 paradigm of 2026?
- Is agent memory infrastructure (Letta/MemGPT, Mem0) a distinct layer of the ecosystem, or a feature all platforms have?
- Which China-ecosystem leftovers (ChatDev 2.0 at 33.8K stars, LangBot at 17.1K stars) merit tracking?
- Do A2A-native platforms exist and mature enough to track (input to Q4-5 protocol wars)?

**Candidate evaluation list:**
- UI-TARS (bytedance/UI-TARS) — GUI automation, China
- browser-use — browser automation, Western
- ChatDev (OpenBMB/ChatDev) — multi-agent software company, China
- LangBot (langbot-app/langbot) — messaging bridge with WeChat as first-class citizen, China
- Letta (formerly MemGPT) — memory layer
- Mem0 — memory layer

**Deliverables:**
- TRACK/SKIP/MONITOR recommendation per category (using the platform evaluation criteria)
- Category coverage matrix for the tracking set (new "category" dimension)
- If admission criteria are met: 1-3 new platforms (subject to Q4-6 governance decisions)

**Intentionally excluded categories (confirmed, do not re-evaluate):** observability/ops (Langfuse), sandbox infrastructure (E2B), voice-first consumer assistants, robotics/embodied AI (robot-toolkit is a separate project).

### 8. Emerging Paradigm Deep-Dives (added September 2026)

**Status:** ✅ Completed (2026-12-26 research; reviewed + published bilingually 2026-12-31) — plan: [`docs/reports/emerging-paradigms-research-plan.md`](reports/emerging-paradigms-research-plan.md) ([中文](reports/emerging-paradigms-research-plan.zh-CN.md)); five mini-reports + synthesis: `docs/reports/emerging-paradigms-*.md` (EN + ZH); adoption matrix added to `architecture/platform_comparison.md` §Part 5 (EN + ZH)
**Target:** Elevate the five cross-platform paradigm shifts surfaced by the September 8 weekly submodule report ([`docs/reports/weekly/2026-09-08-submodule-weekly.md`](reports/weekly/2026-09-08-submodule-weekly.md)) from one-week observations into structured research

Five paradigms emerged independently across multiple tracked platforms in the same week — the strongest convergence signal recorded so far:

1. **Append-only DAG session logs** — Reasonix schema-2 (fork/rewind as heads, replay-free projections). Direct infrastructure prerequisite for Q4-4 long-running benchmarks.
2. **Layered memory pipelines** — Codex Memory v2 (consolidation/read prompts, versioned isolated storage), IronClaw AfterTurn curation, NanoBot Dream two-phase. The extract→consolidate→retrieve pipeline is standardizing.
3. **Subagent observability** — Hermes subagent dock (live tail, steer/stop via parent), IronClaw background receipt spawns + healing sweeps. Focus shifts from "can spawn" to "can observe and own".
4. **Realtime voice agents** — AgentScope realtime voice agent (DashScope + local transport), first tracked representative.
5. **Local model integration as default** — PraisonAI desktop bridging Ollama/LM Studio/vLLM with `Agent(llm="local")` auto-discovery.

**Research Questions:**
- Which of the five are durable architecture shifts vs release-cycle noise? (re-check at 4 weeks)
- How do the session-log and memory implementations differ in data model — do they converge on a common shape?
- Does subagent observability correlate with the approval/governance patterns documented in the enterprise governance report (Q3-3)?
- What breaks when realtime voice (streaming) meets the session/memory paradigms (persistence)?

**Deliverables:**
- Per-paradigm mini-report (data model, platform implementations, maturity) in `docs/reports/`
- Cross-paradigm synthesis: which combinations compound (session log × memory layering × long-running agents)
- Platform comparison matrix updates where a paradigm has landed (architecture pattern rows)
- Feeder analysis for Q4-4: which platforms' session infrastructure is mature enough for long-running benchmarks

---

## Ongoing Activities

### Monthly Ecosystem Reports

**Frequency:** First Monday of each month
**Scope:**
- Platform updates (releases, CVEs, features)
- Cross-cutting trends
- Test framework results
- Emerging patterns

**Next Reports:**
- July 2026: MCP deep-dive preliminary findings
- August 2026: Enterprise governance frameworks
- September 2026: Q3 synthesis
- October 2026: 1PC case studies kickoff
- November 2026: Performance benchmarking preview
- December 2026: 2026 Year-in-Review

### Test Framework Maintenance

**Frequency:** Weekly
**Activities:**
- Run test suite on all 13 claw ecosystem platforms
- CLI Coding Agents (aider, copilot-cli, codex, pi) are tracked via documentation review rather than automated tests, as they are external frameworks without local test targets
- Track test pass/fail rates
- Investigate failures
- Update test cases as platforms evolve

**Current Status:** 165/177 pass (93% pass rate)

### Claims Verification

**Frequency:** Ad-hoc, triggered by marketing claims
**Methodology:**
- Identify claim
- Analyze source code
- Compare to documentation
- Publish findings

---

## Future Directions (H1 2027 Preview)

These directions may become formal H1 2027 targets, depending on H2 2026 findings:

1. **Agent Economics** — Real cost models beyond API pricing (maintenance overhead, review cost, technical debt accumulation)
2. **Multi-Agent Orchestration Patterns** — Emergent design patterns for coordinating 3+ agents in production
3. **Mobile-First Agents** — AI agents optimized for mobile and edge deployment
4. **Agent Security & Supply Chain** — Vulnerability analysis of agent plugin ecosystems
5. **Vertical-Specific Deep-Dives** — Healthcare, finance, legal AI agent analysis

### Expansion Criteria

New platforms may be added based on:
- Active development (commits in current year)
- Strategic significance (novel patterns, reference implementations)
- Community traction (stars, forks, discussion)
- Architectural distinctiveness (represents different approach)

---

## Stale / Inactive Projects

*Superseded by the governance §5 queue (upstream-verified August 19, 2026). Summary: GoClaw and ClawTeam were removed from this list (both active upstream — the April dates below were stale data); MaxClaw, Claw-AI-Lab, and Qwen-Agent are pre-stale and watched; MetaGPT meets the stale bar but is held (report citations); AutoGen watched (4 months). See [`docs/governance.md`](governance.md) §5 for the live table and the pending 6mo→4mo stale-definition revision (decided September 2026).*

| Project | Last Activity | Stars | Status |
|---------|--------------|-------|--------|
| Claw-AI-Lab | No tags released | ~10K | ⚠️ Review Q3 2026 |
| ClawTeam | Apr 14, 2026 | 19.7K | ⚠️ Review Q3 2026 |
| GoClaw | Apr 27, 2026 | 3.2K | ⚠️ Review Q3 2026 |
| MaxClaw | 2026-06-13 | 228 | **Archived 2026-12-03 (governance §5: stale 4+ months)** |
| AutoGen | — | 58.5K | **Archived upstream October 2026; removed 2026-12-03 (governance §5.0)** |

**Archiving criteria:** Projects with no commits for 6+ months and no strategic significance may be archived (removing submodule, noting in history). Archived projects remain in documentation for historical comparison.

---

## Non-Goals

To maintain focus, AllClaws explicitly does **not** plan to:

1. **Rate platforms** — No "best platform" rankings
2. **Provide tutorials** — Other sources cover how-to guides
3. **Offer consulting** — We research, we don't advise deployments
4. **Predict markets** — We analyze technology, not investment potential

---

## Contribution Guidelines

We welcome contributions in:

- Platform architecture analysis
- Test case development
- Documentation improvements
- Claims verification research
- Translation (English/Chinese)

See [CONTRIBUTING.md](../CONTRIBUTING.md) for details.

---

## Contact

For discussions, questions, or collaboration opportunities:
- GitHub: [github.com/dz3ai/allclaws](https://github.com/dz3ai/allclaws)
- Issues: [github.com/dz3ai/allclaws/issues](https://github.com/dz3ai/allclaws/issues)

---

*Last updated: September 8, 2026*
