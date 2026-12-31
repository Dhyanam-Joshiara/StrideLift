#!/usr/bin/env bash
set -euo pipefail
tag="${1#v}"
code="$(sed -n 's/^version: *\([0-9.]*\).*/\1/p' "${2-pubspec.yaml}")"
if [ "$tag" != "$code" ]; then
  echo "::error::Release $tag would hold version $code. Merge the pull request first, then delete this release and tag and publish again."
  exit 1
fi
