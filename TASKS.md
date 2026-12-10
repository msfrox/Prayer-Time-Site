# Tasks — Prayer-Time-Site

> **Frozen 10 Dec 2026.** Every card in this file is now an issue on `msfrox/Prayer-Time-Site`, word for word;
> `docs/issue-map.md` maps each old id to its number. Don't edit this file: new work, bugs and ideas are
> GitHub issues. It is kept as it was, for history.

Cards run in this order. Each is tagged with the model that builds it; effort is `medium`
unless the card says otherwise. Decisions are in `decisions/`; cards point to them instead of
repeating them. Planned 2026-11-16 (S15); the questions behind the "BLOCKED"
cards are in the owner's notes.

House rules for every card: no framework and no build step for the site itself; prayer keys
are `fajr, sunrise, luhr, asr, magrib, isha` and are never renamed; no AI attribution in
commits; work on a branch, because **a push to `main` deploys the pray.gear.lk redirect, and the site at pray.sakina.lk needs `npx wrangler deploy`**.

---

### PT-0 — Deploy only the site, not the repo            [Sonnet] · effort medium · ~30 min
**Status 2026-11-17:** Done (`41753aa`; allowlisted `_site/` via `build/make-site.sh`). Taken from the commits, 2026-11-21 docs pass; the card's own Done-when was not re-run.
Why: `.github/workflows/pages.yml` uploads the whole repo root (`path: '.'`), so `BACKLOG.md`,
`TASKS.md`, `HANDOFF.md`, the owner's notes, `decisions/`, `tests/` and `build/` are all served
publicly at the site the moment they reach `main`.
Context to read: `.github/workflows/pages.yml`, README "Repository structure".
Do: make the workflow assemble a `_site/` folder from an explicit allowlist (`index.html`,
`manifest.json`, `sw.js`, `CNAME`, `assets/`, `data/`, and the preview pages that are still
live) and upload that. Keep the git-SHA injection into `sw.js` working. An allowlist, not a
blocklist, so a new doc is private by default.
Done when: the workflow file builds `_site/` from the allowlist; running the same copy steps
locally gives a folder with no `.md` file, no `tests/`, no `build/`, no
`decisions/`, no `node_modules/`; `sw.js` in `_site/` has no `__GIT_SHA__` placeholder after
the inject step; every path in `sw.js`'s cache list exists in `_site/`.
Don't: merge to `main` yourself; Shehan merges. Don't drop `CNAME`.

### PT-1 — The data contract: manifest and schema        [Sonnet] · effort medium · ~1.5 h
**Status 2026-11-17:** Done (`5e45e90`; manifest, schema, checksum test). Taken from the commits, 2026-11-21 docs pass; the card's own Done-when was not re-run.
Why: consumers need to know whether their copy of the timetable is current (ADR 0001).
Context to read: `decisions/0001-…`, README "Updating prayer-time data", `data/zones.json`,
one `data/zoneNN-MM.json`, `tests/README.md`.
Do: add `build/make-manifest.js` (Node standard library only) that writes `data/manifest.json`
with `contract: 1`, `revision`, `revised`, `source`, and `files` (path, sha256, bytes) for
every file under `data/` except the manifest itself, in sorted order so the output is stable.
Write `data/SCHEMA.md` (plain-language description of `manifest.json`, `zones.json`,
`zoneNN-MM.json`, `zones.geojson`) and `data/schema/*.schema.json`. Add a vitest test that
fails if the manifest does not match the files on disk. Add `npm run manifest`. Make
`sw.js` treat `manifest.json` as data (stale-while-revalidate), not shell. Document the
"how to change the data" steps in README, replacing the current "Updating" section's last
paragraph. First `revision` is `2026-11-16.1`; `source.edition` is whatever the existing files'
`year`/`source` fields support, and "unknown — confirm with Shehan" if they do not say.
Done when: `npm test` passes and includes the manifest test; editing one digit in any zone
file makes that test fail; `node build/make-manifest.js` run twice gives a byte-identical
file; `data/manifest.json` lists 158 files (156 zone files, `zones.json`, `zones.geojson`).
Don't: rename or reformat any existing data file (the checksums are the point, and Salah-board
has byte-identical copies today). Don't add a build step to the site.

### PT-2 — Validate the timetable itself                 [Sonnet] · effort medium · ~1.5 h
**Status 2026-11-17:** Done (`ac7f5ad`; the one flagged value is in BUGS.md). Taken from the commits, 2026-11-21 docs pass; the card's own Done-when was not re-run.
Why: the tables were typed in by hand from a PDF. A wrong minute is invisible until someone
prays by it. Nothing checks the values today (`build/validate.js` checks zone polygons only).
Context to read: `decisions/0001-…` point 5, one zone file, `tests/`.
Do: a vitest suite over all 156 files that checks: the right number of days for the month
(February has 29 entries or the leap-day rule is documented); `date` strings are in order and
match the month; every time parses; `fajr < sunrise < luhr < asr < magrib < isha` on every
day; no prayer moves more than 2 minutes between consecutive days, including across month
ends and from 31 December to 1 January; `zone`, `monthNum`, `districts` agree with
`zones.json`; neighbouring-zone sanity is NOT checked (zones legitimately differ).
Done when: `npm test` runs the suite; every failure it finds is listed in a new `BUGS.md`
with file, date, value and the neighbouring days' values.
Don't: "fix" a value the suite flags. ACJU's PDF is the source; a flagged value goes in
`BUGS.md` and the owner's notes for Shehan to check against the PDF. If the suite finds more
than about 20 problems, stop and report: the 2-minute rule is probably wrong, not the data.

### PT-3 — One zone list, and a versioned engine         [Sonnet] · effort medium · ~1 h
**Status 2026-11-17:** Done (`1ca41ca`). Taken from the commits, 2026-11-21 docs pass; the card's own Done-when was not re-run.
Why: `assets/js/pt-core.js` inlines its own zone list, which already words zones 08 and 10
differently from `data/zones.json`; and Salah-board needs to vendor the engine unmodified
(ADR 0001, Salah-board ADR 0002).
Context to read: `assets/js/pt-core.js` (top 40 lines and the public `PT` object),
`data/zones.json`, `tests/`.
Do: make `data/zones.json` the truth. Keep the inlined list (it saves a request) but mark it
as a generated block and add a test that compares it with `zones.json`; fix the wording to
match. Add `PT.VERSION` and a header line giving the version. Let `DATA_BASE` be overridden
(`PT.configure({ dataBase })`) so a consumer can point it at its own folder. Write
`assets/js/PT-CORE.md`: the public API in one page, and the rule "consumers copy this file
unmodified and extend it from a second file".
Done when: `npm test` passes with the new comparison test; the test fails if one district
name is changed in either place; `PT.VERSION` exists; the live page and all `ui-*`/`design-*`
pages still load data (check each file still references the same global and paths).
Don't: change any function's behaviour or signature. Don't convert to ES modules: every page
loads it with a plain `<script>` tag.

### PT-4 — Promote the picked layout and palette          [Sonnet] · effort medium · ~3 h
**Status 7 Dec 2026:** dropped: Shehan closed it on 26 Nov (e430ff4); Ambient stays a Labs page, the classic page stays home, `build/pt-0-3` is not merged.
**Earlier status 2026-11-18:** Partly done. On `main`, Ambient v9 is live as a Labs page, `/labs/ambient.html` (`1e3b3ee`, `7916f11`); `/` is still the classic v8 page. The full swap (Ambient as `/`, `classic.html`, v9.0.0) is built on branch `build/pt-0-3` (`9762ea1`, pushed, not merged). Waits on Shehan's go after he tries Labs on his phone. Taken from the commits, 2026-11-21 docs pass.
**CLOSED 2026-11-26 (Shehan's call, in chat: "prayer time, however it is right now, on prayer time is okay. So close everything on prayer time.").** Ambient stays a Labs page, the classic page stays home, and `build/pt-0-3` is not merged (the branch is kept, nothing deleted).
Why: closes the two picks open since June (ADR 0002).
Context to read: `decisions/0002-…` (the feature list in point 1 is the acceptance test),
`BACKLOG.md`, the picked `ui-*.html`, `assets/css/designs-base.css` + the picked
`designN.css`, `index.html`, `assets/js/app.js`.
Do: follow ADR 0002. Build the picked layout into `index.html` on top of `pt-core.js`; carry
over every section the experiment lacks from the current page; fold the picked palette into
tokens in `assets/css/style.css` with a derived dark (or light) partner; move every preview
page and its CSS into `archive/` and remove the footer links; bump to v9.0.0 with a README
history row; update the PT-0 allowlist.
Done when: every item in ADR 0002's feature list is present (tick them off in the commit
body); a script-computed contrast ratio is ≥ 4.5:1 for every text/background token pair in
both themes (list the pairs and ratios in `HANDOFF.md`); `npm test` passes; page weight for a
cold load stays under 130 KB raw excluding fonts (README "Performance" table updated);
`archive/` is absent from `_site/`.
Don't: claim it looks right. Say "not seen on a screen, needs Shehan's look" and give him the
branch preview steps. Don't delete the previews. Don't merge to `main`.

### PT-5 — Nallur override                                [Sonnet] · effort low · ~20 min
**BLOCKED on ACJU's answer (the owner's notes).**
Why: ACJU lists "Nallur" under Zone 02; it is probably the Nallur GN division in Poonakary DS,
not Nallur in Jaffna town. Until confirmed it sits in Zone 03.
Context to read: README "Deferred", `build/build-zones.js` `OVERRIDES`, `build/README.md`.
Do: add the override, regenerate `zones.geojson`, rerun `validate.js` and `accuracy-sweep.js`,
regenerate the manifest and bump `revision`.
Done when: `validate.js` passes with a new Nallur test point; manifest test passes.
Don't: do this on a guess.

### PT-6 — Move the site to the sakina.lk domain                [Sonnet] · effort medium · ~2 h
**Status 7 Dec 2026:** done (7ea1572): pray.sakina.lk serves the site and data, pray.gear.lk redirects, docs and share texts point at the new host. Left, each on its own card: the optional deploy on push is K39; switching off gear.lk's data is PT-7.
Earlier status: **step 1 done 2026-11-25** (host from Shehan: "use pray.sakina.lk … use Wrangler"). https://pray.sakina.lk is live: Worker `prayer-time-site` (static assets from `build/make-site.sh`, `wrangler.jsonc`, `build/worker.js`), deployed with `bash build/make-site.sh _site && npx wrangler deploy`. Share texts say pray.sakina.lk. pray.gear.lk stays on GitHub Pages, unchanged. **Superseded 2026-11-26 (Shehan): "shall we just add a redirect to pray.gear.lk and make pray.sakina.lk the only one" → "Yes, redirect pages"** (replaces the earlier "keep both for now. retire after about 6 months."). pray.gear.lk pages now redirect to the same path on pray.sakina.lk (`build/make-gear-redirect.sh`, run only in `pages.yml`; CI checks it with `verify-site.sh --gear`); `/data/` keeps answering there. The old address retires fully once the Salah-board reads from pray.sakina.lk (card in Salah-board TASKS.md). **Docs repointed 2026-11-26** (README, SCHEMA.md, ROADMAP, TASKS, the owner's notes, Labs/designs pages; ADR 0001 is history and keeps the old URL). **Worker deploy on push: not set up.** The only workflow is `pages.yml` (gear.lk redirect); the Worker is deployed by hand. Recommended and decided on default (26 Nov), not seen by Shehan: keep the manual deploy for now (`bash build/make-site.sh _site && npx wrangler deploy`), since a push to `main` then cannot ship a broken site to the real host.
**Left, needs Shehan:** (1) deploy the Worker once so the repointed Labs/designs text is live: run the command above from this repo (wrangler needs his Cloudflare login). (2) Optional, to deploy on push: create a Cloudflare API token (template "Edit Cloudflare Workers"), add it as repo secret `CLOUDFLARE_API_TOKEN` and the account id as `CLOUDFLARE_ACCOUNT_ID` (Settings → Secrets and variables → Actions), then ask for a `deploy-worker` job: checkout, `bash build/make-site.sh _site`, `bash build/verify-site.sh _site`, `npx wrangler deploy` (cloudflare/wrangler-action@v3), on push to `main`. (3) PT-R1 readers (the owner's desktop fetcher, Salah-board) move to pray.sakina.lk/data/, then gear.lk retires.
Why: Shehan, 25 Nov 2026: the site is fine as it is; "only thing is, we have to move that to the Sakina.lk domain".
Context to read: `CNAME`, `README.md`, ADR 0001 (the published data contract), every `pray.gear.lk` reference (pt-core.js, app.js, SCHEMA.md), PT-R1 (the desktop bar's fetcher).
Do: agree the host name with Shehan (e.g. `pray.sakina.lk`); set up the domain (Cloudflare: Shehan); change the references; pages on `pray.gear.lk` redirect (2026-11-26), and keep its `data/manifest.json` and data files answering until every reader has moved.
Done when: the new host serves the site and data, the old one redirects without breaking the data readers or the installed app (service worker scope), tests pass.
Needs Shehan: the host name, DNS, and the deploy (a push to `main` deploys).
Don't: change the layout or the look.

### PT-7 — Switch off the data on pray.gear.lk             [Sonnet] · effort low · ~30 min
Status 2026-12-07: **built** (`d439f69`, local branch `pt-7-gear-data-off`, not merged, not pushed); waits on question K29 (Shehan updating the live board). Left: merge and push after K29, update the gear.lk line in `data/SCHEMA.md` (then regenerate the manifest), run the Done-when checks.
Shehan, 7 Dec 2026 (question PT10): "A. Remove only the data from pray.gear.lk; its pages keep sending people to pray.sakina.lk." The card he answered said: "Only after you update the live board (card K29). Nothing is switched off before that." K29 the same day: "I will do it this week."
Earlier status 2026-12-06: carded, waits on Shehan (PT10, K29).
Why: ADR 0001 Amendment 1, rule 1: one address. pray.gear.lk still answers `/data/` only so older board versions keep getting timetable updates.
Context to read: ADR 0001 Amendment 1; `build/make-gear-redirect.sh`; `.github/workflows/pages.yml`; `build/verify-site.sh --gear`; the PT-6 status above.
Do: only after all three are true: (1) Shehan has updated the live board and its server log shows `timetable auto-check (https://pray.sakina.lk/data/)` (Salah-board SB-11's last step); (2) the desktop bar R33 is live; (3) Shehan has answered PT10. Then, per his answer: either the gear.lk build stops shipping `data/` and keeps the page redirects, or Pages is switched off and the DNS record removed (the second is Shehan's hands: repo settings and DNS). Update `verify-site.sh --gear`, README, SCHEMA.md and the PT-6 status so nothing says gear.lk serves data.
Done when: `curl -sI https://pray.gear.lk/data/manifest.json` is not a 200; `https://pray.sakina.lk/data/manifest.json` still is; the bar's `its cache's state.json` shows a clean check after the switch; `npm test` and `verify-site` pass.
Don't: switch it off while boards on a version before v0.11.0 still read it: they would stop getting timetable updates and say nothing. Don't touch pray.sakina.lk's `/data/` or its CORS header.

---

## Requests to other repos

### PT-R1 — the desktop's fetcher syncs from the manifest   [Opus] · effort medium · ~1 h
For `the desktop bar` (card belongs in the desktop's tracker under S7, the `prayer` feed).
Why: `the fetcher` reads `Prayer-Time-Site/data/` off the disk, so
the desktop's prayer times depend on a git checkout being present and current (ADR 0001).
Do: keep a cache at `its cache`; on a timer (daily is plenty) fetch
`https://pray.sakina.lk/data/manifest.json` (pray.gear.lk/data/ answers too until retired), download files whose SHA-256 differs, verify, swap
atomically, keep the previous set; read only from the cache; keep `BRILLIANT_PRAYER_DATA` as a
development override; put the manifest `revision` in the published `prayer-times.json`.
Done when: with no Prayer-Time-Site checkout and no network, the popout still shows times
from the cache; a corrupted download is rejected and the old set stays.
Depends on: PT-1 merged and live.
**Status 2026-12-06: done and live** (found built during the the owner's desktop close-out; this line was never written): the desktop bar `716718b` (synced from the manifest into `its cache`, SHA-256 checked, whole-set swap, previous set kept, `revision` published) and `843d647` (pray.sakina.lk first, pray.gear.lk as the stand-in). `test/test_prayer_fetch.py` 21/21, including "no checkout and no network shows the cached times" and "a corrupted download is rejected and the old set stays". Live: the cache's current set is `2026-11-26.3`, `prayer-times.json` says `dataSource: cache`, last check clean. gear.lk can retire once Salah-board reads sakina.lk too.

The readers' side of ADR 0001 Amendment 1 (6 Dec 2026). The full cards live in the readers' repos; these are pointers only.

### PT-R2 — Salah-board bundles the current revision (`SB-15`)
Status 2026-12-07: **done, released as Salah-board v0.11.1** (`3a1abcf`, merged `9de5a48`, Shehan's SB15-1 "A. Merge, tag v0.11.1 now", 6 Dec). The release bundle is `2026-11-26.3` and `sync-data.py --check-published` refuses a bundle behind the published revision. Updating the live board is tracked under PT-7.
Do: bundle the current revision in the release, and the release steps refuse a bundle that is behind.

### PT-R3 — the desktop bar's fetcher: no read of this repo's folder, one address (`R33`)
Status 2026-12-07: **done and live** (the desktop bar `5fbad04`, on `main`). The feed unit runs `the desktop bar's fetcher` from the checkout, so `main` is what runs: `BASE_URLS` is pray.sakina.lk alone and `CHECKOUT` is gone. Looked 7 Dec 20:42: the last run was 20:39, `state.json` shows revision `2026-11-26.3` with `error: null`, and `prayer-times.json` is dated 2026-12-07. (the desktop bar's own R33 Status line still says "not merged", which is stale; that is for its lane.)
Do: the fetcher stops reading this repo's folder on a first fill and lists pray.sakina.lk only.

### PT-R4 — the desktop settings app's prayer page reads the bar's synced set (`BS-27`)
Status 2026-12-07: **done** (the desktop settings app `1a282c5`, pushed; Settings runs from its checkout, so it is live at the next launch). Checked headless 7 Dec 20:43, no window: `prayer_times.timetable('01', 2026-12-07)` gives revision `2026-11-26.3` and 4:48 / 6:10 / 12:04 / 3:25 / 5:56 / 7:10, the same as the bar's `prayer-times.json`. The page itself was not opened (live desktop).
Do: the prayer page reads the bar's synced set, not this repo's folder.

## Later (not carded)

- Android and iOS wrappers (README "Upcoming").
- Show Hanafi asr (a setting on the site, Salah-board or bar): the data carries `asrHanafi` on
  every day since revision `2026-11-26.3`; nothing displays it yet.
- Lifting the Orbit dial and the Qibla compass as reusable components (a design system
  web kit) once PT-4 has archived them.
