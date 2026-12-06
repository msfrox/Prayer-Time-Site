# HANDOFF — Prayer-Time-Site (2026-12-06)

Questions for Shehan are on the questions page (`q open "Prayer-Time-Site"`), not in this repo.
_Replace this file at the end of every session; git history keeps the old versions._

## State
- The project is done as a site (Shehan, 26 Nov). What is left is the data contract's loose ends.
- Live data is revision `2026-11-26.3` (ACJU's 2026-09-15 edition, `asrHanafi` on every day) on both
  https://pray.sakina.lk/data/ and https://pray.gear.lk/data/. The ACJU recheck branch is merged and pushed.
- **One prayer-time source: planned 6 Dec.** ADR 0001 already made the published files the one source and
  it is accepted. A read of every reader found four loose copies; **ADR 0001 Amendment 1** adds five rules
  (one address; a copy is a synced set; one synced set per machine; nothing reads this repo's folder; a
  release's bundled copy equals the published revision). Proposed, decided on default, not seen by Shehan (PT9).
- PT-R1 (the bar syncs from the manifest) is done and live. Salah-board SB-11 and SB-13 are in v0.11.0;
  the live board is not on v0.11.0 yet.

## Next
Cards from the plan, in the order they can run. The first three are independent and ready now:
1. **Salah-board `SB-15`** (Sonnet): re-bundle the current revision, add `sync-data.py --check-published` to the release steps.
2. **the desktop bar `R33`** (Sonnet): fetcher stops reading this repo's folder; pray.sakina.lk only.
3. **the desktop settings app `BS-27`** (Sonnet): the prayer page reads the bar's synced set.
4. **`PT-7` here** (Sonnet, last): switch off `/data/` on pray.gear.lk. Waits on the live board update (K29),
   R33 live, and Shehan's answer to PT10.

## Checked
- 6 Dec: both live manifests read `2026-11-26.3`; the bar's cache `current` is `2026-11-26.3`; Salah-board's
  bundled set is `2026-11-16.1` and differs from live in six files' times (zone 05 ×5, zone 10 May), zone 01 the same.
- Nothing was built or run this session: ADR amendment and cards only.

## Held
- 3 docs commits from before today plus today's are local, not pushed: the repo is public and a push to `main`
  runs the Pages deploy for pray.gear.lk. Docs only, so safe to push on Shehan's yes.
- Open on the questions page: PT9 (the amendment), PT10 (old pages when gear.lk's data goes), K37 (email ACJU
  about Nallur, PT-5), K39 (deploy the Worker on every push).

## Gotchas
- pray.sakina.lk is a Worker deployed by hand: `bash build/make-site.sh _site && npx wrangler deploy`
  (Shehan's Cloudflare login). A push to `main` deploys only pray.gear.lk (Pages).
- `data/`, `assets/`, `.github` may be mode 555: `chmod -R u+w` before switching branches.
- Zone files are `json.dumps(indent=2)` with no trailing newline; keep that byte form (readers compare checksums).
- Never commit the ACJU PDFs (public repo); `sources/` holds only their checksums.
- A fourth reader exists that older docs do not list: the desktop settings app's prayer page.

## Resume
Continue Prayer-Time-Site according to /project-playbook — read ROADMAP.md and HANDOFF.md in Prayer-Time-Site, then
run `q answers` for PT9 and PT10 and record them in ADR 0001 Amendment 1. PT-7 only when its three conditions hold.
Model: opus · Effort: medium.
