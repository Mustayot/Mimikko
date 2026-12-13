# 0008 — Rebuild on an upstream Launcher3 base, integrate the first-party layer as new source

- Status: Historical decision; decisions 1–4 superseded in strategy by [ADR 0012](0012-source-recovery-first.md) upon acceptance; decision 5 refined by [ADR 0011](0011-source-resource-boundary.md) for source-only builds
- Historical clarification (2026-12-13, before ADR 0012): the route stood. The measurements below concern the archive and experiments. [ADR 0010](0010-engineering-foundation.md) distinguishes baseline reproduction from product validation; the [vision](../product/vision.md) defines what to restore.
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
- Resource ids are a correctness hazard unless they are pinned. 101,767 field
  initialisers carry a `0x7f……` literal across 898 classes. Linking the same
  resource set twice gives identical ids, but inserting one string moves every
  later id, with no error raised; `aapt2 --stable-ids` fed a file generated from
  the shipped table restores the factory ids exactly (`string/a=0x7f0b0000` and
  so on) `[verified]`. So the hazard is bounded rather than fatal: it is fatal only
  for the resources a stable-ids file omits.
- The framework cascade is not the obstacle, once an SDK is present. With
  `android.jar` on the classpath and no other change, the representative activity
  drops from 66 errors to 57 and every `android.*` error disappears; a utility
  class drops from 16 to 1, and that one is a genuine decompiler defect
  (`Object cannot be converted to T`). A retrofit-style class and a bean compile
  to zero errors on their own `[verified]`.
- What actually limits route A is the dependency closure. Compiling one activity
  with `android.jar` and `-sourcepath` pointed at the decompiled tree produces
  18,381 diagnostics across 2,028 files: 31.4 % from bundled `com.*` vendors,
  25.2 % RxJava/requery, 22.2 % the first-party `def/` core, 8.9 % the support
  library, 7.9 % Kotlin. Over a reproducible 355-class sample the compilable rate
  is **252 / 355 = 70.99 %**, against 80 / 355 = 22.54 % with `android.jar` alone
  (`../research/source-recovery-pipeline.md` §3.3, §3.4) `[verified]`. The metric counts files with no diagnostic attributed to them, not successful builds or a representative fraction of the entire codebase.

**Route B — new source beside the old bytecode.** Packaging observation: `javac`
compiles new Java, `d8` merges it with the baseline `classes.dex`, the package
rebuilds to 2,393 entries, `verify-build.ps1` reports 2,393 = 2,393 with the only
content difference being `classes.dex` itself, and `apktool` disassembling the
result reads the new cross-dex reference back
(`Ldef/ath;->bIW:Ljava/lang/String;`) `[verified]`. Visibility rules hold: a
cross-package access to a package-private field is rejected by `javac`, and the
negative probe turns the build red when it succeeds `[verified]`.

A separate Android Gradle Plugin experiment used AGP 9.1.0 on
Gradle 9.5.0 with `compileSdk 34`, producing an 844,857-byte debug APK whose
`classes.dex` is 2,419,884 bytes and whose manifest still declares
`minSdkVersion 19` / `targetSdkVersion 28` `[verified]`. It did not combine the hybrid DEX and AGP builds or supply a launcher activity.

**Route C — rebuild on mature upstream components.** The desktop core is AOSP
`packages/apps/Launcher3` at `android-8.1.0_r1`, pinned by package inventory and
by five discriminators against 8.0 and 9.0, and then confirmed against the
checked-out upstream source: all 310 `.java` files of that package are present in
the frozen build, 104 keeping their descriptor and 206 traceable through their
`.source` attribute, with **0 unmatched** `[verified]`. 259 of those files carry an
Apache-2.0 header. The launcher study §7.2 identifies 92 callers among 313 top-level classes when counting both `def/` and `com.mimikko.*`. The narrower business-code study §4 reports 63 calls into 22 `com.mimikko.*` types. Neither measure identifies unmodified classes. The
package also holds 8 classes that exist only in `android-7.1.2_r1` and 1 that
exists only in `android-9.0.0_r1`, so the reuse base is "8.1 plus a 7.1.2 compat
layer", not 8.1 alone `[verified]`.

**What the first-party layer actually is.** 2,122 classes, 18,948 methods, 8,489
fields, which is 13.1 % of the classes and 18.2 % of the methods in the tree
`[verified]`. `def/` holds 364 of them; the readable `com.mimikko.*` packages hold
the rest.

## Decision

Build the reconstruction as **route C as the base, route B as the integration
mechanism, route A as a per-class tool**:

1. The desktop core is taken from AOSP Launcher3 at `android-8.1.0_r1` and the
   first-party integration points are implemented as new source. Reuse unchanged
   upstream behavior rather than rewriting it. Verify differences at each seam.
2. The first-party layer (2,122 classes) is written as normal Java in `app/`,
   module by module, starting with the layers the research already describes:
   character/rendering, then network and persistence, then the assistant pages.
3. While that layer is incomplete, new modules integrate against the frozen DEX
   using route B where those dependencies remain. Runnable checkpoints are
   the goal, not a demonstrated consequence of packaging. Route B is temporary.
4. Decompiled Java is recovered per class only where it compiles and its
   behaviour is checked (sample compilation alone does not qualify a class). No
   file is accepted because it compiles.
5. Resource ids are pinned, not regenerated. The reconstruction reuses the frozen
   tree's `res/` and its `public.xml` id table, and any `aapt2 link` it runs passes
   a `--stable-ids` file generated from that table. Regenerating the table is
   allowed only with such a file; adding or removing a resource without extending
   it is exactly the silent-renumbering case that was measured.

## Why not full route A

The earlier estimate of roughly 615 repairs [inferred] extrapolated a
stratified file sample to 2,122 classes. Do not use it as a work estimate.
The [sample report](../../experiments/gradle-recovery/reports/compile-rate.md)
records 21,435 diagnostics in the dependency closure, even though 252 of
355 files had no diagnostic of their own. A compiler also cannot determine
whether a recovered body preserves behavior. Reuse avoids repairing bundled
code just to reach the first user interaction. Keep the identifier checks
where shipped resources are consumed.

## Consequences

- The reconstruction is no longer a single pass. `app/` grows module by module
  and [recovery status](../research/recovery-status.md) tracks which journeys
  have evidence beyond packaging.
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
- Preserve the archive. Historical signing continuity is not established.
  Original service availability is [unverified] ([network study](../research/network-data-recovery.md) §10);
  independent operation is required regardless.

## Sources

- `../research/source-recovery-pipeline.md` §1–§4 — toolchain inventory, the
  syntax census, the four representative compiles, the resource-id measurement and
  the route B hybrid result.
- `../research/launcher-upstream-identification.md` §1–§5 — the version pin, the
  discriminators, the file accounting and integration analysis (§§7–10).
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
