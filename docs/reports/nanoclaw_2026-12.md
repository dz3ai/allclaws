# NanoClaw - Lightweight Python Agent - Update Report

**Generated:** 2026-12-25 22:30:59
**Tracking Period:** 2026-12-19 to 2026-12-25

## Recent Commits

### fix(scheduling): keep legacy cron schedules working on cron-parser 5.10.7 (#4756)
- **Date:** 2026-12-24
- **Author:** Daniel Milliner
- **Commit:** 622e16e5cf9cb66bc9e1de95ed99dbd41c749f98
### feat(templates): accept Agent Plugins 1.1.0 plugins (#4745)
- **Date:** 2026-12-24
- **Author:** amit-shafnir
- **Commit:** 1b50de2dd9ac2765eae45c55aaa1a956db56037b
### fix(agent-runner): keep startup memory under each CLI's hook cap and tidy it in a background task (#
- **Date:** 2026-12-24
- **Author:** amit-shafnir
- **Commit:** e4c09dd491305621e9de27143abe63257ddeea53
### fix: keep a task in its thread when created after a host note (#4744)
- **Date:** 2026-12-24
- **Author:** hubert-e2e[bot]
- **Commit:** c752fff33ef89d1f32dec08e642887995a86a165
### feat(timezone): add per-session timezone resolver hook and per-task --timezone (#4740)
- **Date:** 2026-12-24
- **Author:** Daniel Milliner
- **Commit:** 007d69ca1791bd75509edebc8cd262697b50081d
### chore(release): v2026.12.0-beta.1 (#4730)
- **Date:** 2026-12-23
- **Author:** glifocat
- **Commit:** e501c28f824f071f2cf17a58c754f029fd597085
### fix(scheduling): pause a task series whose schedule cannot be read (#4738)
- **Date:** 2026-12-23
- **Author:** glifocat
- **Commit:** ffa18095725cafe432d48e5ef3433561241c513c
### fix(add-codex): let Codex choose the model when a group sets none (#4733)
- **Date:** 2026-12-22
- **Author:** glifocat
- **Commit:** b0137b463349acad0c51bcc3d1013f0aa6fee645
### fix(agent-runner): stop the harness-tag regex from backtracking exponentially (#4726)
- **Date:** 2026-12-22
- **Author:** glifocat
- **Commit:** 21cf35c06e9de76dc029a4a05387793a9034701f
### chore(deps): bump cron-parser from 5.5.0 to 5.10.7 (#4644)
- **Date:** 2026-12-22
- **Author:** dependabot[bot]
- **Commit:** 3e1c5c61c5a059eb34577ebe94174e373702550f
### chore: bump agent runtimes (Claude Code 2.1.352, Codex 0.179.0, OpenCode 1.19.6, Cursor SDK 1.6.1) a
- **Date:** 2026-12-22
- **Author:** glifocat
- **Commit:** 9b855eaf550e1ce26a9d16aac72fa6b148a52a80
### fix(add-codex): don't let a process that exits mid-listing keep old login homes (#4723)
- **Date:** 2026-12-22
- **Author:** glifocat
- **Commit:** ea814871187d9d09b49d3b9585fe6dbeb5da6802
### fix(agent-runner): answer each message in its own thread after /clear (#4159)
- **Date:** 2026-12-21
- **Author:** glifocat
- **Commit:** 8952f31ee11cc64fe0a03c4080d01b42e5b45a82
### fix(agent-runner): nudge a chat turn that ends with no answer (#4568)
- **Date:** 2026-12-21
- **Author:** glifocat
- **Commit:** 412a0ccb0522311202ebe9f374e47257ca9e1b6a
### fix: don't lose a message that arrives as an idle container is stopped (#4572)
- **Date:** 2026-12-21
- **Author:** glifocat
- **Commit:** ba76b6d50c854fee7b0d21b8749f1111da1f673d
### fix(add-codex): keep the turn open on an error Codex will retry (#4166)
- **Date:** 2026-12-21
- **Author:** glifocat
- **Commit:** 3b3c6977d44e99f42f90a62ab54495ee05f547cf
### fix(agent-runner): keep context beside a command pending (#4289)
- **Date:** 2026-12-21
- **Author:** glifocat
- **Commit:** 177d1d4769aa5b7fc6990b5739aa0c583cf71d8a
### fix(add-codex): keep sub-agent thread events out of the parent turn (#4165)
- **Date:** 2026-12-21
- **Author:** glifocat
- **Commit:** f13f7bd327431f2ba6ecee69e85271893fb2c0df
### agent-images: v2026.11.0 -> v2026.11.0-20261220T1830 (#4715)
- **Date:** 2026-12-21
- **Author:** nanoclaw-image-refresh[bot]
- **Commit:** a7658501af0a5f12c84283dfb09813a072504a66
### feat(tasks): add --top-level to post a task's replies outside its thread (#4711)
- **Date:** 2026-12-19
- **Author:** Daniel Milliner
- **Commit:** 14342e2297d4a2fc414a0f579c78954239553907
... and more (showing recent 20 commits)

## Recent Releases

### v2026.12.0-beta.1
- **Date:** 2026-12-23
- **Description:** Release v2026.12.0-beta.1
### v2026.11.0-rc.3
- **Date:** 2026-11-19
- **Description:** Release v2026.11.0-rc.3
### v2026.11.0-rc.2
- **Date:** 2026-11-18
- **Description:** Release v2026.11.0-rc.2
### v2026.11.0-rc.1
- **Date:** 2026-11-17
- **Description:** Release v2026.11.0-rc.1
### v2026.11.0-beta.4
- **Date:** 2026-11-17
- **Description:** Release v2026.11.0-beta.4

## Documentation Updates

- **docs/templates.md** - Updated: 2026-12-24
- **templates/README.md** - Updated: 2026-12-24
- **.claude/skills/add-cursor/SKILL.md** - Updated: 2026-12-24
- **.claude/skills/add-opencode/SKILL.md** - Updated: 2026-12-24
- **container/agent-runner/src/memory/templates/index.md** - Updated: 2026-12-24
- **container/agent-runner/src/memory/templates/system/definition.md** - Updated: 2026-12-24
- **docs/memory.md** - Updated: 2026-12-24
- **.claude/skills/add-ollama-tool/SKILL.md** - Updated: 2026-12-24
- **CLAUDE.md** - Updated: 2026-12-24
- **container/agent-runner/src/mcp-tools/scheduling.instructions.md** - Updated: 2026-12-24
- **docs/agent-runner-details.md** - Updated: 2026-12-24
- **docs/db-central.md** - Updated: 2026-12-24
- **docs/scheduled-tasks.md** - Updated: 2026-12-24
- **CHANGELOG.md** - Updated: 2026-12-23
- **.claude/skills/add-codex/SKILL.md** - Updated: 2026-12-22
- **.claude/skills/add-opencode/ARCHITECTURE.md** - Updated: 2026-12-22
