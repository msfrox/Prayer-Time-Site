---
title: "ADR 0003 — The site always shows Sri Lanka time"
status: accepted (the owner, 12 Dec 2026)
date: 2026-12-12
---

# ADR 0003 — The site always shows Sri Lanka time

**Status:** accepted 12 Dec 2026 (the owner). Recorded 12 Dec 2026.

## Sri Lanka time, or the visitor's clock?

The owner chose to always show Sri Lanka time, with a small note saying so (12 Dec 2026).

**Decision:** the countdown, "now" and the current-prayer state are computed in Asia/Colombo (+05:30) wherever the visitor
is, with a small "Sri Lanka time" note on the page. Salah-board vendors this code (`pt-core.js`) and follows. Follow-up:
branch `local/a2-sri-lanka-time`, held for the owner's look.
