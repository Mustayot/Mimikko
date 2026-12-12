# 0002. `archived` is the frozen legacy baseline

- Status: Accepted
- Date: 2026-12-12

## Context

The implementation under `archived/decoded/` was known during the research phase as
"v19": the nineteenth generation of locally applied patches on top of a repackaged
build of the official 2.7.6 desktop release. That name appears throughout the
pre-rewrite notes, the build script names, the retired `rebuild.cmd` output directory
(`out-<random>/v19.apk`) and the patch chronology in
`../research/patch-history-and-defects.md`.

The name is misleading in three ways.

1. **It reads as a version of the product.** It is not. The shipped version strings in
   the tree are `versionName 4.0.1` / `versionCode 114514`, both hand-edited during the
   2023 repackaging, while the manifest's `platformBuildVersion*` pair still says
   `8894` / `2.7.6` and is consistent with the real upstream release
   `[verified]` (`../../archived/decoded/apktool.yml`,
   `../../archived/decoded/AndroidManifest.xml:1`). "v19" is a patch generation
   number, not a release.
2. **It implies a v20 might follow.** It will not; see the decision below.
3. **It names a moving target.** The directory's value is that it does not move. A name
   that carries a generation number invites the assumption that the number can be
   incremented.

## Decision

1. `archived/` is the **formal identifier** for the frozen implementation, in
   directories, file names, documents, tools and conversations. `archived/decoded/`
   is the apktool project root.
2. "v19" survives only as a **provenance marker**: it may appear where the patch
   history is being described, and only there. It is not a directory name, not a file
   name, not a tool name, not a variable in a script, and not the way to refer to the
   tree in general.
3. **No v20, v21 or any further patched generation will be produced.** The patch
   lineage ends at the frozen build.
4. The directory is a **behaviour reference and a migration base**: a description of
   what a 2020 build of this application actually does, and the source material any
   reconstruction — offline substitution, modernization, a reimplementation — starts
   from. It is not a product and not a target for improvement.
5. Any document or tool that still refers to the tree by a generation number is
   corrected toward `archived` when it is next edited; the historical usage is not
   erased from research material that is describing the history.

## Consequences

- New work says "the archived build", "the frozen tree" or `archived/decoded`, which
  is unambiguous and does not promise a successor.
- The patch chronology remains readable: `version-lineage.md` and
  `patch-history-and-defects.md` still use v01…v19 when narrating what each patch did,
  because there the number is the subject.
- The reason a v20 will not appear now has a written home, so the question is answered
  once instead of in every conversation: the signing key is lost, the backend is dead,
  the platform window has closed, and the project's purpose is understanding rather
  than distribution (`../development/legacy-implementation-policy.md` §6).
- Cost accepted: a reader who arrives from the older notes sees two vocabularies. The
  mapping is one sentence long ("v19 is the provenance marker for what is now
  `archived`"), and it is stated in `../../archived/README.md` and in this record.
- Some file names inside the apktool project cannot change — `AndroidManifest.xml`,
  `apktool.yml`, the dex directory names — and the frozen source-material naming rules
  still apply to them (SPEC §4.5).

## Alternatives considered

- **Keep "v19" as the directory name.** Rejected: it asserts a version series that has
  ended, and it makes the tree look like one increment among many rather than the
  single frozen artefact it is.
- **Rename to `legacy-v19/` or `baseline-v19/`.** Rejected: keeps the misleading
  generation number in the most visible position, and the string `v19` immediately
  re-acquires directory-name status.
- **Drop the term "v19" entirely, including from the research documents.** Rejected:
  those documents are describing a real sequence of patches recorded under those tags;
  removing the term would make the chronology unreadable and would falsify citations.
- **Keep the tree mutable and treat it as a living working copy.** Rejected: it is the
  regression baseline for a byte-equivalence claim, and its invariants are pinned by
  `../../tests/build/Test-ArchivedDecoded.ps1`. A living copy cannot serve that role.

## Sources

- `../../archived/README.md` — the directory's content and lineage, including the
  three-stage version story and the note that `4.0.1` / `114514` is a local edit.
- `../research/version-lineage.md` §2, §4.3, §7 — the five lineups, the evidence that
  `4.0.1` is not an official version, and the superseded-conclusions record.
- `../research/patch-history-and-defects.md` §3, §4 — the patch generations and their
  cumulative inventory.
- `../development/legacy-implementation-policy.md` §1, §2, §6 — what the directory is,
  why it is frozen, and why no further generation exists.
- `../../AGENTS.md` §4 — the operational rule for changing the tree.
- `../../tests/build/Test-ArchivedDecoded.ps1` — the pinned invariants that make the
  tree a baseline rather than a working copy.
- `<local-archive>/_coord/SPEC.md` §2, §3, §10 — the final layout, the legacy tree
  handling and the prohibition on new APK variants.
