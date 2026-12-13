# platform_comparison.md audit remediation plan — 2026-12-13

**Trigger:** Audit of `architecture/platform_comparison.md` (EN + ZH) against the
2026-12-13 submodule pins found count contradictions, missing matrix rows, a
miscategorized platform (openhuman), and stale claims across ~19 platforms.

**Correct catalog size:** 30 Tier-1 (10 claw + 16 external + 3 CLI + 1 personal
AI harness) per the Q4 2026 governance review (`docs/governance.md`).

## P0 — counts, matrices, openhuman (EN+ZH)
1. Title/header/footer/overview counts 34/35 → 30; "CLI (4)" → (3); dates → December 2026.
2. EN Full table + Deployment matrix: add missing OpenWorker/Dify/Qwen-Agent rows.
3. ZH: rebuild the stale 32-row Full table from the EN 30-row set; add kimi-code rows; footer date.
4. openhuman: reclassify "Human Digital Twin/Academic" → "Personal AI Harness"
   (tinyhumansai, local-first, MCP-first, Tauri, v0.63.31); Part 4 retitled;
   taxonomy/matrices/LATEST_UPDATES aligned; MISSION/ROADMAP/PROJECT_STATUS follow.

## P1 — section rewrites and refreshes (EN+ZH)
5. Rewrite: ironclaw (Reborn architecture; engine v2 removed), HiClaw (AgentTeams
   rename; Python manager + Go controller; Tuwunel+MinIO stack), nanoclaw (v2).
6. Refresh: agent-zero v2.14, praisonai 4.7.15 (three-tier nine packages, MCP),
   dify 1.17.1 (+ dify-agent / Go runtime), openworker 0.3.4 (headless),
   rocketride client-mcp 1.5.0 (150+ nodes), copilot-cli 1.0.98 (ACP = Agent
   Client Protocol; no source in-repo), codex (GPT-5 family; codex-mcp).
7. Light fixes: openclaw (provider-web gone; channels in extensions/; core
   src/mcp/), clawteam (MCP server package; 705 tests), goclaw (root main.go;
   20+ providers; sqliteonly), agentscope (11 providers; 6 sandboxes; 122.5k
   test lines), nanobot (~25k LOC agent package; 18 channels), aider (-53),
   eliza (27 packages; os/lifeops correction), browser-use (first-party llm/).
8. Matrix cell sync (MCP / Pattern / Language / Deployment / Full).

## P2 — surrounding docs
9. PROJECT_STATUS.md (30 platforms, config.json note), MISSION (EN+ZH:
   10+16+3+1, 7 harness ecosystems, harness category rename), ROADMAP (EN+ZH:
   34 → 30, scope list + browser-use), governance change-log rows appended
   (history left as written), superseded notes in architecture_comparison /
   external_frameworks (EN+ZH) → "30 platforms".

## P3 — mechanism
10. `scripts/validate_platform_comparison.py` — count/section/matrix/entry-path/
    version assertions vs the pins; run after every pin bump (see scripts/README.md).
11. `scripts/track-agent-updates.sh` — monthly reports gain an "Architecture-Level
    Changes (candidates)" keyword section; candidates must be classified before
    promotion into platform_comparison.md.
12. LATEST_UPDATES (EN+ZH): "Non-Tracked Submodules" policy section — the 18
    non-tracked platforms must be pin/version-verified monthly.

## Verification
- `python3 scripts/validate_platform_comparison.py` (exit 0)
- grep sweeps: no residual "34"/"35" counts, "Digital Twin" (outside corrected
  historical notes), "Agent Communication Protocol" (outside correction notes),
  "4-tier", stale versions (v2.2, v4.6.126, v1.16.1, v0.1.6, v1.0.49, v1.2.0).
