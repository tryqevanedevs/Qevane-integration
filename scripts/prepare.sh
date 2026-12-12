#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p .sources
while read -r repo sha; do
  if [ ! -d ".sources/$repo/.git" ]; then git clone --no-checkout "https://github.com/tryqevanedevs/$repo.git" ".sources/$repo"; fi
  git -C ".sources/$repo" fetch origin "$sha"
  git -C ".sources/$repo" checkout --detach "$sha"
  test "$(git -C ".sources/$repo" rev-parse HEAD)" = "$sha"
done < <(node --input-type=module -e "import fs from 'node:fs'; for(const [k,v] of Object.entries(JSON.parse(fs.readFileSync('pins.json')))) console.log(k+' '+v)")
(cd .sources/Qevane-api && npm install --ignore-scripts)
(cd .sources/Qevane-archive && go build -o archive-service .)
