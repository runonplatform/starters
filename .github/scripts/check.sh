#!/usr/bin/env bash
# Builds one starter and runs it exactly as the platform does, and passes
# only if it serves its page:
#
#   .github/scripts/check.sh <folder> <text the page must contain> <start command...>
#
# The platform installs with `npm ci`, builds with `npm run build`, then
# starts the app with PORT, HOST and NODE_ENV set and expects it on that port.
set -euo pipefail

folder="$1"; text="$2"; shift 2
port="${CHECK_PORT:-3000}"
cd "$folder"

env CI=1 NO_COLOR=1 npm ci
env CI=1 NO_COLOR=1 npm run build

env PORT="$port" HOST=127.0.0.1 NODE_ENV=production "$@" > /tmp/starter.log 2>&1 &
server=$!
stop() { kill "$server" 2>/dev/null || true; pkill -P "$server" 2>/dev/null || true; }
trap stop EXIT

for _ in $(seq 1 60); do
    if page="$(curl -fsS -m 5 "http://127.0.0.1:$port/" 2>/dev/null)" && grep -qF "$text" <<<"$page"; then
        echo "$folder: serving its page"
        exit 0
    fi
    if ! kill -0 "$server" 2>/dev/null; then break; fi
    sleep 1
done
echo "$folder: did not serve its page. What it printed:" >&2
cat /tmp/starter.log >&2
exit 1
