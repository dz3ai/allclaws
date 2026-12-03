# Weekly Submodule Report — 2026-12-01

**Scope:** the 8 projects tracked by `scripts/track-agent-updates.sh` (`openclaw`, `nanoclaw`, `ironclaw`, `goclaw`, `zeroclaw`, `nanobot`, `clawteam`, `maxclaw`). The branch map in `docs/reports/submodule-branch-map.json` covers all 29 submodules; the other 21 are not part of this run.

**Window:** 2026-11-20 → 2026-12-01 (11 days — the window that closes November's tracking; per-day rates are given where the length differs from last week's 7).

**Data source:** `./scripts/track-agent-updates.sh --since "2026-11-20" --report-only`, fetching each project's mapped **active line** (not the default branch). Per-project detail: `docs/reports/<project>_2026-12.md` (the script names reports by run month; the `_2026-11` files remain the Nov 13 → 20 snapshot). All 8 fetches went clean over SSH — no ref corrections needed, as in the Nov 20 run.

## Summary

| Project | Active line | Commits (11d) | Releases in window | Status |
|---|---|---:|---|---|
| OpenClaw | `main` | 4,648 | **14 version tags**: `v2026.11.7` → `.13` (seven stable), `v2026.11.10-beta.2`/`.3`, `v2026.10.34` (October-line backport), `v2026.12.1-beta.1` → `.4`; plus 51 internal `release-publish/*` tags | active |
| ZeroClaw | `master` | 248 | — (still `v0.9.0`, 11-11) | active |
| NanoBot | `main` | 110 | `v0.4.2` (11-21) | active |
| NanoClaw | `main` | 24 | **`v2026.11.0` final (11-20)** | active |
| ClawTeam | `main` | 4 | — (README only) | docs-only |
| GoClaw | `dev` | 0 | — (head 11-19, `beta.250`) | quiet |
| IronClaw | `release/2026-08-26` | 0 | — (head still 09-29) | dormant |
| MaxClaw | `main` | 0 | — (head still 06-13) | dormant |

**Verdict:** OpenClaw averaged 422 commits a day (336 last week), peaked at 666 on Nov 30 — the busiest day in the November tracking windows — and shipped seven stable patches of the 11.x line in nine days, three of them inside two days. `v2026.11.10` is the feature release of the window: Deep Research, Knowledge and Browser handoff, with a changelog-declared 7,671 PRs and 349 contributors. The December train (`v2026.12.1-beta`) opened on Nov 27 and is already at beta.4. NanoClaw's `v2026.11.0` went final on Nov 20. NanoBot tagged `v0.4.2` and then redesigned WebUI session management and made workspace restriction the default for new profiles. ZeroClaw went from 21 commits to 248: OIDC refresh grants, and four breaking removals (`gemini_cli` retired, IRC and Twitch moved to registry plugins, root modules deleted). GoClaw, which cut four betas last week, went silent. The dormant two stayed dormant; ClawTeam touched READMEs only.

**Correction to the Nov 20 digest:** that report read `v2026.11.10-beta.1` as "the next train" because of the version jump. This window shows `.10` is the tenth patch of the 11.x line — a feature-sized one — and the next train is `v2026.12.1-beta`, which opened Nov 27. The Nov 20 digest also listed IronClaw's latest tag as `v0.21.0` (03-20); the project carries two tag schemes and its newest is `ironclaw-v1.4.1` (09-29), at the branch head.

## OpenClaw — `main` (4,648 commits, 14 version tags)

**Volume.** 422 commits a day, up from 336; the daily count climbs through the window from 172 (Nov 20) to 666 (Nov 30), with the last four full days at 590 / 505 / 566 / 666. 151 contributors; 4,402 of 4,648 subjects carry a PR number. Commit mix: 2,754 `fix` / 761 `test` / 294 `refactor` / 229 `improve` / 217 `chore` / 181 `feat` / 115 `perf` / 75 `docs` / 17 `ci`. The change from last week is `test`: 139 then, 761 now (20 → 69 a day).

**Releases.** Seven stable patches of the 11.x line in nine days — `v2026.11.7` (11-22), `.8` and `.9` (both 11-24), `.10` (11-25), `.11` (11-28), `.12` (11-29), `.13` (11-30) — plus two more `.10` betas (`.2` 11-23, `.3` 11-24), one October-line backport (`v2026.10.34`, 11-25) and the December train's first four betas (`v2026.12.1-beta.1` 11-27 → `.4` 12-01). The release automation added 51 internal `release-publish/*` tags alongside.

`v2026.11.10` is the feature release. Its highlights: **Deep Research** (a cited report across web sources and local documents, with passages quoted side by side when sources disagree and open questions listed under *Unresolved*); **Knowledge** (an opt-in local Markdown vault of people, projects, decisions and supporting excerpts, with automatic recall starting in shadow mode); **Browser handoff** (the user steps into the agent-controlled tab at sign-in walls, 2FA prompts and CAPTCHAs). Changelog-declared scale: 7,671 pull requests, 633 direct commits, 349 contributors. Quick Start now offers to keep the Gateway running as a background service, and GitHub Copilot joined the default provider list. `v2026.11.13` calls itself a reliability patch — 511 pull requests, 193 direct commits, 54 contributors — across models, updates, messaging, Web UI, automations, plugins, memory, native apps and security.

A structural note: none of the six tags checked (`11.7`, `11.9`, `11.10`, `11.13`, `10.34`, `12.1-beta.4`) is an ancestor of `main`. Releases are cut on a separate line carrying unsquashed history — 8,309 commits sit between the `.9` and `.10` tags, while about 770 landed on `main` over those two days. Knowledge shows up on `main` (34 commits); Deep Research and Browser handoff do not appear there under those names in this window. `main`'s log is not a release's contents.

**Themes on `main`:**

- **Native apps.** 34 `feat(ios)` commits: a native Settings set, a sidebar with pins and sessions grouped by what needs you, Talk in the composer card with a language choice, a system model picker with an effort bar, a Subagents sheet that can stop a run, tool rows that open a timeline, and command approval from a card. macOS got Tailscale sign-in on a saved Serve Gateway and Talk status chimes.
- **Sign-in and plans.** Google AI Ultra plan sign-in, completed from another computer, with its weekly end shown and a warning a day before it ends; purchased Codex credits used once the included quota is exhausted; usage and plan limits visible in the iOS app.
- **Notifications.** Delivery to Telegram with the reason stated when Telegram refuses; agent replies notified only in sessions involving you, never into the conversation they came from; inbox notifications to linked chat apps; members link their own chat accounts with a code from their profile.
- **Security and authority.** Short request credentials masked in HTTP debug captures; devices named before their token is revoked; read-requester authority checked once at admission; client-credential reads kept off the write lock; IMAP requires the authenticated From mailbox to match the allowlisted sender; Codex workspace sandbox failures explained with the Ubuntu host policy preserved; sandbox commands kept working when workspace scratch is not writable; auth-stranded model runtimes recovered at run admission.
- **CI cost.** 21 of the 115 `perf` commits are `perf(ci)` — reuse fixtures, build each runtime test graph once, skip lint graphs for unshared test changes.
- **Protocol-adjacent.** `feat(models): declare every Chat Completions compat default (#206936)` — relevant to our function-calling taxonomy, in which OpenClaw is classified native.

## NanoClaw — `main` (24 commits, 1 tag)

`v2026.11.0` went final on Nov 20 (#4508), one day after `rc.3` — closing the train the Nov 20 digest called imminent. The same day: `feat(release): let allowlisted maintainers approve their own stable publish (#4509)`. Everything after is post-release maintenance:

- **Agent images:** four stamped bumps (`v2026.11.0-2026112x…`, 11-20 → 11-30), and `ci(verify-agent-image): skip the size check when the old image can't be read`.
- **Setup and update:** `fix(update): say where a detached HEAD is and how to fix it`; `fix(setup): default the product-email question to no`; `fix(cli): add-mount --rw, so a read-write mount is expressible (--ro is currently a no-op)`; `fix(add-onecli): fail setup when gateway readiness rejects`.
- **Dependencies:** TypeScript 5.9.3 → 6.0.3, `@anthropic-ai/claude-agent-sdk`, `better-sqlite3`, `@clack/*`.
- **Docs:** `docs(readme): fix claims that no longer match main`.

## NanoBot — `main` (110 commits, 1 tag)

`v0.4.2` tagged Nov 21, with a one-click PyPI publish path in CI the same day. Then a WebUI-heavy sprint:

- **Session management redesign** — "Mission Control, Live Pulse bar, and Active Drawer" (#6761); active conversations in a stable, pinnable panel, pinned by default on desktop; the next actionable conversation opens after archiving; chat links preview on hover; edit and resend in the same session (#6323); a bespoke icon system replacing generic icons (#6872).
- **Workspace restriction by default** — `fix(config): restrict new profiles to their workspace by default`, with access chosen at profile creation and the restriction applied at setup rather than at runtime load. Also: downloaded Bun verified at its final cache path; empty final replies delivered as structured turn failures.
- **Platform** — MCP tool discovery from a connected server directory (#6824); direct and streamed SDK execution unified (#6789); localized command feedback for Telegram, Discord and Feishu; Hebrew translations; compacted thinking sessions recovered and Haiku 5.5 effort honored.
- **Performance** — snapshot LRU sized by effective memory; idle compaction scans kept off the foreground path; chat view preloaded on navigation intent; foreground commands separated from background session capacity.

## ZeroClaw — `master` (248 commits, no tag)

Nearly twelvefold last week's 21 commits, from 50 contributors, with no tag since `v0.9.0` (11-11). Mix: 126 `fix` / 40 `test` / 33 `feat` / 23 `docs` / 9 `refactor`.

- **OIDC refresh grants** — refresh and revocation requests added to enrollment (#12707 slice 1), grants held, sealed and stored in the certificate ledger (slices 2–3), and redeemed through a versioned state machine (slice 2b); untyped access tokens and declared JWKS claim names accepted; OAuth scopes configurable per provider. An OpenAI Codex device-code login flow landed (#12804).
- **Four breaking changes** — the `gemini_cli` model provider and coding tool retired (#12676, #12678); IRC and Twitch moved out of the binary into registry plugins (#12443); root modules nothing compiles against removed (#12616), with a follow-up deleting source files no crate compiles (#12615). The unused directory initializer and the unreachable Raspberry Pi LED tools went with them.
- **Security** — glob patterns for `file_read` path filtering (#11592); DNS-pinned direct transport enforced on multimodal/LinkedIn, browser `goto` validated and `git_operations` hardened (#12791); Telegram/QQ attachments read via cap-std handles and a Slack `block_actions` allowlist enforced (#12795); ChaCha20Poly1305 consumers unified (#12015); `zeroclaw estop` refused while no runtime path enforces it (#12491).
- **Providers and tools** — bf16.ai and Cheaper Inference providers; Parallel and Firecrawl as opt-in web-search providers; a typed API key and Grok Build 1.0 auth on `grok_cli`; Codex subscription usage shown in the CLI; an OpenRouter balance-reporting toggle.
- **Channels** — one-tap Matrix approval reactions; Telegram `trusted_groups` authorization, optional rich messages and configurable in-flight concurrency; email quoting the original message; WhatsApp Web poll votes read back as `[choice]` messages.
- **Runtime** — host-mediated agent wake dispatch (`dispatch.wake`); ACP runtime parity for WebChat policy, accounting and steering; stream-scoped cursors validated for session replay; pre-turn tool-elicitation hints behind a default-off flag.
- **Governance in git** — the `docs(runtime)` exception-record stream continues (a bounded Qwen video policy exception, the MCP OAuth entry-posture exception, a bounded managed HTTP credential write guard, a Core Team placement exception for session-ownership admission, a holding-crate exception for Discord peer routes); `docs(release): list all three release approval gates`; `feat(intake): require alternatives on the RFC form`.

## GoClaw — `dev` (0 commits)

No commits on the active line since Nov 19 (`v3.15.0-beta.250`). `origin/dev` is still the most recently updated remote branch (`main` last moved 09-15), so this is silence, not a branch move. Last week it cut four betas.

## ClawTeam — `main` (4 commits, documentation only)

`README.md`, `README_CN.md` and `README_TW.md` updated Nov 26, plus a Bilibili AI creator contest note Dec 1. No code.

## Dormant

- **IronClaw** — `release/2026-08-26`, head unchanged since 09-29; newest tag `ironclaw-v1.4.1` (09-29) at that head. (The repo also carries an older `v0.21.0` tag from 03-20 under a different naming scheme.)
- **MaxClaw** — `main`, head 06-13; latest tag `v0.1.2` (03-18).

## Cross-project notes

- **Release structure at OpenClaw.** Fourteen version tags across four lines (October backport, 11.x stable, the `.10` feature betas, the December train) and none of them on `main`. The release line and the development line have become separate histories; any tracking that reads `main` alone will undercount what a release contains.
- **Safe by default.** NanoBot restricts new profiles to their workspace by default; ZeroClaw adds `file_read` glob filtering, a Slack action allowlist, and refuses an `estop` command no runtime enforces; OpenClaw masks credentials in debug captures and checks read authority at admission. Three projects moved the safe state from an option to the default in the same window.
- **The bill reaches the CLI.** OpenClaw shows Google AI Ultra plan end dates, Codex credits after quota, and iOS plan limits; ZeroClaw shows Codex subscription usage and an OpenRouter balance toggle. October's "the bill becomes visible" theme has moved from the desktop UI into the terminal.
- **Codex as the common integration surface.** NanoClaw pinned Codex 0.169.0 last week; this week OpenClaw routes purchased Codex credits and explains Codex workspace sandbox failures, and ZeroClaw ships a Codex device-code login and a subscription-usage display. Every active harness is finishing its Codex path at once.
- **Removal as a release theme.** ZeroClaw's four breaking removals and OpenClaw's 294 `refactor` commits continue October's *deslop* pattern — the ecosystem's largest and its most security-conscious project are both deleting code in public.
- **Test volume.** OpenClaw's `test` commits rose fivefold week over week (139 → 761) while `fix` grew more slowly (1,616 → 2,754 for a 1.6× longer window). The ratio of test to fix commits moved from 0.09 to 0.28.
