# Nanobot - Multi-agent Research - Update Report

**Generated:** 2026-12-19 21:14:47
**Tracking Period:** 2026-12-13 to 2026-12-19

## Recent Commits

### feat(agent): fit output budgets to the model and remaining context (#7457)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** f465d6f41b0737b8c3c3904eec3cc82c9be30749
### fix(webui): keep the Sunset landscape continuous behind chat messages (#7461)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** ba1045c06b5112fb2ab2a7aed74c59d8b5db2299
### refactor: remove verified dead paths and reuse the chat history cursor (#7458)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** a930a0868966c0a49a4e9a406e74910a522148c8
### fix(webui): use overlay scrollbars for subagent reply previews (#7459)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** 42cdf57ae3aaa5eedcb47e7135bb396361616df5
### fix(webui): preserve message height when search results scroll into view (#7462)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** 0e180ee33679ffee1924afc09eca076c94460ac1
### fix(webui): clear the Dream override when deleting its model preset (#7136)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** 9b763a894f7acda2318f30b8e4c8fe7724ca81a0
### fix(dream): leave skill trigger placement to skill-creator (#7456)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** 8ea84ec6580e735a7c1b67a999736976c5aabfc5
### fix(webui): keep provider keys off fallback endpoints during model discovery (#7133)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** 48f930afbd0c5643a69965df1715ef45bd0cae88
### fix(webui): keep usage, updates, marketplace and automations visible on return (#7453)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** 07a145ba79dddea2dd0f49adae25caa01e10ffa2
### build: isolate desktop inputs from core packaging and PyPI releases (#7367)
- **Date:** 2026-12-19
- **Author:** Xubin Ren
- **Commit:** 6c1ea39ca1b590d6e8783fcb56274130ed5b1cf4
### fix(webui): shorten keyboard navigation to overview topics and actions (#7455)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** 3e9fdda4c309166c383281a37c73b464bb267d2f
### fix(webui): make overview topic titles clickable across the full row height (#7454)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** 28456aee3380f030b5ef07a7d9f1364bb5c75358
### feat(qq): stream direct text replies by default (#7439)
- **Date:** 2026-12-19
- **Author:** chengyongru
- **Commit:** f8c2ae6ec20a1f7b4fe3f4d4ac86ea34a190de1f
### feat(desktop): import local chats and model settings (#7387)
- **Date:** 2026-12-19
- **Author:** Xubin Ren
- **Commit:** 456b9f13553211a47c36cb315a2aa386b711c332
### feat(webui): integrate Hero composer with Liquid Glass overview panel (#7452)
- **Date:** 2026-12-18
- **Author:** chengyongru
- **Commit:** c2b1094361c64d41396d6178823c305e731b2413
### fix(webui): find assistant replies and long prompts with Ctrl+F (#7450)
- **Date:** 2026-12-18
- **Author:** chengyongru
- **Commit:** 4f401cf9203e82a4d1db61196e2d7a7c67693717
### feat(clock,webui,tui): enrich clock tool presentation in ReasoningShell and TUI (#7446)
- **Date:** 2026-12-18
- **Author:** chengyongru
- **Commit:** 3f1d937ba752fbdad07771b4a6502705e500a9bb
### fix(webui): replace automated trigger copy and fallback badges with icons (#7451)
- **Date:** 2026-12-18
- **Author:** chengyongru
- **Commit:** 56f280f1d9721c975d7b58bc06560a71a096173f
### feat(webui): extend theme style backdrops to settings and management pages (#7449)
- **Date:** 2026-12-18
- **Author:** chengyongru
- **Commit:** 80ef5b09eb8ae4816f6edcc1dad84d80677130da
### chore(agent): expand navigation maps and guard guidance and boundary drift (#7443)
- **Date:** 2026-12-18
- **Author:** chengyongru
- **Commit:** 9b6462702ac5306a4ef4bd37bf12ac1504882c20
... and more (showing recent 20 commits)

## Architecture-Level Changes (candidates)

> Keyword-matched commit subjects — NOT verified. Classify each as a true
> architecture change (entry point / engine / directory structure /
> deployment shape) before promoting it into
> architecture/platform_comparison.md (EN + ZH); discard the rest.

- **fix(webui): fix settings auto-save lock, toast migration, capabilities, appearance, skills, and token usage UX (#7413)** (5d9ef0ba, 2026-12-17)
- **fix(webui): fix Overview batch/touch UX, search/rename/pairing/remote flows, and workbench split switcher (#7408)** (422f7adc, 2026-12-17)

## Recent Releases

### v0.5.1
- **Date:** 2026-12-15
- **Description:** release: prepare nanobot 0.5.1
### v0.5.0
- **Date:** 2026-12-07
- **Description:** test(release): preserve package initializer bytes on Windows
### v0.4.2
- **Date:** 2026-11-21
- **Description:** ci: publish accepted releases to PyPI in one click
### v0.4.1
- **Date:** 2026-11-06
- **Description:** v0.4.1
### v0.4.0
- **Date:** 2026-10-28
- **Description:** nanobot v0.4.0

## Documentation Updates

- **docs/configuration.md** - Updated: 2026-12-19
- **docs/providers.md** - Updated: 2026-12-19
- **nanobot/templates/agent/dream.md** - Updated: 2026-12-19
- **docs/guides/qq-ai-agent.md** - Updated: 2026-12-19
- **docs/webui.md** - Updated: 2026-12-19
- **.agent/gotchas.md** - Updated: 2026-12-18
- **.agent/navigation.md** - Updated: 2026-12-18
- **tui/README.md** - Updated: 2026-12-18
- **webui/COMPONENTS.md** - Updated: 2026-12-18
- **webui/README.md** - Updated: 2026-12-18
- **ICONS.md** - Updated: 2026-12-15
- **tests/verification/async-session-stop/README.md** - Updated: 2026-12-15
- **webui/src/icons/README.md** - Updated: 2026-12-15
- **docs/architecture.md** - Updated: 2026-12-17
- **docs/automations.md** - Updated: 2026-12-17
- **docs/chat-commands.md** - Updated: 2026-12-17
- **docs/cli-reference.md** - Updated: 2026-12-17
- **docs/concepts.md** - Updated: 2026-12-17
- **docs/guides/deploy-nanobot-gateway.md** - Updated: 2026-12-17
- **docs/releasing.md** - Updated: 2026-12-17
- **docs/troubleshooting.md** - Updated: 2026-12-17
- **nanobot/templates/HEARTBEAT.md** - Updated: 2026-12-17
- **nanobot/templates/agent/cron_check.md** - Updated: 2026-12-17
- **nanobot/templates/agent/cron_reminder.md** - Updated: 2026-12-17
- **nanobot/templates/agent/cron_result.md** - Updated: 2026-12-17
- **nanobot/templates/agent/cron_result_batch.md** - Updated: 2026-12-17
- **nanobot/templates/agent/evaluator.md** - Updated: 2026-12-17
- **nanobot/templates/agent/subagent_announce.md** - Updated: 2026-12-17
- **nanobot/templates/agent/tool_contract.md** - Updated: 2026-12-17
- **nanobot/templates/prompts/README.md** - Updated: 2026-12-17
- **docs/chat-apps.md** - Updated: 2026-12-16
- **docs/ci.md** - Updated: 2026-12-16
- **nanobot/skills/image-generation/SKILL.md** - Updated: 2026-12-15
- **COMMUNICATION.md** - Updated: 2026-12-15
- **webui/verification/gateway-requests/README.md** - Updated: 2026-12-15
- **docs/guides/configure-model-fallback.md** - Updated: 2026-12-15
- **docs/provider-cookbook.md** - Updated: 2026-12-15
- **webui/verification/gateway-connection/README.md** - Updated: 2026-12-15
- **nanobot/templates/agent/subagent_system.md** - Updated: 2026-12-15
- **webui/verification/turn-sync/ATTACH-RECONCILIATION.md** - Updated: 2026-12-15
- **README.md** - Updated: 2026-12-15
- **docs/release-archive.md** - Updated: 2026-12-15
- **nanobot/templates/agent/repeated_command.md** - Updated: 2026-12-14
- **THIRD_PARTY_NOTICES.md** - Updated: 2026-12-14
