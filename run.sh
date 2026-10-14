#!/usr/bin/env bash
# run.sh — serve the globe locally, or validate the lanes.
#   ./run.sh [serve]   http://localhost:${PORT:-8000} (default)
#   ./run.sh check     python3 check_land.py — no sea lane crosses land
#                      (the script expects to live in tools/; from the root it fails loudly)
#   ./run.sh test      delegates to ./test.sh
#   ./run.sh help
set -euo pipefail
cd "$(dirname "$0")"
usage() { sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'; }
cmd="${1:-serve}"
if [ $# -gt 0 ]; then shift; fi
case "$cmd" in
    serve)
        echo "Serving on http://localhost:${PORT:-8000} (Ctrl+C to stop)"
        exec python3 -m http.server "${PORT:-8000}" --bind 127.0.0.1 ;;
    check) exec python3 check_land.py ;;
    test) exec ./test.sh "$@" ;;
    help|-h|--help) usage ;;
    *) echo "Unknown command: $cmd" >&2; usage >&2; exit 2 ;;
esac
