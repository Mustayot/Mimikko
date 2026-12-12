# Patch history and known defects

What each historical modification actually changed, in what order, and what the known
defects are rooted in. Patch *bodies* are deliberately omitted (SPEC §10): this
document records locations, semantics and evidence, not copy-pasteable smali.

Pass date: 2026-12-12. Evidence tags per SPEC §5.

## 1. How this history was reconstructed

Three sources were cross-checked against each other:

1. **Direct measurement.** Each of the 19 numbered builds plus the mother build was
   opened and its `classes*.dex` and `AndroidManifest.xml` entries hashed (see
   `docs/research/version-lineage.md` §5.2 for the table). Every distinct digest is a
   fingerprint of "something changed here". `[verified]`
2. **Smali-level diff.** The official 2.7.6 build was disassembled with apktool 2.9.3
   and diffed file-by-file against `archived/decoded`. This yields the *cumulative*
   set of code edits present in v19, independent of what the changelog claims. `[verified]`
3. **Documentary record.** `<local>/historical/research/upstream/APK更新日志.md` (the APK changelog) and
   `<local>/historical/docs-development/交接文档_给下一个AI.md` (`handover document`) supply the
   per-version intent and the defect narrative. `[reported]`

In-code markers make the chronology self-documenting: the v19 tree contains **15
`# PATCH` comments across 7 files** `[verified]`. Each marker names the generation
that introduced it (`v5`, `v6`, `v7 (T2 …)`, `v8 (T2c …)`, `T5-A`, or unnumbered).
A further 5 files carry edits with **no** marker — those are the v01-era
constant-return rewrites.

## 2. The three layers

| Layer | What lives there | Evidence of change |
|---|---|---|
| **Resource layer** | `resources.arsc`, `res/**`, `assets/**` | 5 launcher icons replaced in the mother; 9 offline-rendered preview PNGs injected in v18 → entry-level diff shows `assets/previews/*.png` present in v19 and absent from official `[verified]` |
| **Manifest layer** | `AndroidManifest.xml` | 3 permissions removed in the mother, 3 restored in v19; decoded manifest carries 36 `uses-permission` lines `[verified]` |
| **Code layer** | `classes*.dex` | 12 smali files edited; `classes.dex` digest changes at 14 distinct versions; `classes2.dex` at 8 `[verified]` |

Prior planning material described the work as sticking to "the resource and manifest
layers". That is wrong for v01 onward: the bulk of the project's modifications are
code-level. Only the 2023 mother-build edit was a pure resource/manifest/signature
operation. `[verified]`

## 3. Chronology

Column "DEX fingerprint" is the first 12 hex characters of the SHA-256-free MD5 of
`classes.dex`; a changing value means the main dex was rebuilt with different content.
`[verified]`

| Version | `classes.dex` | Layer(s) touched | What it did | Defect introduced |
|---|---|---|---|---|
| mother (2023-05-01) | `c3a9342b3417` | resource + manifest + signature | rename, version bump, 5 icons, 3 permissions deleted, re-sign | removed `INTERNET` |
| v01 | `bdd57f397f67` | code | 8 membership/entitlement predicates rewritten to constants | none known |
| v02 | `248aed0280c0` | code | hard-coded 8-outfit list injected into the outfit presenter; list 1 → 9 | duplicate outfits (latent) |
| v03 | `070834342e10` | code | fake VIP level 8 / 9178 days; avatar and display-name edits routed to local storage | none known |
| v04 | `2725bf407cea` | code | full-level label; avatar change written to the local database | **assistant page crashed on entry** |
| v05 | `510467204704` | code | replaced the v04 database write with `SharedPreferences`; colour entry fixed; outfit save writes back locally | — |
| v06 | `371b571a1ff2` | code | removed the duplicate outfit-injection call | — (fixes v02's latent duplicate) |
| v07 | `b3813db7cd60` | code | display-name predicate changed to "name is empty" | **closed the rename entry point** |
| v08 | `390a56165b7b` | code | outfit list extended 8 → 9 to add the default outfit | **two copies of the default outfit when a device skin pack exists** |
| v09 | `9d87f5c1ae3c` | code | display-name predicate reverted to empty-check | rename entry point restored, but confirming the rename froze the UI |
| v10 | `5b470897d254` | code | removed the main-thread synchronous database write from the rename path | — |
| v11 | `5b470897d254` | code (`classes2.dex` changed) | added a model-file existence gate before Live2D rebuild | — |
| v12 | `b92cf55d7ff7` | code (`classes.dex` and `classes3.dex` changed) | added an interceptor plus 8 local cover images | **crash: inverted `startsWith` test** |
| v13 | `50443a26e770` | code | interceptor rewritten, aggressive home guard | **crash persisted** |
| v14 | `bde75626139f` | code | interceptor rolled back, silent home guard + crash guard | **stale `classes3.dex` reused** |
| v15 | `5b470897d254` | code | guard classes deleted from main dex | **`classes3.dex` still stale** |
| v16 | `5b470897d254` | code | stale `classes3.dex` discarded | regression baseline (equals v11 clean state) |
| v17 | `5b470897d254` | code (`classes2.dex` changed) | fixed a `VerifyError` in the model gate | — (makes the outfit list openable) |
| v18 | `40dcbc0fb30d` | code + resource | 9 offline-rendered Live2D preview images added to `assets/previews/` | — |
| v19 | `40dcbc0fb30d` | manifest only | restored `INTERNET`, `REQUEST_INSTALL_PACKAGES`, `com.mimikko.common.permissions.ACTION_VIEW` plus the matching `<permission>` | — |

Two size bands corroborate the resource-layer story without any diff: v01–v11 are
73.4 MB, v12–v17 are 74.1 MB (first local image injection), v18–v19 are 74.3 MB
(9 preview images). `[reported]` from the changelog; the millimetre-level byte sizes
in §5.2 of the lineage document are `[verified]`.

Only four versions are documented as unusable: v12–v15 (they crash). v07 and v08 are
documented as behaviourally wrong. `[reported]`

## 4. Cumulative code-level inventory in v19

Eighteen patch sites in twelve files, listed with the class each belongs to and the
semantic effect. Line numbers are into `archived/decoded/**` as it stands today.

| # | File | Member(s) | Semantic effect | Gen | In-code marker |
|---|---|---|---|---|---|
| 1 | `smali/com/mimikko/common/b.smali` | `Xo()` (VIP status), `Xq()` (login flag) | both reduced to returning a constant instead of reading the shared `ContentProvider` | v01 | none |
| 2 | `smali/def/bma.smali` | `Xq()`, `isVip()` | both reduced to constants; the `monitor`-based original bodies removed | v01 | none |
| 3 | `smali/def/bma.smali` | `aCV()` | when no server session ever succeeded, synthesise an in-memory user entity (id/avatar from `SharedPreferences` keys `key_local_id` / `key_local_avatar`) instead of a database row | v05 | `:205` |
| 4 | `smali/def/bma.smali` | `lB()` (avatar), `lC()` (id) | persistence moved from a blocking database write to `SharedPreferences` | v05 | `:1758`, `:1812` |
| 5 | `smali/com/mimikko/user/beans/models/UserEntity.smali` | `isVip()` | reduced to a constant | v01 | none |
| 6 | `smali/com/mimikko/user/function/main/c.smali` | `isVip()` | reduced to a constant | v01 | none |
| 7 | `smali/com/mimikko/servant/utils/f.smali` | `isLocked()` | reduced to a constant | v01 | none |
| 8 | `smali_classes2/com/mimikko/servant/beans/ServantAppearanceData.smali` | `needDownload()` | reduced to a constant, so no outfit is ever treated as "must download" | v01 | none |
| 9 | `smali/com/mimikko/user/function/main/UserCenterActivity.smali` | `aBg()` | returns a synthesised VIP record (level 8, far-future expiry, 0 "can upgrade", 9,178 active days) | v03 | `:480` |
| 10 | `smali_classes2/com/mimikko/user/function/main/a$4.smali` | `cE(Z)` | on upload failure, keeps the locally picked image path as the avatar and broadcasts the change instead of deleting the file and showing a failure toast | v03 | `:134` |
| 11 | `smali/com/mimikko/user/function/main/a.smali` | `aAV()`, `dqO` flag init, ID-change branch | display-name predicate restored to "is the name empty"; the rename entry point re-opened; the ID change performed locally instead of via a network call; the main-thread synchronous database write (`bma.fD(true)`) removed | v07 / v09 / v10 | `:120`, `:190`, `:817`, `:825` |
| 12 | `smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali` | `jt(String)` | level label forced to the literal `Lv 100 ★ 满级` (`Lv 100 ★ max level`) at the view layer only | v04 | `:2592` |
| 13 | `smali/com/mimikko/servant/function/myservant/b.smali` | new method `ayA()V` at `:1264` — the official build has no such member | parses a hard-coded JSON array describing 8 outfits and appends them to the in-memory outfit list, setting each cover to `file:///android_asset/previews/*.png` | v02 | (inside the `:1151`–`:1310` region) |
| 14 | `smali/com/mimikko/servant/function/myservant/b.smali` | `n(b)` bridge at `:2860` | v02 added an extra outfit-injection call here, which made one refresh inject the 8 outfits twice; v06 removed it, so the v19 body is semantically identical to the official body and differs only by a comment and an unused extra local | v02 / v06 | `:2864` |
| 15 | `smali/com/mimikko/servant/function/myservant/b.smali` | `ayi()` from `:1115`, insertion at `:1151` | when no appearance is matched, fall back to the first element of the outfit list so the colour/outfit entry stays usable | v05 | `:1151` |
| 16 | `smali/com/mimikko/servant/function/myservant/b.smali` | `axX()` from `:3359`, insertion at `:3423` | same fallback, placed to prevent a null-pointer crash when the appearance page opens | v04/v05 | `:3423` |
| 17 | `smali_classes2/com/mimikko/servant/function/appearance/b.smali` | `axu()` around `:469` | on save, write the chosen appearance and colour back into the local config, because the original only reported to the server | v05 | `:469` |
| 18 | `smali_classes2/com/mimikko/servant/function/appearance/b.smali` | new method `ayB(ServantAppearanceData)Z` at `:799`, called first in `b(ServantAppearanceData)` at `:533` | returns "bail out" when the model file for the requested appearance is missing, guarding the Live2D rebuild | v11 | `:533` |

No new `.smali` **files** were ever added: the official disassembly and the v19 tree
both contain exactly 16,160 files with zero set difference `[verified]`. Every patch
therefore lives inside an existing class, either by rewriting an existing method body
or by appending a private method to an existing class.

## 5. Defect catalogue

### D1 — assistant page crashed on entry (v04, fixed in v05)

Root cause: the v04 avatar patch persisted the user entity through the `requery`
database on the UI thread while the assistant presenter was still constructing; the
write left the entity in a state the presenter did not expect. Fix: the write was
moved to `SharedPreferences` (`def/bma.smali:1758`, `:1812`) and the entity was
synthesised in memory instead of read back from the store (`:205`). `[reported]` for
the crash mechanism; the current code state is `[verified]`.

### D2 — rename entry point closed (v07, fixed in v09)

Root cause: v07 changed the display-name predicate from `isModifyUserName()` to
"name is empty". That predicate's result is also stored into the `dqO` flag, and a
`dqO == true` value makes the name click return immediately and turns the avatar
click into "copy name". Fix in v09 restored the empty-check semantics, and v10 removed
a separate synchronous database write that made confirming the rename freeze the UI.
`[verified]` — both facts are visible in `smali/com/mimikko/user/function/main/a.smali`
at `:120` and `:190`, and the freeze fix is annotated at `:825`.

### D3 — duplicate default outfit (v08, superseded)

Root cause: v08 extended the hard-coded outfit list from 8 to 9 to add the default
outfit, but when the device already had a skin pack installed for that outfit the
list ended up holding it twice. Superseded by the v16 rollback and the v02/v06
injection scheme. `[reported]`; the current tree contains 8 hard-coded entries plus
whatever the local store provides, and the duplicate-injection call is gone
(`b.smali:2864`) `[verified]`.

### D4 — v12…v15 crash on launch

Root cause: `apktool b` was run incrementally, and it silently reused a stale
`classes3.dex` from the build directory instead of recompiling the changed
`smali_classes3` tree, producing a `VerifyError` in the guard class. The dex-digest
table shows this precisely: v13/v14/v15 all carry the same `classes3.dex` digest
`5d1a391267cc`, and v16 restores `43a82496e80a`. `[verified]`

This is the single most instructive defect in the project: it is a *toolchain* defect,
not a code defect, and it silently produced installable-but-broken packages. The
changelog records the workaround ("delete `decoded/build/` and pass `--force-all`,
then compare every `classes*.dex` digest") `[reported]`.

### D5 — `VerifyError` in the model gate (fixed in v17)

The v11 model-existence gate initially used constructs that failed dex verification;
v17 corrected them, changing `classes2.dex` (`226062549f33`) while leaving
`classes.dex` untouched. `[verified]` for the digest change; `[reported]` for the
`VerifyError` diagnosis.

### D6 — the three broken assistant-page features

Claim under adjudication, from prior planning material:

> "The three failures — `aye()`, `ayb()`, `axU()` — are not three bugs but one empty
> table; construct a valid `RewardInfo`, call `b(RewardInfo)`, and all three come back
> to life with a single stub."

All three members are in
`archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali`
(`.source "MyServantPresenter.java"`, 4,781 lines): `aye()` at `:769`, `axU()` at
`:3124`, `ayb()` at `:3933`. The data sink `b(RewardInfo)` is at `:1448`. `[verified]`

What each one actually reads:

| Member | Precondition it depends on | Failure mode when the server is gone |
|---|---|---|
| `aye()` `:769` | `dhA`, a `SparseArray` of level descriptions (`:33`), populated by `bs(...)` from `RewardInfo.getLevelInfo()` | both `dhA` lookups in the method body return `null`, the empty-description branches are taken, and the row is rendered non-interactive |
| `ayb()` `:3933` | `dhw` flag, then `dhB`, a `List` of nicknames (`:43`), populated by `bt(...)` from `RewardInfo.getNickNames()` | the size check at `:3941`–`:3945` short-circuits to the "loading data" branch, so nothing happens after the toast |
| `axU()` `:3124` | login flag (`common/b.Xq()`) at `:3128`, then `dhC` non-null and `dhC.getEnergy() > 0` at `:3159`–`:3168`, then a **network call** `ServantService.jz(servantId)` at `:3204` whose observer is `b$1` | the request is dispatched and fails; `b$1.cE(Z)` (`smali_classes2/…/myservant/b$1.smali:81`) only writes a debug log, so the user sees nothing |

`[verified]` for all three rows — read from the files cited.

Two further facts change the picture:

1. The presenter **already** builds an empty `RewardInfo` and calls `b(RewardInfo)`
   when the network fetch did not succeed: at `b.smali:4717`–`:4721` it constructs a
   default `RewardInfo` and passes it to `b(...)`. So the fallback path is live and
   *works* — it simply fills both tables with nothing. The fix therefore has to
   supply a **populated** `RewardInfo`, not merely a non-null one. `[verified]`
2. `axU()` does not read `dhA` or `dhB` at all. Its silence has a different cause: an
   unreachable exchange endpoint plus a no-op error callback. `[verified]`

**Adjudication: the "one root cause" claim is only two-thirds true.**

- `aye()` and `ayb()` do share one upstream dependency: no server ⇒ no populated
  `RewardInfo` ⇒ both tables empty. A single populated-`RewardInfo` stub restores
  both. `[inferred]`, code-path proven, device-untested.
- `axU()` is a separate defect. It needs (a) a non-zero energy value, which a stub
  `RewardInfo` can supply, **and** (b) a reachable exchange response or a local
  substitute for `b$1`'s success path. A `RewardInfo` stub alone does not make the
  exchange work; it only moves the failure one step later.
- Therefore: "one stub fixes all three" is **not** established. Two of three are
  shared; the third is not. `[verified]` at the code level; the on-device outcome is
  `[unverified]` — no build was installed or exercised this pass, and prior material
  also records that no device test of the stub was ever run.

### D7 — voice-file verification false negative

`archived/decoded/smali_classes3/def/bky.smali` (`.source "ServantService.java"`)
declares `client/Servant/VerifyFileByLevel` at `:79` and
`client/Servant/VerifyFileByNickname` at `:535`. `[verified]`

The app's claim "the Lv1 Chinese voice files are incomplete" is a *verification
failure*, not a missing-file condition:

- the single bundled servant package
  `<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` holds
  779 entries: 320 `.mtn`, 290 `.ogg`, 63 `.json`, 51 `.png`, 9 `.moc` `[verified]`;
- the payloads inside that zip are encrypted (0 of 290 `.ogg` entries begin with the
  `OggS` magic; the three `.moc` payloads all share an identical 16-byte ciphertext
  prefix, consistent with a zero IV and a shared plaintext header) `[verified]`;
- prior work records that all 290 `.ogg` decrypt cleanly once the key is applied, and
  that the package is AES-128-CBC, zero IV, PKCS#7 `[reported]` — decryption was not
  re-run this pass; payload decryption is owned by `docs/research/asset-format-and-encryption.md`;
- every entry in the package is `level = 1`, i.e. the tier that ships inside the APK;
  higher tiers were always server-delivered and are gone with the backend `[reported]`.

So the correct characterisation is: the files are present and complete for the tier
that was ever shipped in-box; the "incomplete" verdict is produced by a failed
verification round-trip. Short-circuiting the verification call is sufficient and no
asset needs to be added `[inferred]` from the above.

### D8 — "exchange does nothing"

Reproduced mechanism, from code only:

1. `axU()` (`b.smali:3124`) first checks the login flag. The flag is patched to a
   constant `true`, so the "please log in" toast never appears. `[verified]`
2. It then checks `dhC`/energy. With the empty fallback `RewardInfo` of §D6 the energy
   is 0, so the "not enough energy" toast *should* appear — unless `dhC` is non-null
   and energy happens to be positive, in which case it proceeds. `[verified]` for the
   branch structure; which branch a real device takes is `[unverified]`.
3. If it proceeds, it dispatches the exchange request and attaches `b$1`. `b$1.onSuccess`
   requires a non-null `RewardInfo`; `b$1.cE(Z)` only logs. Nothing user-visible is
   ever produced on failure. `[verified]`

Note the prior explanation recorded in project material — "the login flag genuinely
reads `true` from the shared `ContentProvider`" — is **not** the mechanism in the
shipped builds. Both `com/mimikko/common/b.Xq()` and `def/bma.Xq()` were rewritten to
return a constant in v01, so the content provider is never consulted. The observable
behaviour (always logged in) is the same; the cause is a patch, not a live session.
`[verified]`

## 6. What was never verified

- No build was installed or executed this pass. Every behavioural statement above is
  derived from code structure plus prior recorded observations, never from a fresh
  device run.
- The 19 numbered builds' build timestamps and the "known broken" flags are taken
  from the changelog `[reported]`; only their dex and manifest digests were
  re-measured `[verified]`.
- Whether the v19 smali actually assembles into a dex that behaves as the smali
  suggests is not proven (see `docs/research/version-lineage.md` §5.5).

## Sources

- `<repo>/archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali` (`:33`, `:43`, `:53`, `:769`, `:1151`, `:1264`, `:1448`, `:2860`, `:2864`, `:3124`, `:3423`, `:3933`, `:4717`–`:4721`)
- `<repo>/archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/b$1.smali` (`:43`–`:104`)
- `<repo>/archived/decoded/smali/com/mimikko/common/b.smali`, `smali/def/bma.smali` (`:205`, `:1758`, `:1812`), `smali/com/mimikko/user/function/main/a.smali` (`:120`, `:190`, `:817`, `:825`)
- `<repo>/archived/decoded/smali_classes2/com/mimikko/servant/function/appearance/b.smali` (`:469`, `:533`, `:799`), `.../myservant/MyServantActivity.smali` (`:2592`), `.../user/function/main/a$4.smali` (`:134`), `.../user/function/main/UserCenterActivity.smali` (`:480`)
- `<repo>/archived/decoded/smali_classes3/def/bky.smali` (`:79`, `:535`)
- `<repo>/<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip`
- `<repo>/<local>/historical/research/upstream/APK更新日志.md` (`APK changelog`, lines 32–57, 83–105)
- `<repo>/<local>/historical/docs-development/交接文档_给下一个AI.md` (`handover document`, lines 840–940, 1062–1102)
- `<repo>/<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` (`network-failure root cause and assistant-page diagnosis`, lines 111–140, 173–191)
- `<repo>/<local>/historical/docs-planning/工程现状报告_给高级模型.md` (`engineering status report`, §3.2, §4.2, §6.1)
- `<repo>/<local>/historical/docs-planning/README_v19_改造可行性.md` (`v19 modification feasibility`, §4.2, §4.3)
- `<repo>/<local>/historical/research/deobfuscation/反混淆交付自检报告.md` (`deobfuscation delivery self-check`, §2.4)
- Scratch: `<local>/_scratch/B2/smali_diff.json`, `<local>/_scratch/B2/smali_diffs.txt`, `<local>/_scratch/B2/dex_history.json`
