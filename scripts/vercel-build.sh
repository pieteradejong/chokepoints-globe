#!/usr/bin/env bash
# Vercel's build command (vercel.json). Copies the deployable files, and only those, into
# dist/: index.html, vendor/ and docs/preview.png (as /preview.png, the og:image). Then it
# stamps the deployed commit into dist/index.html as <meta name="build-commit">, which CI's
# `live` job polls for (dotfiles docs/deploy-pipeline.md §3). tools/ and the notes stay out
# of the bundle (docs/DECISIONS.md #1).
#
#   ./scripts/vercel-build.sh          build into dist/
#   OUT=/tmp/x ./scripts/vercel-build.sh   build somewhere else (test.sh does this)
#   ./scripts/vercel-build.sh --help   this text
set -euo pipefail
cd "$(dirname "$0")/.."

case "${1:-}" in
    -h|--help) sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    "") ;;
    *) echo "Unknown argument: $1 (try --help)" >&2; exit 2 ;;
esac

out="${OUT:-dist}"
sha="${VERCEL_GIT_COMMIT_SHA:-$(git rev-parse HEAD 2> /dev/null || echo unknown)}"
case "$sha" in
    unknown) ;;
    *[!0-9a-f]*|"") echo "unexpected commit sha: $sha" >&2; exit 1 ;;
esac

[ -f docs/preview.png ] || { echo "docs/preview.png missing (the og:image)" >&2; exit 1; }

rm -rf "$out"
mkdir -p "$out"
cp index.html "$out/index.html"
cp -R vendor "$out/vendor"
cp docs/preview.png "$out/preview.png"

sed -i.bak "s#<head>#<head>\\
<meta name=\"build-commit\" content=\"$sha\">#" "$out/index.html"
rm -f "$out/index.html.bak"
grep -q "<meta name=\"build-commit\" content=\"$sha\">" "$out/index.html" \
    || { echo "build-commit meta tag missing from $out/index.html" >&2; exit 1; }
echo "$out/ built for commit $sha"
