#!/usr/bin/env bash
set -euo pipefail

port=4318
origin="http://127.0.0.1:$port"
if curl --silent --max-time 1 "$origin/" > /dev/null; then
  echo "Port $port is already in use. Stop that server before running the lab check." >&2
  exit 1
fi

log_file=$(mktemp)
CI=true node node_modules/@docusaurus/core/bin/docusaurus.mjs serve --host 127.0.0.1 --port "$port" --no-open > "$log_file" 2>&1 &
server=$!
cleanup() {
  kill "$server" 2>/dev/null || true
  wait "$server" 2>/dev/null || true
  rm -f "$log_file"
}
trap cleanup EXIT

if ! curl --silent --fail --retry 12 --retry-connrefused --retry-delay 1 "$origin/latest/" > /dev/null || ! kill -0 "$server" 2>/dev/null; then
  cat "$log_file" >&2
  exit 1
fi

export DOCS_PREVIEW_URL="$origin"
npm run pdf
npm run verify:site
