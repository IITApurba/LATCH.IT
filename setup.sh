#!/usr/bin/env bash
# Install dependencies for Latch.
#   ./setup.sh          CLI, backend and Mission Control
#   ./setup.sh --all    also frontend, serverboard and proxy
#   ./setup.sh --link   also put `latch` on your PATH (npm link)
set -euo pipefail
cd "$(dirname "$0")"

all=0 link=0
for arg in "$@"; do
  case "$arg" in
    --all) all=1 ;;
    --link) link=1 ;;
    *) echo "usage: ./setup.sh [--all] [--link]" >&2; exit 2 ;;
  esac
done

command -v node >/dev/null || { echo "Node.js 20+ is required" >&2; exit 1; }
command -v npm >/dev/null || { echo "npm is required" >&2; exit 1; }
major=$(node -p 'process.versions.node.split(".")[0]')
[ "$major" -ge 20 ] || { echo "Node.js 20+ is required, found $(node -v)" >&2; exit 1; }

npm ci

if [ "$all" -eq 1 ]; then
  for dir in frontend serverboard proxy; do
    echo "==> $dir"
    (cd "$dir" && npm ci)
  done
  # Never overwrites an existing .env
  [ -f serverboard/.env ] || cp serverboard/.env.example serverboard/.env
  [ -f frontend/.env.local ] || cp frontend/.env.example frontend/.env.local
fi

[ "$link" -eq 1 ] && npm link

echo "Done. Start Latch with: npm run dev"
