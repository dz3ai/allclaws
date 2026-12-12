# ZeroClaw - Zero-dependency Agent - Update Report

**Generated:** 2026-12-12 23:19:06
**Tracking Period:** 2026-12-01 to 2026-12-12

## Recent Commits

### fix(install): anchor SHA256SUMS lookup to exact asset filename (#12953)
- **Date:** 2026-12-12
- **Author:** Tidux
- **Commit:** df0243849a40ebf479281244927eee74549d4c1e
### docs(runtime): propose ADR-016 placement for the OIDC refresh initializer (#13278)
- **Date:** 2026-12-11
- **Author:** Tidux
- **Commit:** 096ad0d384429db330bf25bfd801cade6e97eabb
### docs(runtime): record approved OpenAI thinking exception (#12057)
- **Date:** 2026-12-11
- **Author:** Vadim Belman
- **Commit:** 1c22f8152b98e4c753976e74c24cb17d9f70805d
### fix(tools): apply the glob_search allowed-root gate to ~/ and drive-letter patterns (#13120)
- **Date:** 2026-12-11
- **Author:** joalvaradon
- **Commit:** fa6ca7c93210806b54e765a61f778d0d02719fa7
### feat(zerocode): reopen open sessions when zerocode restarts (#11727)
- **Date:** 2026-12-11
- **Author:** Dan Gilles
- **Commit:** 2c9421edc54ab7c0fa22e6d2dcb4096772973f61
### fix(install): make dry-run feature validation honest (#13257)
- **Date:** 2026-12-11
- **Author:** Sanket Patel
- **Commit:** 728828c41c2046c5caf65c5a8e2383d9a2370edd
### feat(zerocode): show readable Config labels and full field details (#11501)
- **Date:** 2026-12-11
- **Author:** Dan Gilles
- **Commit:** 8042bcf32b543257ad9c94b3ca9a48196c5d491a
### feat(tools): add Sofya as an opt-in web search provider (#13256)
- **Date:** 2026-12-11
- **Author:** Yusuf Gürdoğan
- **Commit:** 1ba3d6b855e30a2e23d86fdc1b11f43d7d34794e
### feat(runtime): show a foreground delegate's tool calls in the parent turn (#11730)
- **Date:** 2026-12-11
- **Author:** Dan Gilles
- **Commit:** 4fe0cced0f92d7d130fbca06142229fb83ca739f
### feat(zerocode): confirm config deletion and reset (#11510)
- **Date:** 2026-12-11
- **Author:** Dan Gilles
- **Commit:** 0ae5995e72c1ad80e437039feff213a7b99fa5d4
### feat(gateway): hand off OIDC refresh grants during device enrollment (#13265)
- **Date:** 2026-12-11
- **Author:** Tidux
- **Commit:** 1f3f3cca4689c686c11c6410d6b4b826c2dd632f
### feat(skills): leave the built-in skills out unless a runtime profile turns them on (#13203)
- **Date:** 2026-12-11
- **Author:** JordanTheJet
- **Commit:** 23d4bbf035bf807259ebe32d1d7b5a0463b665c7
### docs(runtime): record the repeated-call closeout exception for #11868 (#12265)
- **Date:** 2026-12-10
- **Author:** CastelloBrancoTecnologia
- **Commit:** ced7fdb91557148ae5471e453d7caece72c0a101
### ci(landlock): pin tests to Ubuntu 24.04 (#13245)
- **Date:** 2026-12-10
- **Author:** CastelloBrancoTecnologia
- **Commit:** 8071131118ff79592ec1434090d9750eac600e62
### fix(tools): bound every web_search provider's response body (#13236)
- **Date:** 2026-12-10
- **Author:** mov-xound-glitch
- **Commit:** 3c0f2b5c49e81c38b97885f89e1f0da536c72093
### fix(providers): honor configured Gemini timeout_secs (#13229)
- **Date:** 2026-12-10
- **Author:** Leon-SK668
- **Commit:** d817e2964a3b25cd417a9d19d17f3c3a5dd6a9f2
### feat(gateway): give dashboard conversations generated topic titles (#13174)
- **Date:** 2026-12-10
- **Author:** JordanTheJet
- **Commit:** 61d8a1addc57f03ad4eff53037850b85e6624550
### fix(providers): honor Telnyx runtime proxy, timeout_secs, and positive max_tokens (#13227)
- **Date:** 2026-12-10
- **Author:** Leon-SK668
- **Commit:** f9a5b28b720b10a448a3fa5cd618ae68c203df5e
### fix(channels): handle WebSocket pings and silent stalls in DingTalk Stream listener (#13226)
- **Date:** 2026-12-10
- **Author:** Alix-007
- **Commit:** b57e1d9f752fd294576ec7070d963f112434e021
### fix(providers): honor OVH custom endpoint, timeout, and max_tokens (#13222)
- **Date:** 2026-12-10
- **Author:** Leon-SK668
- **Commit:** b9e5259b50efc6b69792cbb411faeb901d8f1088
... and more (showing recent 20 commits)

## Recent Releases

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
### v0.8.4
- **Date:** 2026-08-03
- **Description:** chore(release): bump version to v0.8.4 (#9648)

## Documentation Updates

- **crates/zeroclaw-runtime/AGENTS.md** - Updated: 2026-12-11
- **docs/book/src/zerocode/config.md** - Updated: 2026-12-11
- **docs/book/src/tools/overview.md** - Updated: 2026-12-11
- **docs/book/src/architecture/rpc-socket.md** - Updated: 2026-12-11
- **docs/book/src/architecture/decisions/ADR-017-inbound-authentication-and-principals.md** - Updated: 2026-12-11
- **docs/book/src/tools/choosing-a-tool-set.md** - Updated: 2026-12-11
- **docs/book/src/tools/skills.md** - Updated: 2026-12-11
- **docs/book/src/maintainers/ci-and-actions.md** - Updated: 2026-12-10
- **CHANGELOG-next.md** - Updated: 2026-12-10
- **docs/book/src/developing/web.md** - Updated: 2026-12-10
- **docs/book/src/gateway/web-dashboard.md** - Updated: 2026-12-10
- **docs/book/src/SUMMARY.md** - Updated: 2026-12-10
- **docs/book/src/providers/transcription.md** - Updated: 2026-12-10
- **docs/book/src/gateway/api.md** - Updated: 2026-12-10
- **docs/book/src/providers/catalog.md** - Updated: 2026-12-10
- **docs/book/src/architecture/logging.md** - Updated: 2026-12-10
- **docs/book/src/ops/observability.md** - Updated: 2026-12-10
- **.github/workflows/README.md** - Updated: 2026-12-10
- **docs/book/src/maintainers/labels.md** - Updated: 2026-12-10
- **docs/book/src/sop/fan-in/amqp.md** - Updated: 2026-12-10
- **docs/book/src/sop/fan-in/channel.md** - Updated: 2026-12-10
- **docs/book/src/sop/fan-in/filesystem.md** - Updated: 2026-12-10
- **docs/book/src/sop/fan-in/git.md** - Updated: 2026-12-10
- **docs/book/src/sop/fan-in/manual.md** - Updated: 2026-12-10
- **docs/book/src/sop/fan-in/mqtt.md** - Updated: 2026-12-10
- **docs/book/src/sop/fan-in/overview.md** - Updated: 2026-12-10
- **docs/book/src/setup/service.md** - Updated: 2026-12-10
- **.claude/skills/squash-merge/SKILL.md** - Updated: 2026-12-10
- **docs/book/src/channels/overview.md** - Updated: 2026-12-10
- **docs/book/src/channels/telegram.md** - Updated: 2026-12-10
- **docs/book/src/providers/custom.md** - Updated: 2026-12-10
- **docs/book/src/agents/multi-agent-setup.md** - Updated: 2026-12-10
- **docs/book/src/getting-started/index.md** - Updated: 2026-12-09
- **docs/book/src/getting-started/switch-from-hermes.md** - Updated: 2026-12-09
- **README.md** - Updated: 2026-12-09
- **docs/book/src/reference/feature-matrix.md** - Updated: 2026-12-09
- **docs/book/src/architecture/decisions/ADR-018-runtime-security-and-provenance.md** - Updated: 2026-12-09
- **docs/book/src/architecture/request-lifecycle.md** - Updated: 2026-12-09
- **docs/book/src/architecture/tool-execution-lifecycle.md** - Updated: 2026-12-09
- **docs/book/src/channels/acp.md** - Updated: 2026-12-09
- **docs/book/src/security/sandboxing.md** - Updated: 2026-12-09
- **docs/book/src/agents/delegation.md** - Updated: 2026-12-09
- **docs/book/src/tools/python-skills.md** - Updated: 2026-12-09
- **docs/book/src/developing/plugin-protocol.md** - Updated: 2026-12-09
- **docs/book/src/developing/how-plugins-work.md** - Updated: 2026-12-09
- **docs/book/src/plugins/index.md** - Updated: 2026-12-09
- **docs/book/src/security/model.md** - Updated: 2026-12-09
- **docs/book/src/ops/eval-harness.md** - Updated: 2026-12-08
- **.claude/skills/skill-creator/references/schemas.md** - Updated: 2026-12-08
- **docs/book/src/setup/freebsd.md** - Updated: 2026-12-06
- **docs/book/src/architecture/provider-routing-lifecycle.md** - Updated: 2026-12-06
- **docs/book/src/architecture/config-lifecycle.md** - Updated: 2026-12-06
- **docs/book/src/security/autonomy.md** - Updated: 2026-12-05
- **docs/book/src/providers/configuration.md** - Updated: 2026-12-05
- **docs/book/src/channels/matrix.md** - Updated: 2026-12-05
- **AGENTS.md** - Updated: 2026-12-05
- **docs/book/src/architecture/localization-catalog-lifecycle.md** - Updated: 2026-12-05
- **docs/book/src/maintainers/docs-and-translations.md** - Updated: 2026-12-05
- **docs/book/src/channels/email.md** - Updated: 2026-12-03
- **wit/v0/README.md** - Updated: 2026-12-02
- **docs/book/src/architecture/chat-call-inputs.md** - Updated: 2026-12-01
- **docs/book/src/hardware/subsystem.md** - Updated: 2026-12-01
- **docs/book/src/ops/cost-tracking.md** - Updated: 2026-12-01
