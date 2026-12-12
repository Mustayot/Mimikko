# Recovery status

This is the recorded reconstruction research snapshot, not a release or a fresh test report. The ongoing product objective is defined in the [product vision](../product/vision.md); ADR 0008 records the selected engineering route. The formal root app project is absent at the start of issue #1.

What has actually been rebuilt, what has only been *understood*, and what is
still reachable only through the frozen smali. Nothing in this document claims a
behaviour that ran, because no build of this pass ran on a device
(`../development/known-limitations.md` §1).

## 1. How to read the status column

| Status | Means |
|---|---|
| `documented` | The behaviour is reconstructed in `docs/` with evidence, down to classes and methods. No source exists for it. |
| `source-ready` | Recovered Java exists and compiles in isolation (javac, no `android.*`). Not integrated, not run. |
| `legacy-only` | Reachable only through `archived/decoded`. Nothing outside the frozen tree describes it beyond a summary. |
| `blocked-upstream` | The behaviour depends on a `mimikko.cn` service that no longer exists. It cannot be restored, only replaced. |

`documented` is the normal state after this pass: that research pass delivered
understanding plus a route, not a finished application
(`../decisions/0008-reconstruction-route.md`).

## 2. Feature by feature

| Area | Status | What exists | Where |
|---|---|---|---|
| Desktop core (workspace, hotseat, folders, widgets, wallpapers, gestures, all-apps) | `documented` + upstream identified | AOSP Launcher3 `android-8.1.0_r1` pinned; 310 upstream files identifiable; the 63 first-party call edges are the integration surface | `launcher-upstream-identification.md` §1–§5 |
| Hidden-apps / folder presets | `documented` | Preset folders come from a custom `res/xml/h.xml` parsed by `MimikkoLayoutParser` (`<folders>` / `<folderapp>`, 8 folders, 119 apps); the "hidden apps" model is `favourites`-row insertion and deletion, not a filter list | `launcher-module-notes.md` §4, `launcher-upstream-identification.md` §7.9 |
| Character rendering (Live2D) | `documented` | Cubism 2 Java SDK, self-reported `2.0.06`, default draw method 2.1; 51 classes across `jp/live2d` (vendor, no `.source`) and `com/mimikko/live2d` (first-party port); GLES1 `GL10` path; manual frame limiting in `view/b.onDrawFrame` | `character-system-recovery.md` §1–§4 |
| Model loading pipeline | `documented` | Decrypt → parse setting → moc → texture → physics → hit areas → pose, in that order, with the enclosing methods named | `character-system-recovery.md` §2.2 |
| Motion playback and lip sync | `documented` | Lip sync works by rewriting the `sounds` path segment to `lipsync` and the `.ogg` extension to `.mtn`; the alternative implementation returns `null` unconditionally, so the rewrite always wins | `character-system-recovery.md` §5 |
| Expressions | `documented`, effectively dead | `framework/c.S` has **0** call sites in the tree, so an `.exp.json` would never be loaded | `character-system-recovery.md` §5 |
| Skin / costume switching | `documented` | Bundle structure: 779 entries, 9 skins, all layout-gated; AES-128-CBC per entry, cover PNG in the clear | `character-system-recovery.md` §6, `../../data/contracts/asset-formats.md` |
| Affection / energy state | `documented`, unread by the renderer | Present in `ServantItemModel`, `RewardInfo`, `ServantStatus`; no Live2D class or servant service reads them | `character-system-recovery.md` §5 |
| Network contracts | `documented` + verified complete | 116 endpoints across 9 service interfaces, 0 discrepancies against the recorded contract; four distinct body shapes behind one envelope | `network-data-recovery.md` §2, `../../data/contracts/endpoint-coverage.md` |
| Local persistence | `documented` | 17 preference files (14 first-party, 3 library), 169 key literals, 8 requery entities, 9 databases, 6 content providers | `network-data-recovery.md` §4 |
| Offline launch and desktop use | `documented` | Desktop, icons, wallpapers, widgets, hidden apps, eye-protection, notes, schedule and skinning run without any server | `network-data-recovery.md` §5 |
| Nickname, VIP, assistant list, skin list | `documented`, patched | These survive only because of 13 `# PATCH` sites across 7 files. The offline behaviour is a *patch*, not a design | `network-data-recovery.md` §5 |
| Login, sign-in, store, check-in, voice packages, assistant level/affection rows, rewards | `blocked-upstream` | The client walks the whole path and the server is gone. Restoring the experience requires separately designed local behavior or a replacement service; neither is established by the legacy rebuild | `network-data-recovery.md` §5, `../../docs/architecture/network-and-protocols.md` §4 |
| Pure-logic classes (beans, utilities) | `source-ready` | `RewardInfo` and the log utility compile to **0** errors once `-sourcepath` is pointed at the tree | `source-recovery-pipeline.md` §2.1 |
| Readable semantic reference | `documented` + generated | For the 143 classes the symbol map touches, `tools/analysis/reference-src.py join` writes a reference view outside Git: the recovered Java with an English header naming the class, its status, the recovery source and every mapped member with its semantic name and confidence (141 files, reproducible — `verify` reports `missing=0 stale=0`) | `../../data/mappings/reference-src-summary.json`, `../../data/mappings/symbols/README.md` |
| Android-facing classes (activities, presenters) | `legacy-only` | They fail only on the absent `android.jar`; 18 residual errors in the representative activity are all `android.*` cascades | `source-recovery-pipeline.md` §2.1 |
| Whole-application source build | Experimental packaging and sample compile evidence only | A real AGP 9.1.0 / Gradle 9.5.0 build assembles an 844,857-byte debug APK (`compileSdk 34`, `minSdk 19`, `targetSdk 28`, `classes.dex` 2,419,884 B). On a reproducible 355-class sample, 252 classes compile with `android.jar` + `-sourcepath` (70.99 %) and 80 (22.54 %) with `android.jar` alone | `source-recovery-pipeline.md` §2, §3.4, `../../experiments/gradle-recovery/README.md` |

## 3. What "restored" would have to mean

Four separate thresholds. The pass reaches the first fully, the second and third
for a measured fraction of the tree, and the fourth only in its static half:

1. **Understood** — the behaviour is written down with evidence. Reached for the
   areas in §2 marked `documented`.
2. **Rebuildable as source in isolation** — recovered code compiles. Reached for
   252 of a reproducible 355-class first-party sample (70.99 %) with `android.jar`
   and `-sourcepath`, and for every interface, bean, adapter and utility in that
   sample before the strata are weighed.
3. **Integrated and packaging** — new source in an Android package, built by real
   Android tooling. Reached as a *mechanism* twice over: the hybrid merge into the
   baseline `classes.dex`, and an AGP 9.1.0 build producing an 844,857-byte debug
   APK. Demonstrated with probe classes, not yet applied to a feature.
4. **Behaviourally equivalent** — differential tests pass. Reached for the
   *static* half only: `tests/behaviour/Test-ApkSurface.ps1` asserts, and passes,
   that the rebuilt package keeps the baseline's manifest surface (identity,
   36 permissions, 120 activities, 12 services, 6 providers, 3 receivers, ABIs)
   and its whole public API surface (16,160 class descriptors with every
   public/protected member signature) with **zero** differences, and that the
   comparator fails when pointed at a different application (34,530 differences,
   exit 1) `[verified]`. The runtime half — does it launch, render, request
   permissions, play the character — is still unobserved: no build from this
   project has run on a device.

## 4. Remaining risks

| Risk | Consequence | Mitigation in place |
|---|---|---|
| No Android SDK on the host | The full source build cannot be attempted here at all | Two working SDKs were found outside the environment (`ANDROID_HOME` is stale), and the AGP build now runs offline against a Gradle 9.5.0 distribution and a populated plugin cache; the paths are recorded in `source-recovery-pipeline.md` §1 |
| Live2D Cubism 2 is an unsupported generation; the `.cmo3` authoring files exist nowhere in scope | A future engine upgrade is mostly an art rework, not a code port; 9 `.moc` files exist and must be redrawn | `IPlatformManager` (`framework/b`) is a ready seam; no licence text ships in the tree, and Cubism 2.x support status is `[unverified]` |
| Resource ids renumber silently on rebuild | A source build that looks correct behaves wrongly | Measured and bounded: identical resource sets link to identical ids, but inserting one string moves every later id; `aapt2 --stable-ids` fed a file built from the shipped table restores the factory ids exactly. Route decision 0008 item 5 requires that file on every link. The complete file now exists (`scripts/stable-ids.py`, 7,895 entries) and a whole-set link reproduces the shipped table entry for entry (`source-recovery-pipeline.md` §3.5.1) |
| 32-bit native libraries only | A 64-bit-only device cannot install any build, rebuilt or not | Unchanged by this project; documented in `../architecture/rendering-live2d.md` §7 |
| The signing key is lost | No in-place upgrade, ever | Unchanged; documented in `../development/known-limitations.md` §1 |
| No device | The runtime half of behavioural equivalence is unobservable: launch, rendering, permission prompts, voice playback | The static half is now a gate (`tests/behaviour/`), so a rebuild cannot silently lose a component, a permission or a public member; the device steps stay in `review-report.md`'s design |
| 21,828 first-party methods have no recorded semantic status | Reading the first-party layer still means reading smali | `semantic-map-coverage.md` §5 states the gap and orders the work that closes it |

## 5. What to do next, in order

1. ~~Freeze a complete `--stable-ids` file for all 7,895 shipped resource ids, then
   link the whole resource set through it and diff the resulting table against the
   shipped one.~~ **Done**: `scripts/stable-ids.py` generates the 7,895-entry file,
   `scripts/resource-table-link.ps1` links all 2,353 compiled units and reconciles every
   entry, and the result equals the shipped table, 7,903 of 7,903 with none added,
   missing or renumbered (`source-recovery-pipeline.md` §3.5.1,
   `../../experiments/gradle-recovery/reports/resource-table-reconciliation.md`). The
   remaining work in this area is the `R` class, which aapt2 cannot emit for this table
   because sixteen resource names are Java keywords.
2. Convert the 92 Launcher3 classes with first-party call edges, one at a time,
   against the checked-out upstream `android-8.1.0_r1` source
   (`tools/analysis/upstream-match.py` resolves each file to a class), and
   re-verify entry equivalence after each. Eight classes in that package come from
   `android-7.1.2_r1` and one from `android-9.0.0_r1`, so they must be taken from
   the generation they came from, not from 8.1.
3. Rebuild the character layer against the documented pipeline, starting with
   model loading and the frame loop, because that is where the 51 classes and
   their 16,560 instructions concentrate.
4. Attach a 32-bit-capable device and run `tools/device/device-smoke.ps1` on a
   signed build. Until then no claim in this repository may say "works".

## Sources

- `character-system-recovery.md` §1–§6 — engine identity, class counts, rendering
  chain, lip sync, expressions, bundle structure, upgrade assessment.
- `network-data-recovery.md` §2, §4, §5 — endpoints, persistence inventory,
  offline capability per feature.
- `launcher-upstream-identification.md` §1–§5, §7.9 — version pin, file
  accounting, first-party edges, the `.source`-name warning.
- `source-recovery-pipeline.md` §1–§4 — toolchain inventory, compile results,
  resource-id measurement, hybrid result.
- `../decisions/0008-reconstruction-route.md` — the route these priorities follow.
- `semantic-map-coverage.md` §4–§5 — what is named and the honest gap.
- `../development/known-limitations.md` §1–§2 — the device, SDK and JDK gaps.
- `../../data/contracts/endpoint-coverage.md`, `asset-formats.md` — the contract
  detail behind the network and asset rows.
