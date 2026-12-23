#!/usr/bin/env bash
set -euo pipefail
tag="$1"
cd "$2"
base="https://github.com/${GITHUB_REPOSITORY}/releases/download/${tag}"
assets='[]'
for apk in StrideLift-*.apk; do
  sum="$(sha256sum "$apk" | cut -d' ' -f1)"
  assets="$(jq -c --arg n "$apk" --arg d "sha256:$sum" --arg u "$base/$apk" --argjson s "$(stat -c %s "$apk")" \
    '. + [{name: $n, size: $s, digest: $d, browser_download_url: $u}]' <<<"$assets")"
done
body="${NOTES-$(gh release view "$tag" --repo "$GITHUB_REPOSITORY" --json body --jq .body)}"
jq -n --arg t "$tag" --arg b "$body" --argjson a "$assets" \
  '{tag_name: $t, draft: false, prerelease: false, body: $b, assets: $a}' > update.json
if [ -z "${DRY-}" ]; then
  gh release upload "$tag" update.json --clobber --repo "$GITHUB_REPOSITORY"
fi
