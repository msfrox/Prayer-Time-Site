# Handoff: Prayer-Time-Site, 2026-12-26

## State

- **pray.sakina.lk** was deployed on 26 Dec from `0364f71` (the WhatsApp and email buttons, and the
  `nosniff`, referrer and permissions headers from `db15e24`). Only documentation has changed since.
- **pray.gear.lk** is current with `main`: a push publishes it.
- Data revision `2026-11-26.3` on both hosts, the same as the repo.
- Finished work sits on local branches that are **not pushed and not merged**, held for the owner's
  look. They are not on GitHub:

| Branch | What it does |
|---|---|
| `local/a2-sri-lanka-time` | Sri Lanka time everywhere (decision 0003); also carries the month-end fix |
| `local/a2-month-end` | A page left open past a month end errors every second instead of reloading |
| `local/a2-hijri-share` | The share text for a picked day prints today's Hijri date |
| `local/a2-offline-data` | Keeps the chosen zone's 12 months for offline use |
| `local/a2-home-375-contrast` | Contrast, keyboard scrolling and minimum text size on small screens |
| `local/a2-ci-tests` | Runs the tests on push and pull request |
| `local/a2-readme-zones` | README wording; superseded by the 25 Dec rewrite, can be dropped |
| `pt-7-gear-data-off` | pray.gear.lk publishes redirects only, no `data/` |

## Next

1. After the owner's look, rebase and merge the branches above. Not tried against today's `main`.
2. `pt-7-gear-data-off`: merge only after the display board that still reads pray.gear.lk has been
   updated to read pray.sakina.lk. Its issue (#15) is closed, but the change is not on `main`. When
   it merges, correct the pray.gear.lk lines in `data/SCHEMA.md` (then regenerate the manifest) and
   in the README.

## Checked

- 25 Dec, on `fe4beea`: `npm ci` (0 vulnerabilities), `npm test` 87 passed, `make-site.sh`,
  `verify-site.sh` (both modes) ok, `sync-zones.js` and `make-manifest.js` changed nothing, a local
  server answered 200 for the page and the manifest.
- Live, by `curl`: both hosts and their manifests. On 26 Dec, after the deploy: the three headers, the
  service worker's label `0364f71` and data revision `2026-11-26.3` on pray.sakina.lk.
- Not checked: the WhatsApp button on a real phone, location, sharing, offline use, the zone boundary scripts,
  whether the display board has been updated.

## Held

- Merging the local branches, and the data switch-off: the owner.
- Which Nallur: an answer from ACJU (#12).

## Gotchas

- A push to `main` does not update pray.sakina.lk.
- The repository is public.
- Zone files keep their byte form (2-space JSON, no trailing newline); readers compare checksums.
- Never commit the ACJU PDFs.
- `TASKS.md`, `BUGS.md` and `BACKLOG.md` are frozen; work is tracked in GitHub issues.

## Resume

Read ROADMAP.md and HANDOFF.md, then take the first item under Next that the owner has cleared.
