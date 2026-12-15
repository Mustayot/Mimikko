# Original character qualification

**BLOCKED: no qualified original model and runtime pair.** [#32](https://github.com/Mustayot/Mimikko/issues/32) supplies evidence to [#11](https://github.com/Mustayot/Mimikko/issues/11), not a renderer decision. Base `e125c6448468ba67575c5b6dfd4fa6345dfd0b3c`. Use the [reference pins](classic-reference.md#reference-pins): official 2.7.6 (L1) controls every comparison. Patched v19 (L3) supplies leads, never missing L1 defaults. [reported] The [candidate](../../app/README.md#renderer-decision) has test birds and generated calls, not originals.

[unverified] Beyond the outer records below, L1 variant membership, first-use selection, integrity and coverage are UNKNOWN. Inspection covers repository text, directory metadata and the pinned APKs' central directories only. No approval established for protected payload access, integration, local playback or distribution. Original-content integration builds and Android runs on all tracks: NOT_RUN. No exception requested. Unknown is not absent or corrupt.

## Frozen inputs

[verified] The [upstream](../../upstream) and [baseline](../../baseline) directory records match the ledger sizes for L1 (75,853,825 bytes) and L3 (77,954,996 bytes). The initial directory check did not open the APKs. A byte match of the nested ZIP remains [unverified].

[verified] Git directory metadata at the pinned revision for [servants](../../archived/decoded/assets/servants) gives these three entries. Recheck without opening payloads with `git ls-tree -l e125c64:archived/decoded/assets/servants` in a full clone. Git blob IDs identify tracked objects, not inner files or L1 provenance.

| L3 file | Bytes | Git blob |
| --- | ---: | --- |
| `acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` | 49,705,224 | `0295e53f208d46efb8fd6742b2347489d2d71b50` |
| `servant_model.hitarea.json` | 976 | `02ae7b658e591c4b2b1994af8bd796d5b26df47f` |
| `servant_model.physics.json` | 5,136 | `8cacdf9f5838dd80a013da0dd683733db7a1f3d2` |

[verified] [Initializer](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/ServantInitUtils.smali) lines 53 and 236 name that ZIP. [Helper](../../archived/decoded/smali_classes3/def/bkw.smali) lines 141–180 point to **one** physics and one hit-area fallback here. [reported] The [asset study](../architecture/character-assets.md) §5 counts two global physics files but names just one. Do not assume an eleventh physics input without another locator. A fallback's presence does not prove selection.

## Official outer records

[verified, L1/L3 static] [Full-checkout check at 5aa7769](https://github.com/Mustayot/Mimikko/actions/runs/49087932979/job/150997650236) passed the independent L1 signer check and [both APK digest pins](../../tests/ci/test_reference_character.py). In each central directory the three records above are the **only files directly or indirectly under** `assets/servants/`, each listed once. All three declared uncompressed lengths and CRC fields agree between the APKs. Only two of three match on both compression method and packed length. Do not infer either a content mismatch or byte identity. The comparison did not open any member, recompute any member CRC or inspect the nested archive.

[verified, L1/L3 static] Both directories expose the same five native library paths per ABI under `lib/`: armeabi-v7a and x86 only. No arm64-v8a or x86_64 path there. Use an image with matching 32-bit support for the reference experiment. This does not establish ELF architecture, loadability, alignment, the dependency graph, or a native requirement for the Java/GLES character path.

Reproduce in a full checkout with `python -B -m unittest discover -s tests/ci -p test_reference_character.py -v`; run the [separate signature check](../development/build-and-test.md#isolated-reference-passes) on the same revision. The first missing input for #41 is no longer a locator for the outer package: it is an authorized variant-level manifest and usable export binding one L1 skin/color to its model, ordered atlases, hit and physics, action, body, lip and voice. None of those inner relationships or use grants follows from these results. #32 still needs a separately permitted compatible runtime and matched isolated Android evidence.

## Variant register

[reported] One described pack: Mengmengnai, tier 1, `zh-CN`. The [skin key](../architecture/character-assets.md) §3.4 maps C1–C9 in [ledger order](classic-reference.md#character-and-state-leads) to nine skin UUIDs, not nine characters. Join each row below to that skin by C key. Suffixes are tracking keys, **not** UI order. A color requires its own setting and texture bindings, not just its swatch.

| Key | Appearance or color gloss | Color UUID | Swatch | Evidence |
| --- | --- | --- | --- | --- |
| C1.1 | default | `0d941b2d-848e-4459-b572-e4a040768d2b` | `#ff80aa` | F |
| C1.2 | royal blue | `05f77fcd-e5f9-404d-a344-27a17fab18f4` | `#45b0e5` | F |
| C1.3 | clear sky | `09a8c51f-b120-4b42-9c9f-16173442a66f` | `#3dcccc` | F |
| C1.4 | cherry | `117a4fbe-a058-46bf-9df0-c14c33f0e205` | `#e54545` | F |
| C1.5 | jet black | `4f4f62bc-008e-4f35-b516-303fc12a70d1` | `#4d4d4d` | F |
| C1.6 | UNKNOWN | UNKNOWN | UNKNOWN | F gap |
| C1.7 | UNKNOWN | UNKNOWN | UNKNOWN | F gap |
| C1.8 | UNKNOWN | UNKNOWN | UNKNOWN | F gap |
| C2.1 | sleep, default | `c1e951a4-4078-4f54-acf9-fe46b3bad754` | `#ff80aa` | P |
| C3.1 | autumn, default | `0459731a-b915-43b2-b0a8-b62d15a7c0ac` | `#ff80aa` | P |
| C4.1 | spring, default | `b1383d24-6c9a-4ee6-9aa6-efe894cf52df` | `#ff80aa` | P |
| C5.1 | maid, default | `768d0a8c-895a-4c58-8ac7-a2f70fc89c5a` | `#ff80aa` | P |
| C6.1 | bride, default | `f97ae3b6-0eff-48bc-af05-061a16f579c3` | `#ff80aa` | P |
| C7.1 | summer, default | `78982d4f-ff5c-4feb-b02b-d4897c31eced` | `#ff80aa` | P |
| C8.1 | idol, default | `fd66dda7-38b4-4708-8eb7-fa202b62012b` | `#ff80aa` | P |
| C9.1 | winter, default | `1b6569af-779f-4365-b8a8-06c04bc8c75c` | `#ff80aa` | P |

- F [reported]: [default list](../architecture/character-assets.md) §3.3 stops after five of eight. The azure setting in §3.2 names the C1 model and **three ordered** atlas UUIDs but does not show a color UUID. Keep it unjoined; do not add a ninth color or assign a slot by translation.
- P [verified]: [patched presenter](../../archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali) line 1267 gives eight one-color entries. Its skin IDs and preview stems agree with §3.4; line 1254 names the separate formula preview. This checks catalog labels, **not** file presence inside the ZIP. [reported] [Format contract](../../data/contracts/asset-formats.md) §1.4 also records the C2 pair and only a partial texture name. The [nine preview names](../../archived/decoded/assets/previews) are patch leads, not original store imagery.

## Dependency and integrity gaps

[reported] L3 only, from [pack layout and action samples](../architecture/character-assets.md) §§1–6, [format contract](../../data/contracts/asset-formats.md) §1 and [character study](character-system-recovery.md) §§2–4. These are record locators, not a fresh inside-ZIP listing.

| Key | Required join | Unresolved check |
| --- | --- | --- |
| C.meta | `meta.json` → character ID, language, tier, view matrix, cover `85f90d8f-3458-4ed8-b817-b457973dc8ae.png` | Matrix application, original cover and placement |
| C1–C9 | `skin_default.json` or catalog → `skins/<skin>/index.json` and `<color>/index.json` | Ordering, ownership and persisted default |
| Each color | `<color>.model.json` → parent `<skin>.moc` (Cubism 2), `.physics.json`, `.hitarea.json` and ordered color-local PNGs | Per-binding paths, dimensions, alpha, UVs and filters |
| C.hit | Part ID → gesture and action name, e.g. `D_REF.FACE` → `tap_face` | Per-skin part coverage, coordinate transform and misses |
| C.action | `action_categories.json` (94) → `actions.json` (404 records using 89 categories) | Priority, language, tier, salutation, eligibility, duration and fades |
| C.body | 84 distinct motion references; 90 `motions/*.mimikko.mtn` files | Resolve every path; text format alone does not validate curves |
| C.voice | 273 distinct sound references; 290 `sounds/*.mimikko.ogg` (Vorbis) | Decode, duration, mute and missing clips |
| C.lip | 230 `lipsync/*.mimikko.mtn` stems reported within the sound set | Behavior for the other 60 sounds, mouth channels and timing |
| C.face | No dedicated `.exp.json` or pose reported; optional loaders exist | Verify motion-driven expression and pose per skin |
| C.extra | Languages, higher tiers, nickname, other characters and downloads | Original manifests, listings, entitlement and media UNKNOWN |

[reported] Action row 0 in §4.1 pairs body and voice stem `7f7b314e-ef92-46a3-8b07-fdcd8c440e08` (2,530 ms; fades 1,000/0 ms). Its lip file is not established by this row. The separate `00372871-99aa-4607-b7c9-0aee568a1ad1` example (§2 and format contract §1.5) illustrates three different resources with one stem. Do not join body by sound UUID or infer missing files from counts. A server verification failure is not proof of a bad local clip.

[inferred] Cross-check: 779 entries minus 46 directories gives 733 files. Subtract 320 motions, 290 voices, 63 JSON and 9 models: **51 PNGs** by extension. The 63 JSON reconcile as 4 root + 25 indices + 16 settings + 9 physics + 9 hit areas. The study §3.1 instead says **50 PNGs**. Its 48 atlas slots plus one cover account for 49 if unique; two PNG identities remain unexplained against 51. Do not label them textures or discard them. [reported] The historical checker in the character study §4 left all 320 motions outside its payload checks. [unverified] No full per-file manifest, successful playback or clean corruption verdict here.

## Runtime contract

[verified] L3 static evidence at the base revision. These are probes for L1, not implementation instructions to copy the archive.

- [Live2D](../../archived/decoded/smali_classes2/jp/live2d/Live2D.smali) lines 52, 139–141 and 167 distinguish version `2.0.06` from draw method `DEFAULT_2_1`. [Setting keys](../../archived/decoded/smali_classes3/def/auk.smali) lines 112–311 and [loader](../../archived/decoded/smali_classes3/def/aud.smali) lines 558–809 bind model, texture array, physics, hit areas and optional pose. Check each missing binding independently. The [surface](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali) lines 85–114 requests RGBA8888, depth 16, stencil 0 and translucent composition, not on top.
- [Controller](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali) lines 242–249, 401–408 and 746–784 show random selection, mute and priority/time branches. [Manager](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali) lines 481–580 requests sound before the model null check, conditionally starts lip then body, and passes duration to a separate callback. Invocation order is not speaker or presentation timing.
- [Order](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_service/ServantOrder.smali) lines 296–332 reads a zero fade as **2,000 ms**. The loader lines 1219–1248 and 1298–1386 pass the two body fades to `bMH`'s motion but set both corresponding lip parameters to **zero** before enqueueing on `bMI`. The lip branch skips paths containing `complete`. [Resolver](../../archived/decoded/smali_classes3/def/aum.smali) lines 44–55 delegates to the [path helper](../../archived/decoded/smali_classes3/def/auc.smali) lines 162–211; [servant helper](../../archived/decoded/smali_classes3/def/bkw.smali) lines 193–199 returns null, allowing `sounds` → `lipsync` and `.ogg` → `.mtn`. Do not apply one fade envelope to all three tracks by assumption.

## Access and next inputs

The [local-first workflow](../development/third-party-material.md#1-public-reference-access-and-material-rights) supersedes the earlier preliminary approval and release-readiness workflow in this study. Start with available repository character and runtime inputs; attempt local inventory, accessible archive inspection, integration, decoding, playback and Android execution in parallel. Request new material only when an actual missing input prevents progress. The historical evidence and unresolved technical findings below remain valid as recorded; they are not a requirement to stop all development until qualification is complete.

[verified] [Private tracking](../decisions/0009-track-the-build-inputs-in-the-private-remote.md#decision) preserves evidence only. The [material policy](../development/third-party-material.md) §§1–4 and [notices](../../THIRD_PARTY_NOTICES.md) distinguish vendor content, archived runtime and external viewer. No reuse grant is established by those records.

1. **Reference.** Use existing inputs directly for normal install and offline L1 observation under the [isolated passes](../development/build-and-test.md#isolated-reference-passes). A working reference APK does not establish a reusable SDK or content license.
2. **Content.** Reconcile the first usable eligible variant from existing inputs: model, original atlases, setting, physics, hits, action/category rows, paired motion, lip and recording. Use existing accessible local character inputs directly within the standing scope. Construct the variant manifest from available evidence and request a new export only for an actual missing or inaccessible dependency; record origin and technical integrity.
3. **Per-file reconciliation.** Outside Git, record track, source version, authorized manifest reference, relative entry ID, digest, byte count, parent keys, integrity result, use scope and private evidence locator for each item. Compare expected vs provided paths in both directions; distinguish missing, duplicate, unreferenced, unreadable, checksum mismatch and decode failure. Resolve texture order and action joins, including optional absences. Do not infer completeness from the example or reject unused files by default.
4. **Runtime.** Test available compatible runtime and dependency paths locally without waiting for publication clearance or another project approval. Record specific compatibility failures, missing files or concrete local-use restrictions and continue other paths. Public release is outside current scope.

[verified] As checked 2026-12-13, the [Java download](https://www.live2d.com/en/sdk/download/java/) requires agreement. Current [proprietary terms](https://www.live2d.com/eula/live2d-proprietary-software-license-agreement_en.html) §§1.5–1.6, 2, 5–6 address internal sharing, exemptions, redistribution and restrictions; [open terms](https://www.live2d.com/eula/live2d-open-software-license-agreement_en.html) §2 also condition distribution. [Expandable applications](https://www.live2d.com/en/sdk/license/expandable/) require special review before publication, including for individuals. Fully free projects generally do not qualify, with possible exceptions. [unverified] Applicability to a fixed catalog versus general model import is a deferred publication question, not a local runtime experiment prerequisite. Do not introduce an unrestricted importer, infer exemptions from non-commercial intent or apply modern terms retroactively to L3.

## Route comparison

**No selection.** [inferred] Evaluate in this order if prerequisites change. No change to [ADR 0008](../decisions/0008-reconstruction-route.md#decision); a conflicting integration needs a superseding decision. All routes lack qualified original inputs and an isolated Android run.

| Path | Reason to test or defer [inferred] | Blocker and next action |
| --- | --- | --- |
| Classic Java / GLES1 | Fewest expected content transformations; obsolete API and maintenance risk | No permitted standalone runtime; establish a licensed compatible build and its support owner |
| Narrow host bridge | Keep Home and its input routing if an authorized classic component needs separate graphics ownership | No approved component or interface; require documented APIs, update path and lifecycle control |
| WebView + Pixi | Only for a concrete advantage over the Android paths | No cleared legacy Web core; verify adapter terms, offline composition, coordinate scaling, audio and process recovery |
| Modern Java / Core | Supported authoring migration only; compare re-exported originals | No editable sources or authorized equivalent re-export, qualified Core or validated ID mapping |

- [reported] The [engine study](character-system-recovery.md) §§1–2 identifies Java and GL10, not a native Cubism library. This does not clear the rest of the APK. [verified] [Live2D's legacy FAQ](https://help.live2d.com/en/other/other_20/) says no new 2.1 SDK downloads or updates. This does not decide the availability or rights of any specific earlier license. No archive library or mirror as a substitute.
- [verified] The [Pixi adapter](https://github.com/guansss/pixi-live2d-display) distinguishes classic and newer cores. It does not establish a license for either. [reported] The [viewer inventory](../../THIRD_PARTY_NOTICES.md) §5 leaves its classic runtime provenance unresolved.
- [verified] [Editor migration](https://docs.live2d.com/en/cubism-editor-manual/convert-data-cubism-2-to-3/) needs `.cmox` and `.canx`, not deployed `.moc` and `.mtn`. Preserve ID remaps and check expression frame counts, loops, physics, texture slots and hit parts after export. The [Java sample](https://github.com/Live2D/CubismJavaSamples#live2d-cubism-core-for-java) omits Core. Neither its device table nor unrelated newer models qualify this launcher.

## Android handoff

[verified] In the documentation environment `command -v` returned 1 separately for `adb`, `emulator` and `apksigner`; `test -c /dev/kvm` returned 1. No isolated target available. [reported] [ABI inventory](../architecture/rendering-live2d.md) §7.1 shows 32-bit x86 and ARM native payloads on L1 and L3. **Proposed tests, not results:**

1. Follow the isolated passes on the proposed API 28 x86 image with fallback Home. Reset between L1, L3 and each candidate. Pin build, runtime, grants, content digests, display and GPU. Use the same original variant, action and initial state; identify random outcomes rather than comparing different clips. Record an unavailable original, a concrete access restriction or failed isolation; switch to a viable local path rather than blocking independent experiments.
2. For #32 first demonstrate original appearance and motion on that target. For #11 keep one Home underlay. Validate data off the UI thread, own GL resources on the rendering thread, discard stale completions, preserve the last good selection on failed swaps and release on surface loss. Compare with the same Home without the renderer for frame times and memory.
3. At matched timestamps compare silhouette, atlas seams, layering under icons, transparency, scale, gaze, physics, mouth and expression. Transform touch back to model coordinates; probe each hit boundary and miss, drag, cancellation, pinch, flick, shake, sleep, wake and competing desktop gestures. Log input, first displayed frame, audible onset, lip offsets, interruption and idle return on a shared timeline. Check mute, absent lip, focus loss, backgrounding, surface recreation, rapid switches and cold restart offline.
4. Repeat on current Android, including arm64 with 4 KB and 16 KB pages. Follow [Android's checks](https://developer.android.com/guide/practices/page-sizes) for all bundled native dependencies: inspect ABI coverage and ELF load alignment, run `zipalign -c -P 16 -v 4 candidate.apk` with the actual filename, confirm `adb shell getconf PAGE_SIZE` and run without relying on compatibility mode. A Java API does not prove a native-free APK.
5. Record each variant, failure and missing original against the [ledger verdicts](classic-reference.md#verdicts). Select only on paired visual, interaction and timing evidence plus maintainability. One demonstrated character cannot close #11; a standalone viewer, substitute or untested path cannot pass the Home checkpoint.

## Sources

- [Reference ledger](classic-reference.md), [candidate renderer boundary](../../app/README.md#renderer-decision), [material policy](../development/third-party-material.md) §§1–3.
- [Asset study](../architecture/character-assets.md) §§1–6, [format contract](../../data/contracts/asset-formats.md) §1, [character study](character-system-recovery.md) §§2–4 and linked L3 directories and descriptors above.
- [ABI inventory](../architecture/rendering-live2d.md) §7.1, [tracking decision](../decisions/0009-track-the-build-inputs-in-the-private-remote.md), [integration route](../decisions/0008-reconstruction-route.md), [third-party notices](../../THIRD_PARTY_NOTICES.md) and [validation matrix](../development/build-and-test.md).
- Live2D SDK terms, legacy FAQ, conversion manual, Java sample, Pixi adapter and Android page-size guidance linked at the relevant checks.
