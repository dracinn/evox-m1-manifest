# STATE — aligned with apple-silicon-multios master plan
Updated: 2026-12-08

## Role
repo-tool entry point: local manifests for the Android tree + pins lockfile for out-of-tree artifacts.

## Current state
- pins now include the dracinn forks (kernel/device/recovery/ghidora) at booted revisions — previously only upstream was pinned, so 'reproducible' builds lacked every j313 fix

## Deployed / live
n/a — consumed by repo init/sync.

## Pending
- tools/pin.sh does not exist yet — pin bumps are manual
- production rule: device repo tracks main during bring-up, must pin before release

## Cross-repo rules
- Interface contracts live in `apple-silicon-multios/interfaces/` — implement, don't redefine.
- Build orchestration lives in `evox-build-infra` — don't fork pipeline logic into this repo.
- Nothing is released unless pinned in `evox-m1-manifest/pins/`.
