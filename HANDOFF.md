# HANDOFF — Prayer-Time-Site (2026-12-07)

Questions for Shehan are on the questions page (`q open "Prayer-Time-Site"`), not in this repo.
_Replace this file at the end of every session; git history keeps the old versions._

## State
- The project is done as a site (Shehan, 26 Nov). What is left is the data contract's last step, PT-7.
- Live data is revision `2026-11-26.3` on https://pray.sakina.lk/data/ (and still on pray.gear.lk/data/).
- ADR 0001 Amendment 1 (one address, one synced set per machine) was accepted 6 Dec (PT9). Its reader cards
  are all done: PT-R2 (Salah-board v0.11.1), PT-R3 (bar fetcher, sakina.lk only, live), PT-R4 (Settings
  reads the bar's set).

## Next
1. **PT-7** (Sonnet): PT10 answered 7 Dec (A: remove the data, keep the redirects). The change is built and
   checked on local branch `pt-7-gear-data-off` (not pushed). It waits on K29, due 13 Dec: merge and push it once
   the live board's log shows `timetable auto-check (https://pray.sakina.lk/data/)`.

## Checked
- 7 Dec 23:34: on the branch, `verify-site` both modes ok (gear folder has no `data/`), 87 tests pass. Live:
  pray.gear.lk is the redirect page and its `data/manifest.json` is still 200; pray.sakina.lk site and manifest 200.
- 7 Dec 20:42: the bar's feed runs from the desktop bar `main` (`BASE_URLS` = pray.sakina.lk only); last run
  20:39, `state.json` revision `2026-11-26.3`, `error: null`.
- 7 Dec 20:43, headless: the desktop settings app's `prayer_times.timetable('01', today)` matches the bar's
  `prayer-times.json` to the minute, revision `2026-11-26.3`. The Settings page itself was not opened.

## Held
- Open on the questions page: K37 (email ACJU about Nallur, PT-5),
  K39 (deploy the Worker on every push).

## Gotchas
- pray.sakina.lk is a Worker deployed by hand: `bash build/make-site.sh _site && npx wrangler deploy`
  (Shehan's Cloudflare login). A push to `main` deploys only pray.gear.lk (Pages, a redirect plus `/data/`).
- The repo is public.
- `data/`, `assets/`, `.github` may be mode 555: `chmod -R u+w` before switching branches.
- Zone files are `json.dumps(indent=2)` with no trailing newline; keep that byte form (readers compare checksums).
- Never commit the ACJU PDFs (public repo); `sources/` holds only their checksums.

## Resume
Continue Prayer-Time-Site according to /project-playbook — read ROADMAP.md and HANDOFF.md in Prayer-Time-Site, then
do PT-7 once K29 is done (`q answers --project Prayer-Time-Site`).
Model: opus · Effort: medium.
