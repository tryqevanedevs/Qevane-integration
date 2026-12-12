#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
pids=()
cleanup(){ for p in "${pids[@]}"; do kill "$p" 2>/dev/null || true; done; wait || true; rm -rf "$tmp"; }
trap cleanup EXIT
export QEVANE_FIXTURE_PORT=18545
node fixtures/rpc.js & pids+=("$!")
.sources/Qevane-archive/archive-service -dir "$tmp/archive" -listen 127.0.0.1:18080 & pids+=("$!")
QEVANE_RPC_URL=http://127.0.0.1:18545 QEVANE_CHAIN_ID=1 QEVANE_ARCHIVE_URL=http://127.0.0.1:18080 QEVANE_WRITE_TOKEN=local-fixture-only PORT=18787 node .sources/Qevane-api/src/main.js & pids+=("$!")
node test/run-integration.js
