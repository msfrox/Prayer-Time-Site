#!/usr/bin/env bash
# Assemble the deployable site into _site/ from an explicit allowlist.
# An allowlist, not a blocklist: a new file in the repo is private until it is listed here.
# Used by .github/workflows/pages.yml and runnable locally: bash build/make-site.sh [outdir]
set -euo pipefail
cd "$(dirname "$0")/.."
OUT="${1:-_site}"

ALLOW=(
  index.html manifest.json sw.js CNAME
  labs.html designs.html
  ui-ambient.html ui-bento.html ui-journey.html ui-orbit.html ui-stories.html
  design-1.html design-2.html design-3.html design-4.html design-5.html
  assets data labs
)

rm -rf "$OUT"
mkdir -p "$OUT"
for p in "${ALLOW[@]}"; do
  [ -e "$p" ] || { echo "make-site: missing allowlisted path: $p" >&2; exit 1; }
  cp -R "$p" "$OUT/"
done
# cp -R keeps the read-only mode of assets/ folders; make the copy writable so it can be cleaned up
chmod -R u+w "$OUT"
# Docs that live beside allowlisted code (assets/js/PT-CORE.md) stay in the repo only. data/SCHEMA.md is part of the
# published contract: data/manifest.json lists it, so a reader fetching every listed file must find it.
find "$OUT" -name '*.md' -not -path "$OUT/data/SCHEMA.md" -delete

# Bust the service-worker shell cache on every deploy
SHA="${GIT_SHA:-$(git rev-parse --short HEAD)}"
sed -i "s/__GIT_SHA__/$SHA/g" "$OUT/sw.js"
# Cloudflare only (pray.sakina.lk); GitHub Pages ignores it and sends the same headers itself.
# Other origins read /data/ (the published contract), so it stays open to them.
# No Content-Security-Policy yet: index.html uses inline scripts/styles and Google Analytics, so one needs a nonce/hash pass first.
printf '/*\n  Access-Control-Allow-Origin: *\n  Cache-Control: public, max-age=600\n  X-Content-Type-Options: nosniff\n  Referrer-Policy: strict-origin-when-cross-origin\n  Permissions-Policy: geolocation=(self), camera=(), microphone=()\n' > "$OUT/_headers"
echo "make-site: $OUT built at $SHA"
