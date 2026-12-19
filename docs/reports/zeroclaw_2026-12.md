# ZeroClaw - Zero-dependency Agent - Update Report

**Generated:** 2026-12-19 21:15:05
**Tracking Period:** 2026-12-13 to 2026-12-19

## Recent Commits

### test(tools): verify direct coding CLI argument boundaries (#12031)
- **Date:** 2026-12-19
- **Author:** Leon-SK668
- **Commit:** b19245e2e693081af796e53bbd8167e297edfac0
### fix(release): resolve inherited dev dependencies from the metadata workspace (#12748)
- **Date:** 2026-12-19
- **Author:** Alix-007
- **Commit:** e895cd7320b9907b3abf3a91ad758ee2f5102a96
### fix(channels): report progress during long agent turns (#11874)
- **Date:** 2026-12-19
- **Author:** CastelloBrancoTecnologia
- **Commit:** 6b1ab82d1108b516173a90c52ed4cdd730f87767
### fix(config): persist A2A peer fields through the local CLI (#12846)
- **Date:** 2026-12-19
- **Author:** 8000cabbage
- **Commit:** 95dac4d7aaa9b146fcebaf84e674ebbfc3c07541
### fix(gateway): discard a generated title that arrives after a session reset (#13281)
- **Date:** 2026-12-19
- **Author:** Abir Kolin
- **Commit:** 645408a62764f48d22618365c8d3ac6dcc713407
### fix(channels): read Gitea PR comment number from pull_request_url (#13311)
- **Date:** 2026-12-19
- **Author:** w33ble
- **Commit:** f16e010cc21046f2a893edb376746e6cbeb4ab88
### fix(memory): prune audit records by instant across UTC offsets (#13497)
- **Date:** 2026-12-19
- **Author:** Peigui
- **Commit:** 43fccc807a6ccad355bb1514d2d2b7b511557587
### fix(security): don't treat auto_approve of scheduling tools as command approval (#13262)
- **Date:** 2026-12-19
- **Author:** Dark Night
- **Commit:** ec6a9dfb1c06f333e38da7468e8168111e4e2716
### fix(web): fit global header and page actions on phones (#12207)
- **Date:** 2026-12-19
- **Author:** Internet-viewer
- **Commit:** 701e14a1a83ee0d8cb4342ef7bb3241f682b6b28
### test(channels): make voice-drop and model-fallback tests locale-independent (#11770)
- **Date:** 2026-12-19
- **Author:** Rust Latam
- **Commit:** e7c36f0d65938e1ab2884a92deccc72af1fbd012
### feat(tools): provenance rule for web_fetch targets (#12882)
- **Date:** 2026-12-19
- **Author:** mov-xound-glitch
- **Commit:** ca5b11607a0c7c948abe806f3dbb286771e9aa1c
### feat(wechat): add opt-in native text formatting for iLink (#13398)
- **Date:** 2026-12-19
- **Author:** Kane
- **Commit:** abbc10bd91e4872a0540a82c77f1c6db8c5aef26
### fix(install): offer browser setup only for gateway builds (#13030)
- **Date:** 2026-12-19
- **Author:** Leon-SK668
- **Commit:** 462d39f3005ca4dfdd9234417a852ca71fb19570
### fix(config): warn when knowledge_bundles is configured without a runtime consumer (#13220)
- **Date:** 2026-12-19
- **Author:** Alix-007
- **Commit:** adcaa0b051e8e7ecf4011a25154c4b2bf3d6614b
### fix(memory): avoid Unicode slice panic and merge board pin aliases in HardwareRag (#13223)
- **Date:** 2026-12-19
- **Author:** Alix-007
- **Commit:** 1e752a87cada0c7a4ba31d8ae35ca12456d04e07
### feat(oidc): add per-provider device_refresh opt-in and update refresh docs (#13484)
- **Date:** 2026-12-19
- **Author:** Tidux
- **Commit:** b12c861c9846aded25be176e3e13bf8b11febfd6
### feat(plugins): expose effective tool caller identity (#13485)
- **Date:** 2026-12-19
- **Author:** Tidux
- **Commit:** c24ad2611736198081021e14d0560f8af0d3eda0
### feat(auth): add RFC 9449 DPoP and Gemini personal OAuth (per_user_quota) (#13480)
- **Date:** 2026-12-19
- **Author:** Tidux
- **Commit:** a6c45c634d1dd0d26265368d477cdfb0de2020d7
### feat(memory): let keyword-only session recall reach durable global rows (#13273)
- **Date:** 2026-12-19
- **Author:** mov-xound-glitch
- **Commit:** 85d47961ea65f0513290606922692d9ce60942ce
### fix(migration): import OpenClaw memory into a configured agent (#13183)
- **Date:** 2026-12-19
- **Author:** Dark Night
- **Commit:** 8b2d196b550c81986dbb2e94fe9375c64210fcd7
... and more (showing recent 20 commits)

## Architecture-Level Changes (candidates)

> Keyword-matched commit subjects — NOT verified. Classify each as a true
> architecture change (entry point / engine / directory structure /
> deployment shape) before promoting it into
> architecture/platform_comparison.md (EN + ZH); discard the rest.

- **fix(migration): import OpenClaw memory into a configured agent (#13183)** (8b2d196b, 2026-12-19)
- **fix(config): read [channels_config] during V2 schema migration (#13212)** (a0759f86, 2026-12-19)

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

- **docs/book/src/security/sandboxing.md** - Updated: 2026-12-19
- **docs/book/src/channels/chat-others.md** - Updated: 2026-12-19
- **docs/book/src/security/authentication.md** - Updated: 2026-12-19
- **docs/book/src/security/identity-providers.md** - Updated: 2026-12-19
- **CHANGELOG-next.md** - Updated: 2026-12-19
- **docs/book/src/developing/plugin-protocol.md** - Updated: 2026-12-19
- **docs/book/src/plugins/writing-a-tool-plugin.md** - Updated: 2026-12-19
- **docs/book/src/tools/overview.md** - Updated: 2026-12-19
- **docs/book/src/channels/social.md** - Updated: 2026-12-19
- **crates/zeroclaw-runtime/AGENTS.md** - Updated: 2026-12-19
- **docs/book/src/channels/discord.md** - Updated: 2026-12-19
- **docs/book/src/maintainers/release-runbook.md** - Updated: 2026-12-19
- **docs/book/src/providers/catalog.md** - Updated: 2026-12-19
- **docs/book/src/security/autonomy.md** - Updated: 2026-12-19
- **docs/book/src/agents/internals.md** - Updated: 2026-12-19
- **docs/book/src/hardware/adding-boards-and-tools.md** - Updated: 2026-12-19
- **docs/book/src/ops/troubleshooting.md** - Updated: 2026-12-19
- **docs/book/src/zerocode/config.md** - Updated: 2026-12-18
- **docs/book/src/sop/syntax.md** - Updated: 2026-12-18
- **docs/book/src/tools/relationship-memory.md** - Updated: 2026-12-18
- **docs/book/src/sop/how-it-works.md** - Updated: 2026-12-18
- **docs/book/src/architecture/runtime-composition.md** - Updated: 2026-12-18
- **docs/book/src/developing/tool-inventory.md** - Updated: 2026-12-18
- **crates/zeroclaw-kernel/src/agent/personality_templates/AGENTS.md** - Updated: 2026-12-17
- **crates/zeroclaw-kernel/src/agent/personality_templates/AGENTS.no-memory.md** - Updated: 2026-12-17
- **crates/zeroclaw-kernel/src/agent/personality_templates/HEARTBEAT.md** - Updated: 2026-12-17
- **crates/zeroclaw-kernel/src/agent/personality_templates/IDENTITY.md** - Updated: 2026-12-17
- **crates/zeroclaw-kernel/src/agent/personality_templates/MEMORY.md** - Updated: 2026-12-17
- **crates/zeroclaw-kernel/src/agent/personality_templates/SOUL.md** - Updated: 2026-12-17
- **crates/zeroclaw-kernel/src/agent/personality_templates/TOOLS.md** - Updated: 2026-12-17
- **crates/zeroclaw-kernel/src/agent/personality_templates/USER.md** - Updated: 2026-12-17
- **docs/book/src/maintainers/labels.md** - Updated: 2026-12-17
- **docs/book/src/architecture/memory-payload-lifecycle.md** - Updated: 2026-12-17
- **docs/book/src/maintainers/ci-and-actions.md** - Updated: 2026-12-17
- **docs/book/src/channels/email.md** - Updated: 2026-12-17
- **docs/book/src/channels/overview.md** - Updated: 2026-12-17
- **docs/book/src/channels/voice.md** - Updated: 2026-12-17
- **crates/zeroclaw-runtime/src/skills/assets/zeroclaw-docs/SKILL.md** - Updated: 2026-12-17
- **docs/book/src/tools/choosing-a-tool-set.md** - Updated: 2026-12-17
- **docs/book/src/architecture/logging.md** - Updated: 2026-12-17
- **docs/book/src/ops/observability.md** - Updated: 2026-12-17
- **docs/book/src/SUMMARY.md** - Updated: 2026-12-17
- **docs/book/src/reference/feature-matrix.md** - Updated: 2026-12-17
- **docs/book/src/agents/history-management.md** - Updated: 2026-12-16
- **.github/workflows/README.md** - Updated: 2026-12-16
- **docs/book/src/architecture/localization-catalog-lifecycle.md** - Updated: 2026-12-16
- **docs/book/src/_snippets/install.md** - Updated: 2026-12-16
- **docs/book/src/setup/linux.md** - Updated: 2026-12-16
- **docs/book/src/setup/macos.md** - Updated: 2026-12-16
- **docs/book/src/architecture/rpc-socket.md** - Updated: 2026-12-15
- **docs/book/src/zerocode/overview.md** - Updated: 2026-12-14
- **docs/security/oidc-refresh-rpc-design-12707.md** - Updated: 2026-12-14
