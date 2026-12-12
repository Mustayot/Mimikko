# 0007 — The reconstruction pass gets its own tracked tree, next to the baseline

- Status: accepted
- Date: 2026-12-12
- Supersedes: nothing
- Related: `0002`, `0003`, `0004`, `0006`

## Context

Through 0001–0006 this repository was a research record: a frozen apktool tree in
`archived/decoded/`, the documentation that explains it, the mappings that
de-obfuscate it, and the build tooling that reproduces it byte-for-entry.

The reconstruction pass changes what the repository has to carry. It is asked to
produce an actual Android source project that can be developed and maintained,
not only understood — which means source files, a Gradle build, experiments that
are expected to fail, and a record of which route won and why. That material did
not exist when the earlier decisions were written, and none of the existing
directories can hold it without breaking what they are for:

- `archived/decoded/` is the frozen baseline. Adding source to it, or a build
  file at its root, would destroy the only thing that makes every claim in the
  repository checkable.
- `tools/` is for maintained entry points with a documented interface. A Gradle
  experiment is not a tool.
- `docs/` holds prose. Source code there is unfindable and unbuildable.

At the same time the failure mode this must avoid is well established in the
project's own history: a 228-script pile that nobody could navigate, and three
parallel copies of the same idea.

## Decision

1. **`experiments/<name>/` holds experimental source, one directory per
   question.** An experiment is allowed to be incomplete and allowed to fail; it
   is not allowed to be undocumented. Each one has a `README.md` recording what
   question it answers, how to run it, what the last run produced, and whether it
   is still active. An experiment that lost the route comparison is archived with
   its result, not deleted.
2. **`app/` holds the formal Android application source** once a route is chosen.
   It exists only when there is source to put in it: no placeholder module, no
   empty `src/main/java`. Before the decision it stays absent.
3. **`data/mappings/symbols/` holds the semantic symbol map, one file per
   module**, and `data/mappings/symbol-map.json` is the merged whole, written
   only by `tools/analysis/symbol-map.py`.
4. **`tests/` grows a suite per artefact**: `tests/build/` keeps the pinned
   baseline invariants it already has, `tests/index/` checks the code index,
   `tests/symbols/` checks the map, `tests/source/` checks the reconstruction.
5. **Generated bulk stays out of Git.** The code index database, the symbol
   inventory seed and the decompiled Java trees live in the local archive.
   Everything committed here must be either authored or small enough to read.

## Consequences

- `AGENTS.md` §3 gains rows for the new directories, and `archived/decoded/`
  keeps its freeze without exception. The reconstruction work must not need to
  touch the baseline; if it ever does, that is a defect in the reconstruction.
- Two kinds of truth now live side by side and must not be confused: the frozen
  tree says what the shipped program does, `app/` and `experiments/` say what the
  rebuild does. A test may compare them; a document may not describe one as the
  other.
- An experiment directory is cheap to add and expensive to keep. The rule is that
  a failed experiment is archived with its evidence, and a superseded one is
  recorded as superseded with the reason, never silently removed.
- Because `app/` may be absent for a while, tooling must not assume it exists.
  Scripts that walk the repository skip missing directories rather than failing.

## Sources

- `../../AGENTS.md` §3 (authoritative directory table), §4 (the `archived/decoded`
  freeze), §10 (how to add a document, a tool or a data file).
- `0002-archived-is-the-frozen-legacy-baseline.md` — why the baseline cannot
  absorb the rebuild.
- `0003-generated-decompiled-trees-stay-out-of-git.md` — the precedent for
  keeping regenerable bulk out of version control.
- `0004-non-distributable-inputs-come-from-a-local-archive.md` — where the index
  database and the inventory seed are written instead.
- `../../docs/development/legacy-implementation-policy.md` — the rule that a
  superseded implementation is archived with its reason.
