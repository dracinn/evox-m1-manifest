#!/usr/bin/env bash
# sync.sh — reproducible Evolution X (cnb / Android 17) checkout with the
# Apple Silicon layer. Run inside the build workspace on the Linux build
# machine (not on macOS — the tree needs a case-sensitive filesystem).
#
#   tools/sync.sh [workspace-dir]     default: cwd
#
# The EvoX manifest itself is pinned by commit, not the cnb branch head.

set -euo pipefail

WS="${1:-$PWD}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFEST_REPO="$(cd "$HERE/.." && pwd)"

# EvoX manifest pin — cnb branch, android-17.0.0_r1 base, lineage-24.0.
# Bump deliberately after validating a build; see pins/.
EVOX_MANIFEST_REV="${EVOX_MANIFEST_REV:-3d7d5f58cc7ed8c38784b71edb7d5b3f156b1d1d}"

mkdir -p "$WS" && cd "$WS"
command -v repo >/dev/null || { echo "error: repo tool not installed" >&2; exit 1; }

if [ ! -d .repo ]; then
    echo ">> repo init (Evolution-X cnb @ ${EVOX_MANIFEST_REV:0:12})"
    repo init --partial-clone --no-repo-verify \
        -u https://github.com/Evolution-X/manifest \
        -b "$EVOX_MANIFEST_REV"
fi

echo ">> installing local manifests"
mkdir -p .repo/local_manifests
cp "$MANIFEST_REPO"/local_manifests/*.xml .repo/local_manifests/

echo ">> repo sync"
# Parallel work-tree initialization races are transient — the canonical
# CI practice is retrying sync; healed projects are skipped on re-run.
# Jobs are capped: 32-way parallel checkouts amplify the race frequency.
syncok=0
for attempt in 1 2 3 4; do
    if repo sync -j"${REPO_SYNC_JOBS:-16}" -c --no-tags --optimized-fetch; then
        syncok=1
        break
    fi
    echo ">> repo sync attempt $attempt failed — retrying (transient checkout races)"
    sleep 5
done
[ "$syncok" = 1 ] || { echo "error: repo sync failed after 4 attempts" >&2; exit 1; }

echo ">> done — device layer at device/apple/m1"
ls device/apple/m1/j313/AndroidProducts.mk
