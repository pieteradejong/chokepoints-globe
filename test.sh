#!/usr/bin/env bash
# test.sh — every check in one place. Exit 0 = green.
#   ./test.sh
# Steps: shell, secrets, js (node --check, vendor/ excluded), html (element ids, vercel.json),
#   lanes (tools/check_land.py),
#   build (scripts/vercel-build.sh into a temp dir: build-commit stamped, nothing but the site).
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in
    -h|--help) sed -n '2,6p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    "") ;;
    *) echo "Unknown option: $1 (see ./test.sh --help)" >&2; exit 2 ;;
esac

echo "== shell"
for f in ./*.sh scripts/*.sh; do bash -n "$f"; /bin/bash -n "$f"; done
if command -v shellcheck >/dev/null 2>&1; then
    shellcheck -S warning ./*.sh scripts/*.sh
else
    echo "shellcheck not installed — syntax-checked only (brew install shellcheck)"
fi

echo "== secrets"
tracked="$(git ls-files | grep -E '(^|/)\.env(\..+)?$' | grep -vE '\.env\.(example|template)$' || true)"
if [ -n "$tracked" ]; then
    echo "env files must never be tracked:"; echo "$tracked"; exit 1
fi
echo "no tracked env files"

echo "== js"
n=0
while IFS= read -r f; do
    [ -n "$f" ] || continue
    node --check "$f"
    n=$((n + 1))
done <<< "$(git ls-files '*.js' '*.mjs' | grep -v '^vendor/' || true)"
echo "$n file(s) parse"

echo "== html"
[ -f index.html ] || { echo "index.html missing" >&2; exit 1; }
echo "index.html present"
# Every getElementById target must exist: one missing id (#r-bulk) threw at load and stopped
# the whole inline script, controls and render loop included, from the first commit on.
missing="$(comm -23 \
    <(grep -o "getElementById('[^']*')" index.html | sed "s/.*('\(.*\)')/\1/" | sort -u) \
    <(grep -o ' id="[^"]*"' index.html | sed 's/ id="\(.*\)"/\1/' | sort -u))"
[ -z "$missing" ] || { echo "getElementById on ids index.html never defines: $missing" >&2; exit 1; }
echo "every getElementById target exists"
python3 -c 'import json,sys; json.load(open(sys.argv[1]))' vercel.json
echo "vercel.json parses"

echo "== lanes"
python3 -m py_compile tools/check_land.py
python3 tools/check_land.py

echo "== build"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
sha="$(git rev-parse HEAD)"
OUT="$tmp/dist" VERCEL_GIT_COMMIT_SHA="$sha" ./scripts/vercel-build.sh
grep -q "<meta name=\"build-commit\" content=\"$sha\">" "$tmp/dist/index.html" \
    || { echo "build-commit not stamped" >&2; exit 1; }
contents="$(cd "$tmp/dist" && ls | tr '\n' ' ')"
[ "$contents" = "index.html preview.png vendor " ] \
    || { echo "dist/ holds more than the site: $contents" >&2; exit 1; }
echo "dist/ holds only: $contents"

echo "== all green"
