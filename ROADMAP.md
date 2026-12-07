# Roadmap — Prayer-Time-Site (pray.sakina.lk)

**Project done (Shehan, 2026-11-26): the site as it is now is final.** Only the items at the top of the owner's notes remain open, and they are his.

One line per item. Read the doc named above each phase before starting it. Full cards are in
`TASKS.md`; history and how the site works are in `README.md`.

| To do this | Read |
|---|---|
| Anything | `HANDOFF.md`, then `README.md` "Design principles" |
| Change the data or how it is shared | `decisions/0001-one-prayer-times-source-is-the-published-data-contract.md` |
| Touch the layout or colours | `decisions/0002-one-layout-and-one-palette-pair-ship.md` |
| See what waits on Shehan | the questions page: `q open "Prayer-Time-Site"` |

## Shipped

v1 → v8.0.0: see the version history table in `README.md`.

## Phase 9 — the data contract (ADR 0001)

Makes this repo the one prayer-times source for the family (Salah-board, the owner's desktop).

| ID | What | Model | Status |
|---|---|---|---|
| PT-0 | Deploy an allowlisted `_site/`, not the repo root | Sonnet | done 2026-11-17 |
| PT-1 | `data/manifest.json`, schema, generator, manifest test | Sonnet | done 2026-11-17 |
| PT-2 | Validation suite over all 156 timetable files | Sonnet | done 2026-11-17 |
| PT-3 | One zone list; versioned, configurable `pt-core.js` | Sonnet | done 2026-11-17 |
| PT-5 | Nallur zone override | Sonnet | blocked on ACJU |
| PT-7 | Switch off the data on pray.gear.lk (ADR 0001 Amendment 1) | Sonnet | carded 2026-12-06; waits on the live board update and Shehan (PT10) |

## Phase 10 — the redesign (ADR 0002)

| ID | What | Model | Status |
|---|---|---|---|
| PT-4 | Promote the picked layout and palette; archive the rest; v9.0.0 | Sonnet | closed 2026-11-26 by Shehan: Ambient stays a Labs page, classic stays home, `build/pt-0-3` not merged |

## Requests out

| ID | What | Where | Status |
|---|---|---|---|
| PT-R1 | the desktop's prayer fetcher syncs from the manifest | the desktop bar (S7) | done and live (bar `716718b`, `843d647`) |
| PT-R2 | Release bundle carries the current revision; release refuses a stale one | Salah-board `SB-15` | done 2026-12-07: released as v0.11.1; the live board update is K29 (PT-7) |
| PT-R3 | Fetcher: no read of this repo's folder, one address | the desktop bar `R33` | done and live 2026-12-07 (bar `5fbad04`) |
| PT-R4 | Settings prayer page reads the bar's synced set | the desktop settings app `BS-27` | done 2026-12-07 (settings `1a282c5`), checked headless |

## Later

Android and iOS wrappers · lifting Orbit dial and Qibla compass as shared components.
