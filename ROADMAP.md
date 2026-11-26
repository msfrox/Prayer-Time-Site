# Roadmap — Prayer-Time-Site (pray.sakina.lk)

One line per item. Read the doc named above each phase before starting it. Full cards are in
`TASKS.md`; history and how the site works are in `README.md`.

| To do this | Read |
|---|---|
| Anything | `HANDOFF.md`, then `README.md` "Design principles" |
| Change the data or how it is shared | `decisions/0001-one-prayer-times-source-is-the-published-data-contract.md` |
| Touch the layout or colours | `decisions/0002-one-layout-and-one-palette-pair-ship.md` |
| See what waits on Shehan | the owner's notes |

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

## Phase 10 — the redesign (ADR 0002)

| ID | What | Model | Status |
|---|---|---|---|
| PT-4 | Promote the picked layout and palette; archive the rest; v9.0.0 | Sonnet | built on `build/pt-0-3`; live as Labs `/labs/ambient.html`; merge waits on Shehan's go |

## Requests out

| ID | What | Where | Status |
|---|---|---|---|
| PT-R1 | the desktop's prayer fetcher syncs from the manifest | the desktop bar (S7) | after PT-1 is live |

## Later

Android and iOS wrappers · lifting Orbit dial and Qibla compass as shared components.
