# Version lineage

Use **L1 (official 2.7.6)** for the original desktop reference, **L3 (patched v19)** for legacy reproduction, and L5 only as a distinct launcher comparison. The local 4.0.1 label does not identify an official release. See §2 for provenance and [recovery status](recovery-status.md) for the maintained product.

This is a historical inventory. The paths below describe the research workspace, not today's clone. [ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) now places the [official samples](../../upstream/README.md) under `upstream/` and the [patched baseline](../../baseline/README.md) under `baseline/`. The historical signed rebuild and mother build are not part of those exceptions.

Pass date: 2026-12-12. Every non-trivial claim carries an evidence tag per the
governance spec, §5.

## 1. Path conventions used in this document

Absolute personal paths are historical evidence only, written as placeholders
(spec §8).

| Placeholder | Means |
|---|---|
| `<repo>` | this repository's working tree |
| `<workspace>` | the original read-only historical workspace the project was migrated from |
| `<local>` | the out-of-Git local archive that holds everything excluded from this repository |
| `<uploads>` | the external download folder that once held the official samples |

## 2. The five lineups that must not be confused

There are five distinct artifacts, two of which are commonly conflated because the
project's own documentation calls them both "4.0.1".

| # | Lineup | Real identity | Where it lives now |
|---|---|---|---|
| L1 | official 2.7.6 desktop build | `versionName=2.7.6`, `versionCode=8894` | `<repo>/<local>/upstream/official-2.7.6/` |
| L2 | "mother build" re-signed derivative of L1 | still `2.7.6` code, rewritten `versionName=4.0.1` / `versionCode=114514` | `<workspace>` only — **not** in `<repo>` |
| L3 | frozen v19 baseline, now named `archived` | L2 plus 19 generations of patches | `<repo>/archived/`, `<repo>/<local>/baseline/` |
| L4 | official 4.x "assistant" line | `versionName=4.4.2`, `versionCode=40243` | **no APK anywhere**; research artifacts only |
| L5 | official MimikkoUI pure-launcher | `com.mimikko.launcher`, `versionName=1.0.1`, `versionCode=962` | `<repo>/<local>/upstream/official-launcher-1.0.1/` |

The single most important correction to prior framing: the string `4.0.1` is **not**
an official version number of the desktop app. It is a hand-written edit applied to
L2 in 2023. The real official release is 2.7.6. `[verified]` — see §4.2 and §5.

### 2.1 Identity matrix

| Property | L1 official 2.7.6 | L2 mother | L3 archived (v19) | L3b archived-rebuilt | L5 launcher 1.0.1 |
|---|---|---|---|---|---|
| package | `com.mimikko.mimikkoui` | `com.mimikko.mimikkoui` | `com.mimikko.mimikkoui` | same | `com.mimikko.launcher` |
| `versionName` | `2.7.6` | `4.0.1` | `4.0.1` | `4.0.1` | `1.0.1` |
| `versionCode` | `8894` | `114514` | `114514` | `114514` | `962` |
| `platformBuildVersionCode/Name` | `8894` / `2.7.6` | `8894` / `2.7.6` (inconsistent with above) | `8894` / `2.7.6` | same | `962` / `1.0.1` |
| `minSdk` / `targetSdk` | 19 / 28 | 19 / 28 | 19 / 28 | 19 / 28 | 19 / 28 |
| `uses-permission` count | 36 | 33 | 36 | 36 | 31 `[reported]` |
| zip entries | 2423 | 2423 | 2393 | 2393 | 1645 |
| size (bytes) | 75,853,825 | 76,124,023 | 77,954,996 | 77,954,996 | 18,874,747 |
| whole-file MD5 | `0c4fdd1306d42506126a166ae7064d8d` | `959516941fd5e6b72ee7d465b1a51ccf` | `35c5649aa2d0642758debc5ed934532b` | `05092465b132d9ae945c3ce1b5869c07` | `f4ff4e714a842cb8f3956c540ab45ac9` |
| signer subject | `CN=Mimikko Technology, OU=mimikko.cn, O=mimikko.cn, L=Pudong, ST=Shanghai, C=CN` | `CN=np, OU=np, O=np, L=南京, ST=江苏, C=中国` (MT Manager test cert) | `C=US, O=Android, CN=Android Debug` | `C=US, O=Android, CN=Android Debug` (**different key**) | same as L1 |
| signer cert SHA-256 | `83:82:B5:A7:7E:93:C4:99:F9:00:B1:9C:03:FF:EA:5B:F8:5B:4C:18:10:86:55:51:9F:9B:E8:41:69:DE:B1:01` | `49:26:82:F8:77:60:7E:E9:9D:F2:DD:D2:BD:59:53:FD:72:7B:DF:6E:19:D3:97:DE:9D:BB:AF:D5:82:BC:AD:75` | `37:71:3B:C7:07:5B:63:B3:62:3D:4B:39:70:E2:11:F7:02:C4:0C:20:A3:05:B5:E2:5F:88:BB:31:C1:BB:D2:91` | `7D:07:CB:26:47:9B:B1:42:59:C2:DB:3C:0A:AB:2F:4F:B3:C5:1A:99:A9:5F:59:D4:BB:E9:90:2B:C7:53:77:6D` | = L1 |
| signature container | `META-INF/MIMIKKOU.RSA` + `.SF` | `META-INF/CERT.RSA` + `.SF` | `META-INF/ANDROIDD.RSA` + `.SF` | `META-INF/ANDROIDD.RSA` + `.SF` | `META-INF/MIMIKKOU.RSA` + `.SF` |

All rows above are `[verified]` by direct measurement this pass except the
`uses-permission` count for L5, which is `[reported]` from
`<local>/historical/research/launcher/官方纯净版_MimikkoUI1.0.1_取证与评估.md` (`official pure-launcher
1.0.1 forensics`); the L5 manifest string pool was checked and does contain
`android.permission.INTERNET` `[verified]`.

Certificates are public identity data, not secret material. No keystore, private
key or password exists in any workspace `[verified]` — `<repo>/<local>/dependencies/tools/`
contains only `apktool.jar` and `uber-apk-signer.jar`.

## 3. Artifact inventory: what exists on disk

### 3.1 Inside `<repo>`

| Path | Content | Notes |
|---|---|---|
| `<local>/upstream/official-2.7.6/` | L1 APK + 5 extracted launcher icons + `说明.txt` | the 5 PNGs are the official density set exported for reference `[reported]` |
| `<local>/upstream/official-launcher-1.0.1/` | L5 APK only | no extraction artifacts |
| `<local>/baseline/archived.apk` | L3, byte-frozen | MD5 `35c5649aa2d0…`, matches the changelog's v19 entry `[verified]` |
| `<local>/baseline/archived-rebuilt.apk` | L3 rebuilt from `archived/decoded` | differs from `archived.apk` in **one** zip entry, `META-INF/ANDROIDD.RSA` `[verified]` |
| `<local>/baseline/{build.log,sign.log,sign-embedded.log}` | build/sign transcripts of the rebuild | the signer transcripts are the only record of how `archived-rebuilt.apk` got its key |
| `archived/decoded/` | apktool 2.9.3 project: 16,160 smali, res, assets, lib, `AndroidManifest.xml`, `apktool.yml` | `apktool.yml` records `version: 2.9.3`, `apkFileName: app.apk` |
| `<local>/decompiled/` | jadx Java tree, 7,639 `.java` | reference only, not compilable |
| `<local>/deobfuscated/` | shadow Java tree, 7,639 `.java` | same tree with `def/` class names rewritten |

Two files in those trees are named `def/aux.java`. `aux` is a DOS reserved device
name, so Win32 path APIs (`Test-Path`, `Get-FileHash`, `Get-Item`) report "path does
not exist" while the files are present and readable. This is `[verified]` in prior
work and reproduced in the inventory: `_inventory/report-mimikko.txt` lists exactly
those two paths under "windows reserved basenames". Any tool that touches them must
use .NET IO or a Python `os`-level call.

### 3.2 Inside `<workspace>` only — the at-risk material

| Path | Content | Status |
|---|---|---|
| `旧版线_4.0.1/00_APK更新记录/01_母本/app.apk` | **L2, the mother build** (76,124,023 B) | present; the only copy `[verified]` |
| `旧版线_4.0.1/00_APK更新记录/02_版本/mimikkoui_v01.apk … mimikkoui_v19.apk` | all 19 patch generations | present `[verified]` |
| `旧版线_4.0.1/00_APK更新记录/03_非版本产物/` | 3 non-version artifacts | present `[verified]` |
| `旧版线_4.0.1/06_临时与作废/_作废包/mimikkoui_t1_t2_combined.apk` | abandoned experiment | present `[verified]` |
| `verify-v19/v19-rebuilt.apk` | the rebuild that `<local>/baseline/archived-rebuilt.apk` was copied from | present, same MD5 `[verified]` |

A full APK census of `<workspace>` returns 28 APK files: 1 apktool framework cache,
1 rebuilt v19, 1 mother, 19 numbered versions, 3 non-version artifacts, 2 official
upstream (2.7.6 and launcher 1.0.1), 1 abandoned build. `[verified]`

Note the naming trap: the mother is called `app.apk`, which is also the value of
`apkFileName` in `archived/decoded/apktool.yml`. The apktool project was produced
from that file, so `app.apk` is the ancestor of everything in `archived/`.

### 3.3 What does not exist anywhere

| Item | Status |
|---|---|
| official 4.x APK (any 4.x version) | absent from `<repo>`, `<workspace>` and `<local>` `[verified]` — 28-APK census above is exhaustive |
| the 4.x analysis sample `<uploads>/4.4.0maybe.apk` | gone `[verified]` (path does not resolve) |
| the official 2.7.6 sample `<uploads>/2.7.6.apk` named in the provenance report | gone `[verified]`; superseded by the byte-identical copy now in `<local>/upstream/` (same MD5) `[verified]` |
| `debug.keystore` (2,224 B) used to produce the archived cert | absent; excluded from `<repo>/<local>/dependencies/tools/` `[verified]` |
| the official signing private key | never present in any workspace `[reported]` |
| any v20/v21 APK | never created; out of scope by SPEC §10 |

## 4. Lineup-by-lineup evidence

### 4.1 L1 — official 2.7.6

- 2,423 zip entries, every entry timestamped `2020-08-04`, no later overwrite `[verified]`.
- `versionName` / `versionCode` / `platformBuildVersionCode` / `platformBuildVersionName`
  are mutually consistent (`2.7.6` / `8894` / `8894` / `2.7.6`); the decoded manifest
  root element of L3 still carries `platformBuildVersionCode="8894"
  platformBuildVersionName="2.7.6"`, i.e. the value baked in by the build tools `[verified]`.
- 36 `uses-permission` entries, including `android.permission.INTERNET`,
  `android.permission.REQUEST_INSTALL_PACKAGES` and
  `com.mimikko.common.permissions.ACTION_VIEW` `[verified]` by parsing the binary
  `AndroidManifest.xml` string pool.
- `sharedUserId="cn.mimikko.uid.shared"` present `[verified]`.
- Signed with the company certificate, serial `0x4ab8f03a`, validity
  2016-11-29 → 2041-11-23, 2048-bit RSA, `SHA256withRSA` `[verified]`.
- Application label is `兽耳桌面` (`Mimikko Desktop`) with no version suffix `[reported]`.

### 4.2 L2 — the mother build

The mother is L1 plus exactly one packaging edit. Verified entry-level diff of
`app.apk` against L1:

```
entries               2423 vs 2423
byte-identical        2413
only in mother        META-INF/CERT.RSA, META-INF/CERT.SF
only in official      META-INF/MIMIKKOU.RSA, META-INF/MIMIKKOU.SF
content differs        8
   AndroidManifest.xml        68080 -> 68632
   META-INF/MANIFEST.MF      159039 -> 205019
   r/n/a.png (mdpi icon)      43527 ->  2908
   r/v/a.png (hdpi icon)      43527 ->  1812
   r/q/a.png (xhdpi icon)     43527 ->  4082
   r/ab/a.png (xxhdpi icon)   43527 ->  6533
   r/k/a.png (xxxhdpi icon)   43527 ->  9059
   resources.arsc            592940 -> 592936
timestamps             mother 2413 x 2020-08-04 + 10 x 2023-05-01
                       official 2423 x 2020-08-04
```

`[verified]` — reproduced this pass against both files. The 10 entries carrying the
2023-05-01 timestamp are the 8 differing entries plus the two replacement signature
files, i.e. exactly the set the edit rewrote.

The edit did six things in one pass:

1. application label `兽耳桌面` → `兽耳桌面2.7.6` (the `resources.arsc` size delta of
   −4 bytes is the string-constant-pool shrink described in the provenance report `[reported]`);
2. `versionName` `2.7.6` → `4.0.1`;
3. `versionCode` `8894` → `114514`;
4. five density launcher icons replaced by one 43,527-byte JPEG copied into all five slots;
5. three `uses-permission` lines deleted — `INTERNET`,
   `REQUEST_INSTALL_PACKAGES`, `com.mimikko.common.permissions.ACTION_VIEW` — plus the
   matching `<permission>` declaration;
6. re-signed with the MT Manager bundled test certificate
   (`CN=np, … , L=南京, ST=江苏, C=中国`).

Item 5 is `[verified]` by string-pool delta: L1's pool contains `INTERNET`,
`REQUEST_INSTALL_PACKAGES` and `ACTION_VIEW`; L2's pool contains none of the three,
and its permission-like string set is exactly 3 entries smaller.

Item 6 is `[verified]` by `keytool -printcert` on the extracted `META-INF/CERT.RSA`.

Items 1–4 are `[verified]` at the entry level (size deltas and the identical
43,527-byte icon payload across all five slots), and `[reported]` for the exact
character-level string values.

The mother is **not** in `<repo>`. Any decision to preserve it must copy it out of
`<workspace>` before that workspace is retired.

### 4.3 L3 — the frozen v19 baseline

- Identity as tabulated in §2.1 `[verified]`.
- `archived/decoded` is an apktool 2.9.3 project whose `apktool.yml` still declares
  `versionCode: 114514`, `versionName: 4.0.1`, `minSdkVersion: 19`,
  `targetSdkVersion: 28` `[verified]`.
- Manifest carries 36 `uses-permission` entries with `INTERNET` at line 22 of the
  decoded XML — the permission was restored in the v19 build `[verified]`.
- 2,393 zip entries; resources are stored under `res/…` in the rebuilt package
  whereas L1/L2 store them under short obfuscated paths (`r/a/…`, `r/n/…`). This is
  an apktool packaging artefact, not a content change; it also explains why
  `resources.arsc` grows from 592,936 to 623,476 bytes (longer resource path strings) `[inferred]`.

### 4.4 L3b — the rebuild

`archived-rebuilt.apk` and `archived.apk` are entry-for-entry identical except
`META-INF/ANDROIDD.RSA` `[verified]`. Both `ANDROIDD.SF` files hash identically, so
the whole-file digest manifest is unchanged and only the signer differs. That is the
strongest available proof that the archived apktool project still reproduces the
v19 payload.

The two packages were signed by **two different debug keys**: cert SHA-256
`37:71:3B…` for `archived.apk`, `7D:07:CB…` for `archived-rebuilt.apk` `[verified]`.
Consequently the rebuild cannot overwrite v19 in place, and the keystore that
produced `archived.apk` is not in any workspace.

Prior documents quote the two certificate *blocks* as `88DD135E21B162A6…` and
`A8671E61E4344272…`. Those values are the SHA-256 of the `META-INF/ANDROIDD.RSA`
zip-entry bytes, not of the X.509 certificate; both figures reproduce exactly `[verified]`.

## 5. CRITICAL re-verification — was the DEX ever modified?

The claim under test, as recorded in prior material:

> "the 4 `classes*.dex` are byte-identical between the official build and the patched
> lineups, and no historical version ever modified the DEX."

### 5.1 Method

Two independent measurements were run this pass.

**M1 — per-version DEX digest sweep.** For every APK in `<workspace>` plus the
upstream and baseline APKs in `<repo>` (28 files), read the `classes*.dex` entries out
of the zip and hash them with MD5. Result set is 27 rows (one file is the apktool
framework cache).

**M2 — smali-level diff.** Disassemble L1 with apktool 2.9.3
(`apktool d -r -f`, resource decoding disabled) into a scratch tree, then compare
each of the 16,160 resulting `.smali` files against the corresponding file in
`archived/decoded/smali*` by SHA-256, and emit unified diffs for every file that
differs. The archived tree's own `apktool.yml` declares the same apktool version
(2.9.3), so formatting differences attributable to the tool are largely eliminated.

### 5.2 Result of M1 — DEX digests across the lineage

First 12 hex characters of the MD5 of each dex entry:

| Build | `classes.dex` | `classes2.dex` | `classes3.dex` | `classes4.dex` | `AndroidManifest.xml` |
|---|---|---|---|---|---|
| L1 official 2.7.6 | `c3a9342b3417` | `115f0ced1d21` | `a3301640e507` | `d6510867018e` | `18b17b8d9644` |
| **L2 mother `app.apk`** | `c3a9342b3417` | `115f0ced1d21` | `a3301640e507` | `d6510867018e` | `44caa8ce2e4e` |
| v01 | `bdd57f397f67` | `4749b0da49a5` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v02 | `248aed0280c0` | `b2c1238aa831` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v03 | `070834342e10` | `7210fcc2e563` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v04 | `2725bf407cea` | `3b5dde71df24` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v05 | `510467204704` | `e51194ee8bae` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v06 | `371b571a1ff2` | `e51194ee8bae` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v07 | `b3813db7cd60` | `e51194ee8bae` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v08 | `390a56165b7b` | `e51194ee8bae` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v09 | `9d87f5c1ae3c` | `e51194ee8bae` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v10 | `5b470897d254` | `e51194ee8bae` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v11 | `5b470897d254` | `e53fe7c0e92e` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v12 | `b92cf55d7ff7` | `e53fe7c0e92e` | `2172934e11d4` | `85948c56454d` | `bf8ec60060e0` |
| v13 | `50443a26e770` | `152b037ce8dc` | `5d1a391267cc` | `85948c56454d` | `bf8ec60060e0` |
| v14 | `bde75626139f` | `152b037ce8dc` | `5d1a391267cc` | `85948c56454d` | `bf8ec60060e0` |
| v15 | `5b470897d254` | `152b037ce8dc` | `5d1a391267cc` | `85948c56454d` | `bf8ec60060e0` |
| v16 | `5b470897d254` | `152b037ce8dc` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v17 | `5b470897d254` | `226062549f33` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v18 | `40dcbc0fb30d` | `226062549f33` | `43a82496e80a` | `85948c56454d` | `bf8ec60060e0` |
| v19 ( = `archived.apk`) | `40dcbc0fb30d` | `226062549f33` | `43a82496e80a` | `85948c56454d` | `709c72d29c32` |
| `archived-rebuilt.apk` | `40dcbc0fb30d` | `226062549f33` | `43a82496e80a` | `85948c56454d` | `709c72d29c32` |

All values `[verified]`.

What this table settles:

1. **The mother's four DEX files are byte-identical to the official build's.** The
   "code untouched" claim is true for L1 → L2, and it is now proven directly rather
   than inferred. `[verified]`
2. **Every one of v01 … v19 changed at least one DEX file.** `classes.dex` takes 14
   distinct values across the lineage; `classes2.dex` takes 8; `classes3.dex` is
   rewritten from v01 onward (it changes again in v12–v15 and is restored in v16).
3. **v19 changed no DEX at all relative to v18** — `classes*.dex` digests are
   identical between v18 and v19 and only `AndroidManifest.xml` moved
   (`bf8ec60060e0` → `709c72d29c32`). `[verified]`

### 5.3 Result of M2 — smali-level diff of L1 against L3

```
official smali files : 16160
v19 smali files      : 16160
present in only one : 0
byte-identical       : 16147
content differs      : 13
```

`[verified]`. The 13 differing files, with the class each belongs to:

| File (`archived/decoded/…`) | Nature of the difference |
|---|---|
| `smali/com/mimikko/common/b.smali` | two methods rewritten to constants |
| `smali/com/mimikko/servant/function/myservant/b.smali` | the assistant-page presenter; 5 hunks, incl. one new method |
| `smali/com/mimikko/user/function/main/a.smali` | 3 hunks, name/ID handling |
| `smali/def/bma.smali` | 6 hunks, session/user store |
| `smali_classes2/com/mimikko/servant/beans/ServantAppearanceData.smali` | one method reduced to a constant |
| `smali_classes2/com/mimikko/servant/function/appearance/b.smali` | 4 hunks, incl. one new method |
| `smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali` | one method, level label |
| `smali_classes2/com/mimikko/servant/utils/f.smali` | one method reduced to a constant |
| `smali_classes2/com/mimikko/user/beans/models/UserEntity.smali` | one method reduced to a constant |
| `smali_classes2/com/mimikko/user/function/main/UserCenterActivity.smali` | one method replaced |
| `smali_classes2/com/mimikko/user/function/main/a$4.smali` | one callback method extended |
| `smali_classes2/com/mimikko/user/function/main/c.smali` | one method reduced to a constant |
| `smali/com/dd/processbutton/iml/ActionProcessButton$a.smali` | **comment-only**: the instruction `const/high16 p1, 0x4d000000` is identical on both sides; only the decompiler's trailing float comment differs (`1.3421773E8f` vs `1.34217728E8f`) |

The last row is a tool artefact, not a code change; the archived tree appears to have
been produced by an older baksmali build than the one used for this comparison, and
this is the only file in 16,160 where that shows up. Twelve files therefore carry
intentional edits `[verified]` for the diff, `[inferred]` for the artefact attribution.

Per-file detail is in `docs/research/patch-history-and-defects.md`.

### 5.4 Verdict on the disputed claim

| Sub-claim | Verdict |
|---|---|
| "The 4 DEX files are byte-identical between official 2.7.6 and the patched lineups" | **False as stated.** They are byte-identical between L1 and L2 only. From v01 onward the archives are reassembled by apktool and, more importantly, patched. `[verified]` |
| "No historical version ever modified the DEX" | **False.** 12 smali files carry intentional edits, and `classes.dex` changes digest at 14 distinct versions. `[verified]` |
| "The mother build's DEX equals the official build's DEX" | **True.** `[verified]` |
| "The patch work stayed in the resource and manifest layers" | **False.** Resource and manifest changes exist (icons, app label, `resources.arsc`, 3 permissions) but the majority of the project's modifications are code-level edits in 12 files. `[verified]` |

### 5.5 What is still missing

- No measurement can be made against L4: there is no 4.x APK, so nothing about its
  DEX is claimable beyond what its own research notes recorded `[verified]` absence.
- Whether L3's reassembled DEX is *semantically* identical to the smali that
  produced it is not proven; the entry-level equality of `archived.apk` and
  `archived-rebuilt.apk` shows the project reproduces its own output, not that
  apktool's assembler is lossless `[unverified]`.
- No on-device execution of any rebuilt package was performed this pass; the device
  was not attached.

## 6. Timeline

```
2016-11-29  company signing certificate issued (valid to 2041-11-23)
2020-08-04  L1 built: com.mimikko.mimikkoui 2.7.6 / 8894, 2423 entries, 36 permissions
2020-11-12  L5 built: com.mimikko.launcher 1.0.1 / 962, 1645 entries
2021-04-25  MT Manager bundled test certificate validity start (tool property)
2023-05-01  L2 produced from L1 in one edit (6 changes, re-signed with the MT cert)
2026-09-08  the debug key that signs L3 was created
2026-09-16  L2 enters the historical workspace as 兽耳桌面2.7.6.apk
2026-09-17  v01 .. v05 built (unlock patches, VIP spoofing, local avatar/name)
2026-09-25  v05 reworked after a crash regression
2026-09-26  v06 .. v19 built; v19 restores the 3 deleted permissions
2026-12-12  this governance pass
```

Dates for 2020-08-04, 2020-11-12 and 2023-05-01 come from zip entry timestamps
`[verified]`; 2016-11-29 and 2021-04-25 from certificate validity fields
`[verified]`; 2026-09-08 from the debug certificate's `notBefore` `[verified]`; the
v01–v19 build timestamps are `[reported]` from `<local>/historical/research/upstream/APK更新日志.md`
(`APK changelog`) and were not re-derived.

## 7. Superseded conclusions recorded for the record

| Superseded statement | Why it is wrong | Where it came from |
|---|---|---|
| "`2.7.6` is a self-invented label; the real version is 4.0.1" | inverted — 2.7.6 is official, 4.0.1 was hand-written | earliest provenance note, corrected by its own v2 revision |
| "the mother deleted `INTERNET` and `CHANGE_NETWORK_STATE`" | the official build never declared `CHANGE_NETWORK_STATE`; three other permissions were deleted | same, corrected in v2 |
| "the re-signer was a private individual in Nanjing" | `L=南京, ST=江苏` is a fixed field of the MT Manager test certificate | same, corrected in v2 |
| "no historical version modified the DEX" | 12 smali files are patched; 14 distinct `classes.dex` digests | project planning documents |
| "`<local>/historical/reference/upstream` also holds a new-line (4.x) folder" | there is no 4.x directory and no 4.x APK anywhere | project inventory prose |
| "`<local>/historical/research/network/legacy/retrofit_endpoints.txt` contains the endpoint list" | the file is 0 bytes | project planning documents |

## Sources

- `<repo>/<local>/upstream/official-2.7.6/兽耳桌面_官方原版_2.7.6.apk` (`Mimikko Desktop, official original 2.7.6`)
- `<repo>/<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` (`MimikkoUI pure edition, official original 1.0.1-962`)
- `<repo>/<local>/baseline/archived.apk`, `archived-rebuilt.apk`, `build.log`, `sign.log`, `sign-embedded.log`
- `<repo>/archived/decoded/apktool.yml`, `archived/decoded/AndroidManifest.xml` (lines 1–45)
- `<repo>/<local>/decompiled/`, `<repo>/<local>/deobfuscated/` (7,639 `.java` each)
- `<workspace>/旧版线_4.0.1/00_APK更新记录/01_母本/app.apk` (`old-line 4.0.1 / APK build record / 01_mother`)
- `<workspace>/旧版线_4.0.1/00_APK更新记录/02_版本/mimikkoui_v01.apk … v19.apk` (`02_versions`)
- `<workspace>/verify-v19/v19-rebuilt.apk`
- `<repo>/<local>/historical/research/upstream/母本来源取证_官方原版对质与联网权限丢失.md` (`mother-build provenance`, v2)
- `<repo>/<local>/historical/research/upstream/APK更新日志.md` (`APK changelog`, lines 32–57)
- `<repo>/<local>/historical/research/upstream/notes/01_母本_说明.txt`, `02_版本_说明.txt`, `03_非版本产物_说明.txt`
- `<repo>/<local>/historical/research/launcher/官方纯净版_MimikkoUI1.0.1_取证与评估.md` (`pure-launcher 1.0.1 forensics`, lines 20–56)
- `<repo>/<local>/historical/docs-planning/工程现状报告_给高级模型.md` (`engineering status report`, §1.3, §6)
- `<repo>/<local>/historical/docs-planning/README_v19_改造可行性.md` (`v19 modification feasibility`, §1.1, §1.5)
- `<repo>/<local>/historical/research/compatibility/新版本分析.txt` (`new-version analysis`, 4.x metadata)
- `_inventory/report-mimikko.txt`, `_inventory/mimikko-files.tsv` (snapshot inventories)
- Scratch scripts and outputs: `<local>/_scratch/B2/apkcmp.py`, `dex_history.py`, `smalidiff.py`, `smalidiffs.py`, `axml_pool.py`, `hardening.py`, and their JSON/txt outputs
