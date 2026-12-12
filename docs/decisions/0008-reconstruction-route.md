# 0008 — Rebuild on an upstream Launcher3 base, integrate the first-party layer as new source

- Status: accepted
- Date: 2026-12-12
- Supersedes: the gradual smali-patch migration assumed by `0002` (that decision
  keeps the baseline frozen; this one says how new code is produced)
- Related: `0002`, `0007`, `../research/source-recovery-pipeline.md`,
  `../research/launcher-upstream-identification.md`,
  `../research/business-code-scope.md`

## Context

Four routes were on the table, and the brief forbids choosing between them on
argument alone. This pass produced measurements for three of them.

**Route A — recover the decompiled Java into a compilable project.** The
decompiled tree parses almost cleanly: 7,639 files yield 265 diagnostics in 52
files, 99.32 % of files with no syntax error at all `[verified]`. But three
findings bound what that buys:

- The residual defects are not cosmetic. 472 live `goto` statements in 102 files
  (79 of them in 21 first-party `def/` files), 63 `??` placeholder declarations
  whose type exists only in the bytecode, and `throw null` bodies where the
  decompiler gave up `[verified]`.
- Resource ids are a correctness hazard, not an effort problem. 101,767 field
  initialisers carry a `0x7f……` literal across 898 classes. A class whose resource
  id was `0x7f0b0000` before an `aapt2` rebuild becomes `0x7f020000` after it, with
  no error raised `[verified]`. A reconstruction that silently renumbers resource
  ids produces a program that builds and misbehaves.
- 530 compile errors across four representative classes, of which 527 are missing
  dependencies and 3 are genuine decompiler defects; with `-sourcepath` pointed at
  the tree, two of the four classes compile to zero errors and the two Android
  ones fail only on the absent `android.jar`
  (`../research/source-recovery-pipeline.md` §2.1) `[verified]`.

**Route B — new source beside the old bytecode.** Proven end to end: `javac`
compiles new Java, `d8` merges it with the baseline `classes.dex`, the package
rebuilds to 2,393 entries, `verify-build.ps1` reports 2,393 = 2,393 with the only
content difference being `classes.dex` itself, and `apktool` disassembling the
result reads the new cross-dex reference back
(`Ldef/ath;->bIW:Ljava/lang/String;`) `[verified]`. Visibility rules hold: a
cross-package access to a package-private field is rejected by `javac`, and the
negative probe turns the build red when it succeeds `[verified]`.

**Route C — rebuild on mature upstream components.** The desktop core is AOSP
`packages/apps/Launcher3` at `android-8.1.0_r1`, pinned by package inventory and
by five discriminators against 8.0 and 9.0, with 310 upstream files identifiable
(287 by exact path, 24 classes renamed into `def/`) and 259 of those files
carrying an Apache-2.0 header `[verified]`. 752 of the 844 Launcher3 classes have
no first-party call edge at all; 92 have at least one. The fork has 63 call edges
into 22 first-party types, so it is a fork, not a copy — those edges are where the
integration work is.

**What the first-party layer actually is.** 2,122 classes, 18,948 methods, 8,489
fields, which is 13.1 % of the classes and 18.2 % of the methods in the tree
`[verified]`. `def/` holds 364 of them; the readable `com.mimikko.*` packages hold
the rest.

## Decision

Build the reconstruction as **route C as the base, route B as the integration
mechanism, route A as a per-class tool**:

1. The desktop core is taken from AOSP Launcher3 at `android-8.1.0_r1` and the
   63 first-party integration edges are re-implemented as new source. The 752
   classes with no first-party edge are not rewritten.
2. The first-party layer (2,122 classes) is written as normal Java in `app/`,
   module by module, starting with the layers the research already describes:
   character/rendering, then network and persistence, then the assistant pages.
3. While that layer is incomplete, new modules integrate against the frozen DEX
   using route B, so the application is runnable at every checkpoint instead of
   only at the end. Route B is a transition mechanism, not the destination.
4. Decompiled Java is recovered per class only where it compiles and its
   behaviour is checked (the `RewardInfo` and the log-utility paths qualify). No
   file is accepted because it compiles.
5. Resource ids are never regenerated. The reconstruction reuses the frozen
   tree's `res/` and its `public.xml` id table so that ids keep their values;
   anything that would renumber them is rejected.

## Why not full route A

It is dominated on every axis the brief asks to compare, and one of them is
decisive: route A's failure mode is silent. A wrong `goto` fails the build, which
is cheap. A renumbered resource id, a `??` guessed as the wrong type, or a
`throw null` left in place fails at runtime, on a device this project has never
had. Two of the three research documents that describe the app say the same thing
in different words: the decompiled Java is an excellent *description* of the
program and a poor *implementation* of it.

## Consequences

- The reconstruction is no longer a single pass. `app/` grows module by module
  and the hybrid packaging keeps it runnable; `docs/research/recovery-status.md`
  is the list of what has actually been rebuilt and what is still legacy.
- Apache-2.0 obligations attach to the reused Launcher3 source: attribution and
  notice retention, recorded in `THIRD_PARTY_NOTICES.md` when the first upstream
  file lands. Mimikko's own first-party layer and its character assets are not
  covered by that licence and are not redistributed.
- The `def/` layer keeps its obfuscated names in the frozen tree. New source uses
  the semantic names from `data/mappings/symbol-map.json`, and a bridge table maps
  one to the other, so the two remain comparable.
- Route B must be re-verified on every integration: entry-equivalence against the
  baseline is the gate, and a payload difference that was not intended is a
  failure.
- Nothing here changes the frozen tree, the lost signing key or the dead backend.
  A rebuild is still a different application identity, and the server-backed
  features are still unavailable.

## Sources

- `../research/source-recovery-pipeline.md` §1–§4 — toolchain inventory, the
  syntax census, the four representative compiles, the resource-id measurement and
  the route B hybrid result.
- `../research/launcher-upstream-identification.md` §1–§5 — the version pin, the
  discriminators, the 844/310/24 file accounting and the fork's 63 call edges.
- `../research/business-code-scope.md` §1–§4 — the 2,122-class first-party scope
  and the module split.
- `../research/semantic-map-coverage.md` §4–§5 — what is named and what is not.
- `../../experiments/gradle-recovery/README.md`, `reports/route-a-*.json`,
  `reports/syntax-census.json` — the run artefacts behind every figure.
- `../../tools/build/verify-build.ps1` lines 1–66 — the acceptance gate that route
  B was measured with.
- `0002-archived-is-the-frozen-legacy-baseline.md` §Consequences — why the
  baseline stays frozen while the rebuild proceeds beside it.
- `0007-reconstruction-work-layout.md` — where the new source and the experiments
  live.
