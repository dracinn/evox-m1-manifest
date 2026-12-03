# evox-m1-manifest

Pinned source manifests and sync tooling for **Evolution X on Apple
Silicon Macs** — initial target M1 MacBook Air (j313/t8103).

## Quick start (Linux build machine only)

```sh
git clone https://github.com/dracinn/evox-m1-manifest
evox-m1-manifest/tools/sync.sh /mnt/evox-work/source
```

This pins the Evolution X manifest itself (`cnb` @ `3d7d5f58` —
Android 17.0.0_r1 base, lineage-24.0) and layers `local_manifests/` on
top. Sync is ~1200 projects — use fast storage and `--partial-clone`
is already set.

## Layout

```
local_manifests/
  evox-m1.xml          in-tree Apple Silicon layer: device/apple/m1 +
                       alsa-ucm-conf-asahi. Deliberately minimal.
pins/
  pinned-revisions.xml full lockfile including OUT-of-tree projects
                       (kernel, Mesa, boot chain) — consumed by the
                       build tooling in evox-build-infra, not by repo.
tools/
  sync.sh              repo init + install manifests + sync
  pin.sh               freeze device revision for release builds
```

## What is deliberately NOT in the Android tree

| piece | why out-of-tree |
|---|---|
| kernel | built by evox-kernel-apple-m1, staged as prebuilt artifacts |
| Mesa | built by CI in evox-build-infra → mesa-android-latest release, staged as prebuilts |
| aura/m1n1/u-boot | boot chain packaging, separate lifecycle |
| OrangeFox | separate recovery workspace — syncing it into the platform tree collides with build/soong + system/core |
| Apple firmware | proprietary — extracted locally from macOS, never committed |

## Pinning policy

Development tracks `refs/heads/main` for the device repo. Production
builds: run `tools/pin.sh`, commit, and never depend on floating branch
heads. Upstream pins bump only after CI validates a build at the new
revisions.
