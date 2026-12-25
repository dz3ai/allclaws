# Nanobot - Multi-agent Research - Update Report

**Generated:** 2026-12-25 22:31:51
**Tracking Period:** 2026-12-19 to 2026-12-25

## Recent Commits

### feat(webui): refine reading typography hierarchy, prose measure, and fallback metrics (#7603)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 3ec4fff0c1708c7266233bc504dad4793fe6c43a
### fix(webui): merge completed background subagent branches back into the trunk (#7604)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 46056356b19367c9d49ecd1658f0badd21d575ed
### feat(webui): smoothly follow streaming replies after clicking Jump to bottom (#7596)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 68951c79901d6a3a3f71b02d15de1b5a7e7aedb9
### fix(gateway): clean up WebUI requests when the listener exits before shutdown (#7600)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** e415fedf92642ca7d6a2f9e62c478b125a6589fa
###  fix(ci): include tests that import changed test helpers (#7598)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 169f495956abb47dd4c5bf1d5b2b7f7489fca4c1
### fix(providers): preserve transient server errors in Responses streams (#7602)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 06721c282bcad1bc65379ce90fc2dcaecd95c912
### fix(mcp): avoid registering tools from cancelled discovery (#7599)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 70c21217ca439ccc1816eecff0f4375445b03748
### Report Mattermost bot identification failures as failed starts (#7601)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 462eefc4d7969fbbe1ab4918474d1f694cda18d2
### fix(agent): keep tool results when later rounds reuse call IDs (#7594)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 360db528cc8b7a34490ac9f7947fb5754ca61e4e
### Mark incomplete subagent results when waiting synchronously (#7595)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** b82259644f2f0d25a1e761954e7d36e88dc43d0f
### Stop held voice recordings on release after going offline (#7593)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** f99547527a61f643d817c33aea3c9793e29552fb
### feat(desktop): guide macOS installs with a paw trail to Applications (#7588)
- **Date:** 2026-12-25
- **Author:** Xubin Ren
- **Commit:** bb47d2a6cd759de1c6b15e8228e1b8fc47e94496
### fix(webui): render Markdown images with sandbox-prefixed paths (#7580)
- **Date:** 2026-12-25
- **Author:** york
- **Commit:** 06167486ec8dbb79df1f2db5334a691f1a95b94d
### perf(memory): avoid quadratic token recounts when compacting an oversized chat (#7587)
- **Date:** 2026-12-25
- **Author:** Xudong Han
- **Commit:** 5360108640ae0da610a87e45569f953e49225ae9
### test: remove zero-value non-existence assertions across test suites (#7586)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 07ec2c648bd34a730b98f50b84551e8b4194eed9
### fix(webui): use lowercase nanobot in component gallery tab title (#7585)
- **Date:** 2026-12-25
- **Author:** chengyongru
- **Commit:** 08ebcd9a385a34624db6b9b68d1187683beee76d
### feat(webui): redesign component gallery, prune stale previews, and add daily Pages deploy (#7583)
- **Date:** 2026-12-24
- **Author:** chengyongru
- **Commit:** 5793e3d0b581d580b45b901819645e7f563943c2
### fix(exec): stop blocking PowerShell display cmdlets in restricted mode (#7584)
- **Date:** 2026-12-24
- **Author:** Xudong Han
- **Commit:** ecc0eed856506f96e318e21fb28ecd4edb9292c5
### fix(cron): keep Dream run history across gateway restarts (#7582)
- **Date:** 2026-12-24
- **Author:** Shakewin
- **Commit:** 3206724e80cf76d65517cf3d95729273312a215b
### fix(webui): keep search hit feedback within message column (#7576)
- **Date:** 2026-12-24
- **Author:** wilen wang
- **Commit:** 7ef9e69611b443c6b53543145772734a899f651c
... and more (showing recent 20 commits)

## Architecture-Level Changes (candidates)

> Keyword-matched commit subjects — NOT verified. Classify each as a true
> architecture change (entry point / engine / directory structure /
> deployment shape) before promoting it into
> architecture/platform_comparison.md (EN + ZH); discard the rest.

- **feat(webui): redesign component gallery, prune stale previews, and add daily Pages deploy (#7583)** (5793e3d0, 2026-12-24)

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

- **desktop/docs/development.md** - Updated: 2026-12-23
- **desktop/docs/host-contract.md** - Updated: 2026-12-23
- **desktop/docs/beta-main-updates.md** - Updated: 2026-12-23
- **desktop/README.md** - Updated: 2026-12-23
- **desktop/README.zh-CN.md** - Updated: 2026-12-23
- **desktop/AGENTS.md** - Updated: 2026-12-23
- **desktop/docs/local-instance-coexistence.md** - Updated: 2026-12-23
- **desktop/docs/terminal-access.md** - Updated: 2026-12-23
- **desktop/resources/nanobot/README.md** - Updated: 2026-12-23
- **desktop/resources/uv/README.md** - Updated: 2026-12-23
- **COMMUNICATION.md** - Updated: 2026-12-23
- **SECURITY.md** - Updated: 2026-12-22
- **docs/configuration.md** - Updated: 2026-12-22
- **docs/webui.md** - Updated: 2026-12-22
- **.agent/navigation.md** - Updated: 2026-12-21
- **README.md** - Updated: 2026-12-21
- **nanobot/templates/agent/tool_contract.md** - Updated: 2026-12-21
