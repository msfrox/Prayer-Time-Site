# Sri Lanka Prayer Times: ACJU official timetable

Prayer times for every district of Sri Lanka, from the timetables of the All Ceylon Jamiyyathul
Ulama (ACJU). For anyone in Sri Lanka, and for apps that want the same data as plain JSON.

Live at [pray.sakina.lk](https://pray.sakina.lk). The old address, pray.gear.lk, redirects there;
its `/data/` still answers for older readers. Free and non-commercial (see [License](#license)).

## What it does

| Area | Features |
|---|---|
| Times | All 13 ACJU zones: Fajr, Sunrise, Zuhr, Asr, Maghrib, Isha. Current prayer, live countdown, rollover to tomorrow's Fajr after Isha |
| Fasting | Imsak (2 minutes before Fajr) and Iftar (Maghrib) |
| Calendar | Gregorian and Hijri (Umm al-Qura, from the browser) dates, full monthly table, high-rise minute adjustments |
| Location | "Locate Me" tests your position against the zone polygons; within 8 km offshore it takes the nearest zone; far outside Sri Lanka it asks you to pick |
| Choosing | District list, remembered on the device; a first-visit prompt; `?zone=07&month=8` links |
| Sharing | Copy as text, the phone's share sheet, day and month image cards |
| Offline | A service worker keeps the page and the data you have already loaded |
| Previews | [Labs](https://pray.sakina.lk/labs.html) (other layouts) and [colour themes](https://pray.sakina.lk/designs.html) |

## Design principles

1. **No framework and no build step for the site.** Plain HTML, CSS and JavaScript. The scripts in
   `build/` assemble the folder to publish and maintain the data.
2. **No application server, no database.** The data is flat JSON in `data/`, served as static files.
   A very small Worker (`build/worker.js`) only maps extensionless paths to pages.
3. **Load only what is needed.** The zone list is inlined in `assets/js/pt-core.js`. The page fetches
   the month file it shows; `zones.geojson` (about 118 KB) is fetched only for "Locate Me".
4. **Location stays in the browser.** The chosen zone is kept in `localStorage` and coordinates are
   never sent anywhere. The pages do load Google Analytics, which collects usage data.
5. **Non-commercial and free.** No ads, no paywall.
6. **One source: ACJU.** Nothing is calculated. The tables are typed from ACJU's PDFs.
7. **The timetables repeat every year.** They follow the sun and so the Gregorian calendar. The
   `year` field in a data file is compilation metadata; the app shows the current year. The files
   change only if ACJU revises a timetable.

## Run it

Needs Node.js and, for a local server, Python.

```bash
npm ci                          # test dependencies only
npm test                        # vitest: engine, data files, manifest, zone list
python3 -m http.server 8788     # then open http://localhost:8788
bash build/make-site.sh _site   # assemble the folder that gets published
bash build/verify-site.sh _site # check it
```

The zone boundary tools need their own install: see [build/README.md](build/README.md).

## How it is built

| Path | What it holds |
|---|---|
| `index.html`, `sw.js`, `manifest.json` | The page, the service worker, the installable app manifest |
| `assets/js/pt-core.js` | Data, time logic, location, Qibla, Hijri; no DOM ([API](assets/js/PT-CORE.md)) |
| `assets/js/app.js` | The page on top of `pt-core.js`: rendering, events, sharing |
| `labs.html`, `labs/`, `ui-*.html`, `designs.html`, `design-N.html` | Preview layouts and colour themes |
| `data/` | The published timetable data ([format](data/SCHEMA.md)) |
| `build/` | Site assembly and checks, the Worker, manifest and zone boundary scripts |
| `tests/` | The vitest suite ([how it works](tests/README.md)) |
| `decisions/`, `docs/`, `sources/` | Decision records, research notes, checksums of the ACJU PDFs |

On load the page takes the zone from the link or from `localStorage`, fetches
`data/zoneNN-MM.json`, and renders from it. `build/make-site.sh` is an allowlist: a file is not
published until it is listed there.

## How it ships

Two hosts, two different steps.

| Host | What serves it | How it is updated |
|---|---|---|
| pray.sakina.lk (the site) | Cloudflare Worker with static assets, `wrangler.jsonc` | **By hand**, not on push: `bash build/make-site.sh _site && npx wrangler deploy` |
| pray.gear.lk (redirects and `/data/`) | GitHub Pages, `.github/workflows/pages.yml` | A push to `main`. Pages become redirects; `data/` is published unchanged |

A data change therefore needs both: the push, and the Worker deploy. After the deploy, compare
`https://pray.sakina.lk/data/manifest.json` with the file in the repo.

The deploy script replaces `__GIT_SHA__` in `sw.js` with the commit, which renews the cached page.
It also writes the response headers the Worker sends. In the repository settings, Pages > Source
must be "GitHub Actions".

The site version shown in the footer is `SITE_VERSION` in `assets/js/app.js` (semver).

### Secrets and bindings

| Name | Where | State |
|---|---|---|
| `ASSETS` | Worker asset binding in `wrangler.jsonc` | in the repo, not a secret |
| Cloudflare login | the machine that runs `wrangler deploy` | needed for that step; not stored in the repo |

No repository secret is used by the workflow.

## Updating prayer-time data

`data/manifest.json` is the contract other apps sync from; [data/SCHEMA.md](data/SCHEMA.md)
describes every file. A change to a table value is a reviewed change:

1. Edit the zone file from the ACJU PDF. Do not reformat or reorder anything else (JSON with
   2-space indent and no trailing newline): readers compare checksums.
2. `npm test` (the manifest test fails until step 3).
3. `npm run manifest -- --revision YYYY-MM-DD.N --revised YYYY-MM-DD`, plus `--edition "..."` if the
   PDF edition is new.
4. Commit with the reason: which edition, or which correction.

The ACJU PDFs are not committed; [sources/](sources/README.md) holds their checksums.

## Zones

| Zone | Districts |
|---|---|
| 01 | Colombo, Gampaha, Kalutara |
| 02 | Jaffna, Nallur |
| 03 | Mullaitivu (excluding Nallur), Kilinochchi, Vavuniya |
| 04 | Mannar, Puttalam |
| 05 | Anuradhapura, Polonnaruwa |
| 06 | Kurunegala |
| 07 | Kandy, Matale, Nuwara Eliya |
| 08 | Batticaloa, Ampara (excluding Padiyathalawa and Dehiattakandiya DS divisions) |
| 09 | Trincomalee |
| 10 | Badulla, Monaragala, Padiyathalawa and Dehiattakandiya DS divisions |
| 11 | Ratnapura, Kegalle |
| 12 | Galle, Matara |
| 13 | Hambantota |

The polygons are built from geoBoundaries district boundaries. Which "Nallur" zone 02 means is not
confirmed: it is probably a village division near Pooneryn, Kilinochchi, which the map currently
puts in zone 03 ([#12](https://github.com/msfrox/Prayer-Time-Site/issues/12)).

## Where to look next

| Doc | Read it when |
|---|---|
| [ROADMAP.md](ROADMAP.md) | You want to know what is planned |
| [HANDOFF.md](HANDOFF.md) | You are picking the work up |
| [data/SCHEMA.md](data/SCHEMA.md) | You read or change the data |
| [assets/js/PT-CORE.md](assets/js/PT-CORE.md) | You reuse the engine |
| [decisions/](decisions/) | You want the reason behind a choice |
| [docs/general/RESEARCH-INDEX.md](docs/general/RESEARCH-INDEX.md) | Before researching the data or its source |

## Credits

- **Prayer timetables:** the official work of the All Ceylon Jamiyyathul Ulama,
  [acju.lk](https://www.acju.lk). The page carries ACJU's own attribution of the calculations.
- **Boundaries:** [geoBoundaries](https://www.geoboundaries.org) (gbOpen, CC BY 4.0).
- **Typeface:** Plus Jakarta Sans (SIL Open Font License 1.1).
- **Build tools:** [Turf.js](https://turfjs.org), mapshaper, Node.js.

## License

Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International, see [LICENSE](LICENSE).
You may use, share and build on this project for non-commercial purposes if you give credit and
license your work under the same terms. Prayer timetables remain the property of ACJU; boundary
data is derived from geoBoundaries (CC BY 4.0). Honour their terms too.
