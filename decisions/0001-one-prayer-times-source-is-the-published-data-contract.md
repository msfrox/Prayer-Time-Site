# 0001 — One prayer-times source: the published ACJU files, made a contract

- **Status:** accepted, with Amendment 1 (2026-12-06, below: one address, and what a reader's copy must be). Accepted 2026-12-02 on Shehan's word (re-decide sitting RD16): built and live since November. The site's address is now `pray.sakina.lk` (moved 25 to 26 Nov); where the text says `pray.gear.lk`, read the new address. Was proposed — pending Shehan's answers (the S15 planning sheet, Q10 and Q11)
- **Date:** 2026-11-16
- **Applies to:** Prayer-Time-Site (the home of the data), Salah-board, the desktop's prayer
  popout (`the desktop bar's fetcher`), and any later faith app.

## Context

Three things use the ACJU prayer timetable today, and each gets it a different way:

| Consumer | How it gets the data today |
|---|---|
| pray.gear.lk (this repo) | `data/zoneNN-MM.json`, 156 files, fetched one at a time |
| Salah-board | a byte-identical copy in `display/data/`, copied by a PowerShell script |
| the desktop's prayer popout | reads this repo's `data/` folder off the laptop's disk, falls back to `https://pray.gear.lk/data/` |

Nobody calculates prayer times. The tables are transcribed from ACJU's PDF, are solar-based,
and repeat every year. They change only if ACJU revises them. The zone list also exists three
times (`data/zones.json`, inlined in `assets/js/pt-core.js`, and Salah-board's copy), and the
inlined copy already words zones 08 and 10 differently from `zones.json`.

The copies cannot tell whether they are current. If ACJU revises a table, or a typing mistake
is fixed here, Salah-board boards and the laptop keep the old numbers with no sign of it. For
a prayer timetable a silent wrong minute is the worst failure there is.

Three shapes were considered for "one source":

1. **A shared npm package** holding the data and the engine.
2. **A small API on Cloudflare Workers** that answers "times for zone X on date Y".
3. **The files that are already published**, turned into a versioned contract.

## Decision

**Option 3.** `https://pray.gear.lk/data/` is the one source. It becomes a contract:

1. **`data/manifest.json`** is the entry point. It carries:
   - `contract`: the shape version, starting at `1`. It changes only if a field is renamed or
     removed, which this ADR forbids without a new ADR.
   - `revision`: a date-based string, bumped whenever any table value changes
     (`2026-11-16.1`), with `revised` (ISO date) and `source` (`"ACJU"` plus the edition of
     the PDF the tables were transcribed from).
   - `files`: every file under `data/` with its SHA-256 and size.
2. **`data/SCHEMA.md`** and a JSON Schema describe the file shapes that exist today. Nothing
   is renamed. The prayer keys stay `fajr, sunrise, luhr, asr, magrib, isha`; times stay
   12-hour strings in Sri Lanka time.
3. **`data/zones.json` is the only zone list.** `pt-core.js` stops carrying its own copy
   (it keeps an inlined copy only as a generated block that a test compares to `zones.json`).
4. **Consumers sync, they do not link.** Each keeps its own local copy and refreshes it from
   the manifest: download only files whose checksum differs, verify every checksum, swap the
   set in one step, keep the previous set. A consumer that is offline keeps working on what it
   has. No consumer reads another repo's folder off the disk.
5. **A change to the data is a reviewed change**: the validation suite (card PT-2) passes,
   the manifest is regenerated, `revision` is bumped, and the commit says which ACJU edition
   or which correction it is.
6. **ACJU tables only.** No calculation methods. `source` exists so a second source could be
   added under a new ADR without breaking a consumer.

The engine (`pt-core.js`) is shared the same way: this repo owns it, it carries a version
constant, and Salah-board vendors an unmodified copy and keeps its iqamah logic in a separate
file (Salah-board ADR 0002).

## Why not the others

- **A Worker API** answers a question nobody has. There is nothing to compute, so the API
  would only re-serve these files, and it adds a service that can fail between a masjid's
  board and its timetable. This site's own principle 2 is "no server, no database". Salah-board
  must run with no internet and would bundle the data regardless.
- **An npm package** suits the two web apps but not the desktop's fetcher (Python) or a
  Salah-board with no build step. It also needs a registry or a git dependency for every
  consumer. A URL plus a checksum works from any language.

## Consequences

- One small file and one generator script are added here; the site itself is unchanged and
  stays build-free (the generator runs by hand or in a test, never in production).
- Salah-board gets a real update path and can show "timetable revision 2026-11-16.1" on its
  settings page.
- the owner's desktop no longer depends on a checkout of this repo being present on the laptop.
- The URL is now a promise. Moving the site off GitHub Pages must keep `/data/` and its
  permissive CORS header (`access-control-allow-origin: *`, confirmed 2026-11-16).
- If Shehan answers Q10 with "a Workers API", this ADR is superseded, but cards PT-1 and PT-2
  are still the first steps: an API would serve the same validated, versioned files.

## Amendment 1 — 2026-12-06: one address, and what a reader's copy must be

**Status: accepted 6 Dec 2026 on Shehan's word** (questions page, card PT9: "A. Accept all five
rules."). Nothing in the Decision above changes. This closes the gaps a read of all the readers
found on 6 Dec.

What was found. Every reader still holds a copy of the times, and point 4 says it should: a
board or a laptop must work offline. The copies are not the problem. Four of them had come
loose from the source:

| Reader | Its copy on 6 Dec | Gap |
|---|---|---|
| Desktop bar | `its cache`, revision `2026-11-26.3`, synced by itself (PT-R1, done) | on a first fill it still reads this repo's folder off the disk; it still lists pray.gear.lk |
| the desktop settings app, prayer page | none: reads `Prayer-Time-Site/data/` directly | breaks point 4; not in the ADR's reader list until now |
| Salah-board, a running board | `~/.config/salahboard/data/`, synced by itself from pray.sakina.lk (SB-11, SB-13, v0.11.0) | the live board is not on v0.11.0 yet |
| Salah-board, the set inside each release | `display/data/`, revision `2026-11-16.1` | two revisions behind: zone 05 (Feb, Apr, Jun, Sep, Nov) and zone 10 May carry the old wrong times. Zone 01, the live board's zone, is the same |

The rules added:

1. **One address.** The source is `https://pray.sakina.lk/data/`, entry point `manifest.json`.
   No reader lists a second address. pray.gear.lk's `/data/` is switched off once the live
   board runs v0.11.0 or later (card PT-7).
2. **A copy is a synced set, never a second source.** A reader's copy is the whole set of one
   published `revision`, kept with its manifest, checked by SHA-256, and never edited by hand.
   A reader can always say which revision it shows.
3. **One synced set per machine.** Where two programs on one machine show the times (the bar
   and the desktop settings app), one of them syncs and the other reads that set. On the desktop the
   bar's fetcher owns `its cache`; Settings reads it.
4. **Nothing reads this repo's folder off the disk**, first fill included. The only exception
   is a development override that is off unless an environment variable is set
   (`BRILLIANT_PRAYER_DATA`, Salah-board's `sync-data.py --from`).
5. **A copy shipped inside a release equals the published revision on release day.** The
   release steps check the bundled manifest against the live one and stop when it is behind.
   The vendored `pt-core.js` is refreshed by the same step.

Why not go further and remove the copies (every reader asks the site each time): a masjid's
board must show the right time with no internet, and so must a laptop on a plane. "Why not the
others" above still holds.

Cards: PT-7 here; SB-15 in Salah-board; R33 in the desktop bar; BS-27 in the desktop settings app.
