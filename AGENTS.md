# AGENTS — manifest & pins

## Use
```sh
repo init -u https://github.com/dracinn/evox-m1-manifest -m pinned-revisions.xml
# then copy local_manifests/evox-m1.xml into .repo/local_manifests/ (tools/sync.sh does it)
repo sync -j8
```

## Rules
- `local_manifests/evox-m1.xml` = ONLY what must be inside the Android tree.
- `pins/pinned-revisions.xml` = the lockfile. The dracinn fork entries are what
  actually boots on hardware — bump them only after boot-confirmation, per the
  header comment policy.
- kernel/recovery/ghidora/mesa build OUT of tree and stage as artifacts.
