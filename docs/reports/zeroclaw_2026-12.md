# ZeroClaw - Zero-dependency Agent - Update Report

**Generated:** 2026-12-01 23:34:00
**Tracking Period:** 2026-11-20 to 2026-12-01

## Recent Commits

### refactor(parser): share incremental response parsing outside runtime (#12445)
- **Date:** 2026-12-01
- **Author:** Cherilyn Buren
- **Commit:** 631ca8f853b03e88644bc76eb66ebbed16347c3d
### docs(runtime): propose bounded Qwen video policy exception (#12671)
- **Date:** 2026-12-01
- **Author:** wenhaozhao
- **Commit:** 83a9415b7e16f07dde25e0615999dcead7c86f87
### fix(sop): seed cross-agent step channel handles (#12060)
- **Date:** 2026-12-01
- **Author:** lighthouse
- **Commit:** 1cc2db3352f21461f0a3524981d4648eab3e997b
### feat(providers): add bf16.ai model provider (#12696)
- **Date:** 2026-12-01
- **Author:** Fiend Saws
- **Commit:** a544b22bfd13d982610ff482bf2ed72d7f79e214
### docs(providers): document KiloCLI credential migration (#12829)
- **Date:** 2026-12-01
- **Author:** JordanTheJet
- **Commit:** b5070413afd358827c847dba26bb45c28955b568
### docs(release): list all three release approval gates (#12826)
- **Date:** 2026-12-01
- **Author:** JordanTheJet
- **Commit:** 4078b6f61e01b351345dab031bd21cb1447cee1b
### fix(channels): keep a route's API key with its route selection (#12701)
- **Date:** 2026-12-01
- **Author:** JordanTheJet
- **Commit:** 3cd3c6864dbb8e7ec27fe5211af2fcde379b3546
### refactor(core): delete source files no crate compiles (#12615)
- **Date:** 2026-12-01
- **Author:** JordanTheJet
- **Commit:** 8e8620efcd73c792d921870eacc145fe47076b6d
### fix(providers): carry the paired tool name on recovered tool results (#12704)
- **Date:** 2026-12-01
- **Author:** SwenChan
- **Commit:** 814f008fdc4727db5dbd59304a6d2c483b1fd95c
### feat(api): distinguish literal text and opaque conversation file references (#12821)
- **Date:** 2026-12-01
- **Author:** JordanTheJet
- **Commit:** b9ae2dd92b584627a38bb6712ace15987b4eaef1
### feat(api): validate stream-scoped cursors for session replay (#12820)
- **Date:** 2026-12-01
- **Author:** JordanTheJet
- **Commit:** 7a7d233844b70b1d135e79ac03735c44749d95e3
### fix(tools): refuse undeclared delegate arguments (#12679)
- **Date:** 2026-12-01
- **Author:** JordanTheJet
- **Commit:** 7935c75520abd3c93028138d61739d2630af08a6
### docs(runtime): record the MCP OAuth entry-posture exception (#12564)
- **Date:** 2026-12-01
- **Author:** Bohdan Chubuk
- **Commit:** 23ec112ad0472dafaa19f151f4c7d8ee93b7070f
### refactor(providers): centralize capability contracts and implementations (#12444)
- **Date:** 2026-12-01
- **Author:** Cherilyn Buren
- **Commit:** 9483196e078244ad911f11812e67431b521cf03d
### feat(tools): add Parallel as an opt-in web search provider (#12406)
- **Date:** 2026-12-01
- **Author:** George Pickett
- **Commit:** 89f1a9b69dcb96b47c107bf4fe40f504c5ee388f
### fix(parser): keep quoted close tags inert on closed and unclosed tool_call wrappers (#12787)
- **Date:** 2026-11-30
- **Author:** Tidux
- **Commit:** 4b3e1d8466afe707c4ada9e8b594cdb78cb09056
### fix(security): enforce DNS-pinned direct transport on multimodal/LinkedIn, validate browser goto, ha
- **Date:** 2026-11-30
- **Author:** Tidux
- **Commit:** a494b7057c22b377e228f5eeab7fbd7cc16f8086
### fix(plugins): require distinct native-builder provenance before deserializing .cwasm (#12789)
- **Date:** 2026-11-30
- **Author:** Tidux
- **Commit:** 2bc8bccb90e0c32e1b3f0ad894ec8e4f3d98c0fa
### feat(plugins): add host-mediated agent wake dispatch (dispatch.wake) (#12440)
- **Date:** 2026-11-30
- **Author:** Tidux
- **Commit:** b1ba4786f9e833feeedce4db2b06001681662f91
### fix(memory): forward ScannedMemory::store_with_options_and_agent and verify SQLite/Postgres deletion
- **Date:** 2026-11-30
- **Author:** Tidux
- **Commit:** 5389e8d28ddcc1fb3a518fcd089de54e1945fb96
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

- **docs/book/src/SUMMARY.md** - Updated: 2026-12-01
- **docs/book/src/architecture/response-parsing.md** - Updated: 2026-12-01
- **crates/zeroclaw-runtime/AGENTS.md** - Updated: 2026-12-01
- **docs/book/src/providers/catalog.md** - Updated: 2026-12-01
- **docs/book/src/maintainers/ci-and-actions.md** - Updated: 2026-12-01
- **docs/book/src/maintainers/release-runbook.md** - Updated: 2026-12-01
- **docs/book/src/maintainers/labels.md** - Updated: 2026-12-01
- **docs/book/src/agents/delegation.md** - Updated: 2026-12-01
- **docs/book/src/architecture/provider-capabilities.md** - Updated: 2026-12-01
- **docs/book/src/tools/overview.md** - Updated: 2026-12-01
- **docs/book/src/_snippets/plugin-build-component.md** - Updated: 2026-11-30
- **CHANGELOG-next.md** - Updated: 2026-11-30
- **docs/book/src/_snippets/plugin-manifest-fields.md** - Updated: 2026-11-30
- **docs/book/src/developing/plugin-protocol.md** - Updated: 2026-11-30
- **docs/book/src/plugins/writing-a-tool-plugin.md** - Updated: 2026-11-30
- **.gemini/style-guide.md** - Updated: 2026-11-30
- **.github/workflows/README.md** - Updated: 2026-11-30
- **.github/workflows/master-branch-flow.md** - Updated: 2026-11-30
- **CONTRIBUTING.md** - Updated: 2026-11-30
- **docs/book/src/contributing/testing.md** - Updated: 2026-11-30
- **docs/book/src/getting-started/index.md** - Updated: 2026-11-30
- **docs/book/src/getting-started/quickstart.md** - Updated: 2026-11-30
- **docs/book/src/getting-started/zerocode.md** - Updated: 2026-11-30
- **docs/book/src/maintainers/skills.md** - Updated: 2026-11-30
- **docs/book/src/reference/feature-matrix.md** - Updated: 2026-11-30
- **docs/dashboard-mcp-per-field-todo.md** - Updated: 2026-11-30
- **docs/maintainers/excision-v0.8.0-incidents.md** - Updated: 2026-11-30
- **docs/maintainers/excision-v0.8.0-line-count-report.md** - Updated: 2026-11-30
- **docs/maintainers/utf8-truncation-audit-7828.md** - Updated: 2026-11-30
- **docs/superpowers/plans/2026-09-21-zerocode-session-root-selection.md** - Updated: 2026-11-30
- **docs/superpowers/specs/2026-09-21-zerocode-session-root-selection-design.md** - Updated: 2026-11-30
- **memory/merge-notes-first_model_provider.md** - Updated: 2026-11-30
- **tests/manual/telegram/testing-telegram.md** - Updated: 2026-11-30
- **docs/book/src/channels/matrix.md** - Updated: 2026-11-30
- **docs/book/src/security/authentication.md** - Updated: 2026-11-30
- **docs/book/src/agents/filesystem.md** - Updated: 2026-11-30
- **docs/book/src/agents/multi-agent-setup.md** - Updated: 2026-11-30
- **docs/book/src/providers/openai-codex-subscription.md** - Updated: 2026-11-30
- **docs/book/src/channels/overview.md** - Updated: 2026-11-30
- **docs/book/src/channels/telegram.md** - Updated: 2026-11-30
- **docs/book/src/architecture/config-lifecycle.md** - Updated: 2026-11-30
- **docs/book/src/reference/env-vars.md** - Updated: 2026-11-30
- **docs/book/src/channels/email.md** - Updated: 2026-11-30
- **docs/book/src/providers/configuration.md** - Updated: 2026-11-30
- **docs/book/src/zerocode/secure-transport.md** - Updated: 2026-11-29
- **docs/book/src/setup/container.md** - Updated: 2026-11-29
- **docs/book/src/channels/chat-others.md** - Updated: 2026-11-29
- **docs/book/src/channels/social.md** - Updated: 2026-11-29
- **.claude/skills/github-pr-review-session/SKILL.md** - Updated: 2026-11-26
- **.claude/skills/pr-architecture-check/SKILL.md** - Updated: 2026-11-26
- **.claude/skills/pr-architecture-check/references/arch-checklist.md** - Updated: 2026-11-26
- **docs/book/src/architecture/logging.md** - Updated: 2026-11-26
- **docs/book/src/developing/tool-inventory.md** - Updated: 2026-11-26
- **docs/book/src/gateway/api.md** - Updated: 2026-11-26
- **docs/book/src/zerocode/overview.md** - Updated: 2026-11-24
- **docs/book/src/security/identity-providers.md** - Updated: 2026-11-24
- **docs/book/src/architecture/runtime-composition.md** - Updated: 2026-11-24
- **docs/book/src/architecture/runtime-state-and-persistence.md** - Updated: 2026-11-23
- **docs/book/src/sop/syntax.md** - Updated: 2026-11-23
- **docs/maintainers/audit-policy.md** - Updated: 2026-11-23
- **docs/book/src/channels/mattermost.md** - Updated: 2026-11-23
- **docs/book/src/zerocode/running.md** - Updated: 2026-11-23
- **docs/book/src/ops/service.md** - Updated: 2026-11-23
- **docs/book/src/hardware/raspberry-pi-setup.md** - Updated: 2026-11-23
- **scripts/README.md** - Updated: 2026-11-23
- **docs/book/src/sop/decision-models.md** - Updated: 2026-11-23
- **docs/book/src/zerocode/remote.md** - Updated: 2026-11-23
- **docs/book/src/providers/streaming.md** - Updated: 2026-11-23
- **docs/book/src/tools/mcp.md** - Updated: 2026-11-23
- **docs/book/src/developing/web.md** - Updated: 2026-11-23
- **docs/book/src/contributing/rfcs.md** - Updated: 2026-11-21
- **docs/book/src/channels/whatsapp.md** - Updated: 2026-11-21
- **docs/book/src/architecture/decisions/ADR-017-inbound-authentication-and-principals.md** - Updated: 2026-11-21
- **docs/book/src/architecture/decisions/index.md** - Updated: 2026-11-21
- **.claude/skills/zeroclaw/SKILL.md** - Updated: 2026-11-21
- **.claude/skills/zeroclaw/references/cli-reference.md** - Updated: 2026-11-21
- **docs/book/src/getting-started/yolo.md** - Updated: 2026-11-21
- **docs/book/src/philosophy/security-first.md** - Updated: 2026-11-21
- **docs/book/src/security/model.md** - Updated: 2026-11-21
