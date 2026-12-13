# Nanobot - Multi-agent Research - Update Report

**Generated:** 2026-12-13 20:23:19
**Tracking Period:** 2026-12-12 to 2026-12-13

## Recent Commits

### perf(webui): request stream snapshots only on transcript mount and reconnect
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** 22100b5316565119d5257312cc49d20d5a8ff122
### fix(webui): restore in-progress replies when a chat reconnects
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** c558dd6eed9842caad182e904c95f7c45cb8750b
### fix(mcp): handle invalid output schemas and missing structured results without retrying
- **Date:** 2026-12-13
- **Author:** Xubin Ren
- **Commit:** 19ef1f4eafdaab537c65a5adfedef6a843bb5a51
### fix(mcp): avoid reconnecting on invalid tool output
- **Date:** 2026-12-13
- **Author:** Xubin Ren
- **Commit:** 361d2d93367dca4511dbe63e175c775ba594147c
### fix(webui): invalidate ThreadWelcomeMark cached bounds on sibling layout shifts
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** a133082ab5a45c2cc8ea26351117a6347e7385a5
### fix(webui): scroll TokenUsageCard to latest week in RTL locales
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** a1e15697e633c4d5a6e7b232e61bab978d15579f
### fix(webui): preserve safe-area-inset-top for local ToastViewport
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** c4f11e804b8975811eddbdd9513af8f2b5dabc61
### fix(webui): prevent desktop settings search blur when clicking popover scrollbar or padding
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** f125d5a31face8e5bca3f62f83b5887254a6840d
### fix(webui): allow switching optional-key providers to keyless endpoints
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** d02d098c6c45d8cc94c62a30299c384e86663d53
### fix(webui): measure live-tail proximity against contentEndTop in ThreadViewport
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** 2247c7709c5e2aae167289e4c4bdc1abb2ad0110
### fix(webui): scroll to contentEndTop on smooth scroll-to-bottom navigation
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** c9f64e6939ec5ed2ba1828ab944ea740621440b5
### fix(tui): invalidate connection tests when provider inputs change
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** d03b0af24e6dc1c7d1a6eec8d9ffd5011a07a9c7
### fix(tui): update active session title from sidebar state when cached list is stale
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** 4a5fa2c37cdd0ee9cc4865dd980575bcdc52a911
### fix(tui): guard active session metadata adoption in refreshSessionMenu
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** 80b0efd6ceea5c3a5be985ecf78fa5ee949ef35a
### fix(tui): include api, headers, and query in provider connection test payload
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** 94ebe995067b12b82a1061551c51c2f54c43b512
### fix(mcp): preserve oauthClientMetadataUrl during WebUI JSON import
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** 2b1687015c5011d7ef8c0fbc3cd208aa192171fe
### fix(tools): allow Latin-1 fallback when reading SVG files as text
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** 535c86bb17b2c497407a655f4b1ca7ed72833d57
### fix(agent): treat SVG attachments as text references instead of image input
- **Date:** 2026-12-13
- **Author:** chengyongru
- **Commit:** 5491f07ae543e2072cf9b99c8a08efa6efc5fe02
### perf(session): reduce copy overhead for growing recovery checkpoints
- **Date:** 2026-12-13
- **Author:** Xubin Ren
- **Commit:** 4c15ff1f6d345eb898058855106f1abfbe412f49
### perf(tui): avoid idle redraws and release finished tool events
- **Date:** 2026-12-13
- **Author:** Xubin Ren
- **Commit:** 7008428ed683975441eacb8ff770f4e27a7cecb4
... and more (showing recent 20 commits)

## Recent Releases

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
### v0.3.5
- **Date:** 2026-09-16
- **Description:** nanobot v0.3.5

## Documentation Updates

- **docs/websocket.md** - Updated: 2026-12-13
- **nanobot/templates/agent/mcp_servers.md** - Updated: 2026-12-12
- **docs/configuration.md** - Updated: 2026-12-12
