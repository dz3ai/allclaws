# ZeroClaw - Zero-dependency Agent - Update Report

**Generated:** 2026-12-25 22:32:02
**Tracking Period:** 2026-12-19 to 2026-12-25

## Recent Commits

### fix(rpc): switch V4 agent models between turns (#13336)
- **Date:** 2026-12-25
- **Author:** JordanTheJet
- **Commit:** 72c6cde54c90e6cbb9b3b637abdbdc31ecfef873
### ci(docker): copy release images to Docker Hub as zeroclawlabs/zeroclaw (#13196)
- **Date:** 2026-12-25
- **Author:** JordanTheJet
- **Commit:** 5aac5c64c8d304aba1abfa333e7537c0b0145dc0
### feat(web_search): add Exa search provider (#13608)
- **Date:** 2026-12-25
- **Author:** winsphinx
- **Commit:** bbb5bfdf08018cbb3d4a6c967bd5c15fbe138823
### feat(providers): add GMI Cloud model provider (#13616)
- **Date:** 2026-12-25
- **Author:** Kunal Siyag
- **Commit:** 563eb1594d6c60a27b216eb33661372324997b4a
### fix(schema): strip JSON Schema conditional keywords for Gemini (#13624)
- **Date:** 2026-12-25
- **Author:** Vadelma
- **Commit:** 9e086a8c9da121a0f21ea3dbca2ad218d7b47447
### fix(providers): retry 429 on last remaining fallback candidate (#13625)
- **Date:** 2026-12-25
- **Author:** Vadelma
- **Commit:** d0311f9908d5d3e8d611a4f0342a8c9c94c31c92
### fix(tools): unquote .env values that carry an inline comment (#13631)
- **Date:** 2026-12-25
- **Author:** Peigui
- **Commit:** 18377ecff5c56f9d27b1d860fd9233f1f3356dde
### fix(tools): reject non-integer pushover priority instead of dropping it (#13681)
- **Date:** 2026-12-25
- **Author:** Peigui
- **Commit:** f6d10549c8558ce7f2383b3b45acf5d39e1e6827
### fix(tools): reject non-boolean git_forge pull.create draft (#13684)
- **Date:** 2026-12-25
- **Author:** Peigui
- **Commit:** d6680b1c128573532d09172bdd22df6320dcbbc1
### test(channels): keep Slack sender lookups on the mock server (#13685)
- **Date:** 2026-12-25
- **Author:** JordanTheJet
- **Commit:** 01a4e69d6e649b964a19329747c3ed6193c50eb5
### docs(mcp): add optional Magic Hour media generation example (#13688)
- **Date:** 2026-12-25
- **Author:** Runbo Li
- **Commit:** 1b9286fe70723cda81b8bf5e6ea533a3d89ab3b9
### fix(memory): reject conflicting key and category filters before clearing (#13628)
- **Date:** 2026-12-25
- **Author:** yakumo-hx
- **Commit:** 45cd6fa8dd75a7005484321a280544d24d21203a
### feat(security): bind gateway pairing tokens to roster users (#11286)
- **Date:** 2026-12-25
- **Author:** Iftekhar Uddin
- **Commit:** 91443b4db4d5d69801ae3dd6e03713c0c71f88aa
### feat(tools): send files through send_via under the read policy (#11997)
- **Date:** 2026-12-25
- **Author:** mov-xound-glitch
- **Commit:** 27d9f57e88121b527903032c98effe3fd180c04c
### feat(canvas): keep each canvas's current frame across restarts (#11428)
- **Date:** 2026-12-25
- **Author:** mov-xound-glitch
- **Commit:** 1986a5cb2f66bf4f7ef942366c6256f69b4720d0
### feat(webchat): wire ACP startup cutover and switch dashboard transport to /acp (#12654)
- **Date:** 2026-12-25
- **Author:** Ztripez
- **Commit:** b3d0dd8bb01fb588aa2f0fad31fd1eb1b034efa9
### feat(mcp): generic OAuth 2.1 authorization-code + PKCE sign-in for remote MCP servers (#12449)
- **Date:** 2026-12-24
- **Author:** Bohdan Chubuk
- **Commit:** 30559b1166203b440a79ceebcfc8010397b56bd6
### feat(channels): opt-in owner notice for turned-away Matrix senders (#12442)
- **Date:** 2026-12-24
- **Author:** RO-mix
- **Commit:** b877a96adc859ede4cce6d120838c5db4a109fba
### fix(channels/discord): render approval arguments as inert V2 card (#13559)
- **Date:** 2026-12-24
- **Author:** manelsen
- **Commit:** a6e3242226e1f4dd2357f787abe6b40106318c06
### build(deps): bump the actions-all group across 1 directory with 9 updates (#11999)
- **Date:** 2026-12-24
- **Author:** dependabot[bot]
- **Commit:** 5f2050bb1b383f156077875fa89420ab9b0ef12d
... and more (showing recent 20 commits)

## Architecture-Level Changes (candidates)

> Keyword-matched commit subjects — NOT verified. Classify each as a true
> architecture change (entry point / engine / directory structure /
> deployment shape) before promoting it into
> architecture/platform_comparison.md (EN + ZH); discard the rest.

- **feat(zerocode): rename the active Chat session from the composer (#13615)** (68b5eeb1, 2026-12-24)
- **docs(runtime): propose bounded committed agent-rename recovery exception (#11701)** (50241cd4, 2026-12-22)
- **build(deps): migrate rcgen from 0.13.2 to 0.14.12 (#13568)** (af32ace4, 2026-12-22)
- **fix(log): sweep orphaned trim and migration temp files when the writer starts (#12796)** (b3cab16d, 2026-12-22)
- **docs(book): document cron jobs, the SOP global cap, inert context keys, and alias rename (#13143)** (34e3edff, 2026-12-19)

## Recent Releases

### v0.9.1
- **Date:** 2026-12-13
- **Description:** fix(ci): bound Android dist builds like other Linux ARM64 legs (#13306)
### v0.9.0
- **Date:** 2026-11-11
- **Description:** chore(docs): pin translations to v0.9.0 (#12380)
### v0.8.7
- **Date:** 2026-10-27
- **Description:** chore(docs): pin translations to v0.8.7 (#12019)
### v0.8.6
- **Date:** 2026-10-18
- **Description:** fix(release): bound memory for the Stable aarch64 musl build (#11837)
### v0.8.5
- **Date:** 2026-09-05
- **Description:** chore(release): bump version to v0.8.5 (#10632)

## Documentation Updates

- **docs/book/src/architecture/config-lifecycle.md** - Updated: 2026-12-25
- **docs/book/src/maintainers/ci-and-actions.md** - Updated: 2026-12-25
- **docs/book/src/setup/container.md** - Updated: 2026-12-25
- **docs/book/src/tools/overview.md** - Updated: 2026-12-25
- **docs/book/src/providers/catalog.md** - Updated: 2026-12-25
- **docs/book/src/architecture/provider-routing-lifecycle.md** - Updated: 2026-12-25
- **docs/book/src/getting-started/multi-model-setup.md** - Updated: 2026-12-25
- **docs/book/src/tools/mcp.md** - Updated: 2026-12-25
- **docs/book/src/agents/internals.md** - Updated: 2026-12-25
- **docs/book/src/architecture/runtime-state-and-persistence.md** - Updated: 2026-12-25
- **docs/book/src/security/authentication.md** - Updated: 2026-12-25
- **docs/book/src/zerocode/secure-transport.md** - Updated: 2026-12-25
- **docs/book/src/channels/peer-groups.md** - Updated: 2026-12-25
- **docs/book/src/channels/acp.md** - Updated: 2026-12-25
- **docs/book/src/channels/matrix.md** - Updated: 2026-12-24
- **docs/book/src/channels/whatsapp.md** - Updated: 2026-12-24
- **docs/book/src/architecture/memory-payload-lifecycle.md** - Updated: 2026-12-24
- **docs/book/src/channels/discord.md** - Updated: 2026-12-24
- **docs/book/src/ops/service.md** - Updated: 2026-12-24
- **docs/book/src/agents/anatomy.md** - Updated: 2026-12-24
- **docs/book/src/providers/configuration.md** - Updated: 2026-12-24
- **docs/book/src/security/sandboxing.md** - Updated: 2026-12-24
- **docs/book/src/setup/service.md** - Updated: 2026-12-24
- **docs/book/src/architecture/response-parsing.md** - Updated: 2026-12-24
- **docs/book/src/developing/tool-inventory.md** - Updated: 2026-12-24
- **crates/zeroclaw-runtime/AGENTS.md** - Updated: 2026-12-23
- **docs/book/src/architecture/decisions/ADR-001-rust-first.md** - Updated: 2026-12-23
- **docs/book/src/architecture/decisions/ADR-002-trait-driven-extensibility.md** - Updated: 2026-12-23
- **docs/book/src/getting-started/quickstart.md** - Updated: 2026-12-23
- **docs/book/src/ops/troubleshooting.md** - Updated: 2026-12-23
- **docs/book/src/setup/macos.md** - Updated: 2026-12-23
- **docs/book/src/setup/windows.md** - Updated: 2026-12-23
- **docs/book/src/sop/how-it-works.md** - Updated: 2026-12-23
- **docs/book/src/providers/custom.md** - Updated: 2026-12-23
- **docs/book/src/channels/email.md** - Updated: 2026-12-23
- **docs/book/src/agents/multi-agent-setup.md** - Updated: 2026-12-22
- **docs/book/src/gateway/api.md** - Updated: 2026-12-22
- **docs/book/src/channels/telegram.md** - Updated: 2026-12-22
- **docs/book/src/SUMMARY.md** - Updated: 2026-12-22
- **docs/book/src/channels/msteams.md** - Updated: 2026-12-22
- **docs/book/src/channels/overview.md** - Updated: 2026-12-22
- **docs/msteams-channel-design.md** - Updated: 2026-12-22
- **docs/book/src/channels/social.md** - Updated: 2026-12-22
- **docs/book/src/channels/mattermost.md** - Updated: 2026-12-22
- **docs/book/src/channels/voice.md** - Updated: 2026-12-22
- **docs/book/src/security/model.md** - Updated: 2026-12-22
- **docs/book/src/architecture/logging.md** - Updated: 2026-12-22
- **docs/book/src/ops/observability.md** - Updated: 2026-12-22
- **scripts/ssh/README.md** - Updated: 2026-12-22
- **docs/book/src/tools/skills.md** - Updated: 2026-12-21
- **docs/book/src/agents/delegation.md** - Updated: 2026-12-21
- **docs/book/src/agents/scheduled-jobs.md** - Updated: 2026-12-21
- **docs/book/src/providers/openai-codex-subscription.md** - Updated: 2026-12-21
- **docs/book/src/developing/web.md** - Updated: 2026-12-21
- **docs/book/src/plugins/distributing-plugins.md** - Updated: 2026-12-21
- **docs/book/src/plugins/index.md** - Updated: 2026-12-21
- **docs/book/src/reference/env-vars.md** - Updated: 2026-12-21
- **docs/book/src/agents/history-management.md** - Updated: 2026-12-21
- **dev/README.md** - Updated: 2026-12-21
- **.github/workflows/README.md** - Updated: 2026-12-21
- **docs/book/src/channels/chat-others.md** - Updated: 2026-12-21
- **.claude/skills/zeroclaw/references/rest-api.md** - Updated: 2026-12-21
- **docs/book/src/security/autonomy.md** - Updated: 2026-12-21
- **docs/book/src/architecture/crates.md** - Updated: 2026-12-21
- **docs/book/src/channels/zulip.md** - Updated: 2026-12-21
- **docs/book/src/channels/slack.md** - Updated: 2026-12-21
- **docs/book/src/architecture/background-work-lifecycle.md** - Updated: 2026-12-20
- **docs/book/src/architecture/rpc-socket.md** - Updated: 2026-12-20
- **docs/book/src/agents/session-prompts.md** - Updated: 2026-12-20
- **docs/book/src/architecture/tool-execution-lifecycle.md** - Updated: 2026-12-20
- **docs/book/src/developing/how-plugins-work.md** - Updated: 2026-12-20
- **docs/book/src/plugins/writing-a-channel-plugin.md** - Updated: 2026-12-20
- **docs/book/src/plugins/writing-a-tool-plugin.md** - Updated: 2026-12-20
- **docs/book/src/security/tool-receipts.md** - Updated: 2026-12-20
- **CHANGELOG-next.md** - Updated: 2026-12-20
- **docs/book/src/providers/streaming.md** - Updated: 2026-12-20
- **docs/book/src/providers/transcription.md** - Updated: 2026-12-20
- **crates/zeroclaw-channels/src/xmpp_omemo/ORIGIN.md** - Updated: 2026-12-20
- **crates/zeroclaw-channels/tests/xmpp_native/README.md** - Updated: 2026-12-20
- **docs/book/src/architecture/channel-runtime-lifecycle.md** - Updated: 2026-12-20
- **docs/book/src/channels/xmpp.md** - Updated: 2026-12-20
- **vendor/xmpp-parsers-0.23.0/PATCH.md** - Updated: 2026-12-20
- **vendor/xmpp-parsers-0.23.0/README.md** - Updated: 2026-12-20
- **crates/zeroclaw-plugins/AGENTS.md** - Updated: 2026-12-20
- **docs/book/src/channels/signal.md** - Updated: 2026-12-19
- **docs/book/src/_snippets/quickstart-steps.md** - Updated: 2026-12-19
- **docs/book/src/architecture/decisions/ADR-005-pluggable-memory-backends.md** - Updated: 2026-12-19
- **docs/maintainers/audit-policy.md** - Updated: 2026-12-19
- **docs/book/src/sop/fan-in/cron.md** - Updated: 2026-12-19
- **docs/book/src/sop/syntax.md** - Updated: 2026-12-19
- **docs/book/src/zerocode/config.md** - Updated: 2026-12-19
- **docs/book/src/security/identity-providers.md** - Updated: 2026-12-19
