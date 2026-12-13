# Original character qualification

**BLOCKED: no qualified original model and runtime pair.** [#32](https://github.com/Mustayot/Mimikko/issues/32) supplies evidence to [#11](https://github.com/Mustayot/Mimikko/issues/11), not a renderer decision. Base `e125c6448468ba67575c5b6dfd4fa6345dfd0b3c`. Use the [reference pins](classic-reference.md#reference-pins): official 2.7.6 (L1) controls every comparison. Patched v19 (L3) supplies leads, never missing L1 defaults. [reported] The [candidate](../../app/README.md#renderer-decision) has test birds and generated calls, not originals.

[unverified] For **every** item below, L1 membership, first-use selection, integrity and coverage are UNKNOWN. Inspection here covers repository text and directory metadata only. No approval established for protected payload access, integration, local playback or distribution. Original-content builds and Android runs on all tracks: NOT_RUN. No exception requested. Unknown is not absent or corrupt.

## Frozen inputs

[verified] Git directory metadata at the pinned revision for [servants](../../archived/decoded/assets/servants) gives these three entries. Recheck without opening payloads with `git ls-tree -l e125c64:archived/decoded/assets/servants` in a full clone. Git blob IDs identify tracked objects, not inner files or L1 provenance.

| L3 file | Bytes | Git blob |
| --- | ---: | --- |
| `acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` | 49,705,224 | `0295e53f208d46efb8fd6742b2347489d2d71b50` |
| `servant_model.hitarea.json` | 976 | `02ae7b658e591c4b2b1994af8bd796d5b26df47f` |
| `servant_model.physics.json` | 5,136 | `8cacdf9f5838dd80a013da0dd683733db7a1f3d2` |

[verified] [Initializer](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/ServantInitUtils.smali) lines 53 and 236 name that ZIP. [Helper](../../archived/decoded/smali_classes3/def/bkw.smali) lines 141–180 points to **one** physics and one hit-area fallback here. [reported] The [asset study](../architecture/character-assets.md) §5 counts two global physics files but names just one. Do not assume an eleventh physics input without another locator. A fallback's presence does not prove selection.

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
- P [verified]: [patched presenter](../../archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali) line 1267 gives eight one-color entries. Its skin IDs and preview stems agree with §3.4; line 1254 names the separate formula preview. This checks catalog labels, **not** file presence inside the ZIP. [reported] [Format contract](../../data/contracts/asset-formats.md) §1.4 independently records the C2 pair and only a partial texture name. The [nine preview names](../../archived/decoded/assets/previews) are patch leads, not original store imagery.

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

## Sources

- [Reference ledger](classic-reference.md), [candidate renderer boundary](../../app/README.md#renderer-decision), [material policy](../development/third-party-material.md) §§1–3.
- [Asset study](../architecture/character-assets.md) §§1–6, [format contract](../../data/contracts/asset-formats.md) §1, [character study](character-system-recovery.md) §§2–4 and linked L3 directories and descriptors above.
