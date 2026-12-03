#!/usr/bin/env bash
# pin.sh — freeze the development manifest into pinned revisions.
# Rewrites local_manifests/evox-m1.xml device revision to the current
# main HEAD. Run before release builds; commit the result.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
XML="$HERE/local_manifests/evox-m1.xml"

sha="$(git ls-remote https://github.com/dracinn/evox-device-apple-m1 refs/heads/main | awk '{print $1}')"
[ -n "$sha" ] || { echo "error: cannot resolve device repo HEAD" >&2; exit 1; }
sed -i '' "s|revision=\"refs/heads/main\"|revision=\"$sha\"|" "$XML" 2>/dev/null \
    || sed -i "s|revision=\"refs/heads/main\"|revision=\"$sha\"|" "$XML"
echo "pinned device/apple/m1 at $sha"
echo "remember: production builds use this file as-is; restore refs/heads/main for development"
