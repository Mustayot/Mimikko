# 0011: Separate source-only resources from legacy identity consumers

- Status: Accepted for the isolated Home target in #8
- Date: 2026-12-13
- Supersedes: [0008](0008-reconstruction-route.md), decision 5 only for the source-only path

## Decision

Build standalone Launcher3 from the pinned Android 8.1 source and maintained Java and resources, including permitted recovered source under [ADR 0012](0012-source-recovery-first.md) once free of shipped identity dependencies. Use ordinary generated resource IDs for that graph. Keep upstream namespace and installed application ID distinct: the former selects generated R and BuildConfig, the latter owns Android package, private storage and provider authority. No legacy upgrade or data import. Keep Launcher3's workspace and model, not a parallel shell or database.

Any consumer of a shipped identity (including DEX, native code, a serialized integer, an imported layout or a resource table) is **outside** this exception. Isolate such work in an experiment, generate and pass `--stable-ids` from the shipped table, reconcile all names, types and IDs including private entries, and reject deliberate drift. A symbolic port must remove the numeric dependency before joining the source-only path. No change to baseline rebuild or tracking policy.

## Evidence and consequences

[verified] In the tag inspection below, `src` and `res` contain zero matches for `0x7[fF][0-9a-fA-F]{6}`. That scan alone cannot prove isolation. Constrain the build to the verified upstream tree, maintained source and reviewed libraries; do not include the decode, reference, hybrid output, vendor binaries or a shared database. Check the actual packaged manifest, DEX and native inventory. Reopen this decision before introducing any such input or a migration that carries resource IDs between builds.

[reported] The [reconciliation](../../experiments/gradle-recovery/reports/resource-table-reconciliation.md) accounts for 7,895 public and eight private entries. Pinning the legacy table here would couple unrelated resources and introduce legacy Java keyword names without serving a consumer. Source-only IDs can move: persist semantic keys instead.

## Sources

- [Tag inspection](../../experiments/launcher3/README.md), [upstream study](../research/launcher-upstream-identification.md) §§7–10.
- [ADR 0008](0008-reconstruction-route.md), [tracking scope](0009-track-the-build-inputs-in-the-private-remote.md), [material policy](../development/third-party-material.md).
