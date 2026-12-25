# Roadmap: Prayer-Time-Site

A free prayer times site for Sri Lanka, and the published copy of the ACJU timetable data that
other apps sync from. The site was called final on 26 Nov 2026; what follows is small.

The guide to the other docs is in [README.md](README.md#where-to-look-next).

## Now

- Deploy the Worker so pray.sakina.lk has what is merged ([HANDOFF.md](HANDOFF.md)).
- Stop publishing `data/` on pray.gear.lk, once the last older reader has moved ([HANDOFF.md](HANDOFF.md)).
- Show Sri Lanka time wherever the visitor is ([decision 0003](decisions/0003-prayer-times-always-in-sri-lanka-time.md)): accepted, not on `main`.

## Next

- Confirm which Nallur zone 02 means, then correct the map: [Nallur override #12](https://github.com/msfrox/Prayer-Time-Site/issues/12)
- Choose the layout: [pick the winning layout #5](https://github.com/msfrox/Prayer-Time-Site/issues/5)
- Choose the colours: [pick the winning colour theme #1](https://github.com/msfrox/Prayer-Time-Site/issues/1)
- Then tidy the previews: [decide what to keep public or archive #6](https://github.com/msfrox/Prayer-Time-Site/issues/6)

## Later

- [Android app #3](https://github.com/msfrox/Prayer-Time-Site/issues/3)
- [iOS app #4](https://github.com/msfrox/Prayer-Time-Site/issues/4)

## Done

- Timetable site with zones, location, sharing and offline use, up to version 8.0.0.
- Data contract: manifest, schema, timetable checks, one zone list (17 Nov 2026).
- Moved to pray.sakina.lk; pray.gear.lk pages redirect (26 Nov 2026).
- Data rechecked against ACJU's current PDFs, six files corrected, Hanafi asr added to the data (26 Nov 2026).
- Security headers and a test-tool update merged (15 Dec 2026).
