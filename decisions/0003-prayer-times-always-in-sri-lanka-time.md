---
title: "ADR 0003 — The site always shows Sri Lanka time"
status: accepted (Shehan, 12 Dec 2026, questions page)
date: 2026-12-12
---

# ADR 0003 — The site always shows Sri Lanka time

**Status:** accepted 12 Dec 2026 (Shehan, questions page). Recorded 12 Dec 2026 by away package 580.

## PT-TZ1: show Sri Lanka time always, or the visitor's clock?

Card: "Prayer times: show Sri Lanka time always, or the visitor's clock?". Answer: "A. Always Sri Lanka time, with a small
note saying so." (Shehan, 12 Dec 2026, questions page).

**Decision:** the countdown, "now" and the current-prayer state are computed in Asia/Colombo (+05:30) wherever the visitor
is, with a small "Sri Lanka time" note on the page. Salah-board vendors this code (`pt-core.js`) and follows. Follow-up:
package 243 item 3 (local branch, public repo, held for his look).
