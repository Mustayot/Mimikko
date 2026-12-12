# Upstream new-line study: the 4.x assistant and the pure-launcher build

What is known about the newer official product line and about the standalone
pure-launcher release, what artefacts survive, what those artefacts establish, and what
they imply for this project.

Pass date: 2026-12-12. Evidence tags per SPEC §5.

## 1. The headline fact

**No official 4.x APK was located in this study.** This historical inventory predates [ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md); use [version lineage](version-lineage.md) §2 for identity, not the patched version string. The study counted five APK files
(one apktool framework cache, `archived.apk`, `archived-rebuilt.apk`, official 2.7.6,
official launcher 1.0.1) and a full census of `<workspace>` returns 28, none of which is
a 4.x build `[verified]`.

The analysis sample the 4.x research was written against, `<uploads>/4.4.0maybe.apk`
(377.1 MB, really the 4.4.2 build), is also gone `[verified]`. So the 4.x line survives
only as (a) prose conclusions, (b) text dumps of extracted strings and proto
definitions, (c) extracted and decrypted asset bundles, and (d) one native library
sample. Nothing in that set can be re-derived from scratch; the conclusions cannot be
re-measured against the original APK. `[verified]`

## 2. What artefacts survive

### 2.1 In `<repo>`

| Path | Content | Size |
|---|---|---|
| `<local>/historical/research/upstream/新版调研总览.md` | overview of the 4.x line | 6.8 KB |
| `<local>/historical/research/upstream/新版深挖报告.md` | server/protocol/unlock feasibility | 6.4 KB |
| `<local>/historical/research/upstream/新版兽耳助手调研结论.md` | consolidated conclusions | 4.4 KB |
| `<local>/historical/research/upstream/新版_关键字符串.txt` | smali string hits for Live2D/Cubism and encryption | 4.1 KB |
| `<local>/historical/research/compatibility/新版本分析.txt` | structural census of the 4.4.2 APK (dex, libs, assets) | 7.6 KB |
| `<local>/historical/research/network/modern/` | 13 dumps: `新版_proto.txt` (41 KB), `新版_urls.txt` (49 KB), `新版_grpc端点.txt`, `新版_grpc细节.txt`, `新版_AI类.txt`, download mechanism notes | ~150 KB |
| `<local>/historical/research/security/asset-encryption-modern/` | 25 text dumps plus `native-samples/libEncryptorP-arm64.so` (75,744 B) | ~180 KB |
| `<local>/historical/research/rendering/modern-builtin-extracted/` | the decrypted built-in bundles: 393 files, 31.5 MB — 2 `.moc3`, 110 `.png`, 103 `.json`, 11 `.mkai`, 162 `.ogg` | 31.5 MB |

`[verified]` for all sizes and counts above.

The presence of `libEncryptorP-arm64.so` in that folder is worth noting: it is a real
`arm64-v8a` native library taken from the 4.x APK, and it is the only 64-bit native
artefact anywhere in the workspaces. It is not usable by the desktop app (which has no
`arm64-v8a` at all). `[verified]`

### 2.2 In `<workspace>` only

`新版线_4.4.2/` holds the original research tree in eight subdirectories
(`00_索引与总览` … `07_导出物`, i.e. `index`, `server API`, `asset encryption`,
`built-in bundles and models`, `characters and web API`, `AI`, `download chain`,
`exports`). It contains **no APK** either `[verified]`. Its `07_导出物` subdirectories
are what were copied into `<local>/historical/research/rendering/` and `<local>/historical/research/security/`.

## 3. Identity of the 4.x line

| Property | Value | Grade |
|---|---|---|
| package | `com.mimikko.mimikkoui` — same package name as the desktop line | `[reported]` |
| `versionName` / `versionCode` | `4.4.2` / `40243` | `[reported]` |
| `minSdk` / `targetSdk` | 24 / 34 | `[reported]` |
| main activity | `com.mimikko.mimikkoui.AppIcon_Default` | `[reported]` |
| zip entries | 5,941 | `[reported]` |
| total size | 406.78 MB in the structural census, 377.1 MB in the provenance note | `[unverified]` — the two figures are irreconcilable and the APK is gone |
| dex count | 5 (`classes` 10.42 MB, `2` 0.27 MB, `3` 8.91 MB, `4` 12.33 MB, `5` 5.11 MB) | `[reported]` |
| native libraries | 85 `.so` across `arm64-v8a`, `armeabi-v7a`, `armeabi`, `x86`, `x86_64` | `[reported]` |
| `category.HOME` declarations | 0 | `[reported]` |

The `category.HOME` figure is the one that decides the project's strategic question, and
it is the 4.x line's most consequential property: **the official product stopped being a
launcher.** Prior material states this was verified by grep against the decompiled
manifest `[reported]`; it cannot be re-verified without the APK.

## 4. Architecture differences that matter

### 4.1 Form factor

The desktop line registers `launcher3.MimikkoStartActivity` as a home activity and can
be set as the system default launcher `[verified]` for the desktop line (the activity is
in the manifest's activity list). The 4.x line's main activity is
`AppIcon_Default` and there is no home category. Residual words such as
`desktop-assistant`, `WallpaperSetterExcessActivity` and `character/appwidget` refer to
floating windows and widgets, not to a launcher `[reported]`. Restoring launcher
behaviour on 4.x would be equivalent to writing a launcher. `[inferred]`

### 4.2 Transport and protocol

- Desktop line: Retrofit 2 over OkHttp 3, REST/JSON, plaintext on the wire (the network
  security config permits cleartext) `[verified]`.
- 4.x line: Square **Wire** gRPC over OkHttp with coroutines, protobuf binary;
  `GrpcSignInClient`, `GrpcCharacterClient`, `GrpcDefaultCharacterClient` `[reported]`.
- The `.proto` files ship **plaintext** inside `assets/`: `bundles.proto`,
  `stage_configs.proto`, `stage_entities.proto`, `user_info.proto`, `package_media.proto`,
  `widget_{character,weather,note,clock,notice,sign,duty,settings}.proto`,
  `graph_event.proto`, `graph_data.proto`, `daylife_weather.proto`,
  `dialog_record.proto`, `theme_profile.proto`, `upgrade_info.proto` `[reported]`, with
  text dumps preserved under `<local>/historical/research/network/modern/`.

Implication: any future interception or substitution on 4.x requires rebuilding proto
stubs and a Wire client, an order of magnitude more work than editing a Retrofit base
URL `[inferred]`.

### 4.3 Asset encryption

- Desktop line: AES-128-CBC, zero IV, PKCS#7 over the entries inside a plain ZIP
  container. The payloads in the in-box servant package are encrypted while the ZIP
  directory is not `[verified]` for the container/payload split; the cipher parameters
  are `[reported]` and owned by `docs/research/asset-format-and-encryption.md`.
- 4.x line: **AES-CTR, zero IV**, key literal carried in the dex `[reported]`. Four
  built-in bundles were decrypted and exported (393 files / 31.5 MB `[verified]` count
  and size).
- Consequence: the key is *not* hidden in native code on 4.x. That claim was made and
  then refuted — see §5. `[reported]`

### 4.4 Live2D generation

| | Desktop line | 4.x line |
|---|---|---|
| Engine | pure-Java Cubism 2.x (`jp.live2d.*`, `.source` names `Live2D`, `ALive2DModel`, `EyeBlinkMotion`, `PhysicsHair`) | `com.live2d.sdk.cubism.core` with `libCubism.so` + `libLive2DCubismCoreJNI.so` |
| Model format | `.moc` + `.model.json` | `.moc3` + `.model3.json` |
| Motion format | `.mtn` | `.motion3.json` |
| Native Live2D library in APK | **none** — confirmed by reading `decoded/lib/` | yes, per ABI |
| Cross-compatibility | none. No official converter; converting requires the original `.cmox` project files | none |

`[verified]` for the desktop line (engine classes present, no Live2D `.so` in `lib/`);
`[reported]` for the 4.x line.

The `cubism.core` classes and the JNI entry points are visible in
`<local>/historical/research/upstream/新版_关键字符串.txt` (`Live2DCubismCoreJNI.getMocVersion([B)I`,
`getLatestMocVersion()I`, `CubismCoreVersion`), which corroborates the engine identity
even without the APK `[verified]` for the dump's contents.

### 4.5 Bundle delivery

4.x unifies characters, outfits, AI modules, "show" content, environments and emoji
into a `Bundle` concept delivered by gRPC, with a per-file `encrypt` flag:

```proto
enum BundleType { MODEL=0; AI=1; SHOW=2; STYLE=3; EXP=4; ENV=5; EMOJI=6; }
message FileEntity { string path=1; bool encrypt=2; }
```

`[reported]` from `<local>/historical/research/network/modern/新版_proto.txt`. The four in-box bundles are
`accompany-miruku2_builtin.zip` (11.94 MB), `clothes_miruku2_default-builtin.zip`
(3.35 MB), `exp_miruku2-builtin.zip` (0.16 MB) and
`voice_miruku2_chinese_lv1-builtin.zip` (16.04 MB) `[reported]`. The `encrypt` flag
implies downloaded content is re-encrypted on top of the transport, and that second
layer was never cracked `[reported]`.

### 4.6 AI surface

4.x adds `LlmVlm`, `Tts`, `Utg`/`GuiTask`, `WatchAlong` and `GameCompanion` classes with
no counterpart in the desktop line `[reported]`. No server address for those services was
established `[reported]`.

## 5. Conclusions in the prior 4.x material that this pass marks as overturned or open

| Statement | Status now |
|---|---|
| "`libEncryptorP.so` is Mimikko's asset-encryption library; the key has been moved into native code" | **Overturned.** Subsequent work established the library is loaded by `com.bytedance.applog.encryptor.EncryptorUtil`, i.e. it belongs to ByteDance's app-log SDK, and that `com.mimikko` contains no decryption class and the dex contains no `loadLibrary` string. `[reported]` — and corroborated by the empty "encryption key strings" section in `<local>/historical/research/upstream/新版_关键字符串.txt` `[verified]`. |
| "the 4.x backend is offline" | **Contradicted by measurement then, unverifiable now.** A TCP probe on 2026-09-17 recorded `43.231.145.10:5224` (gRPC) accepting connections and port 80 open, with three other candidate IPs closed. `[reported]`, not re-probed this pass, and not re-probeable against the client. |
| 4.4.2 APK size | **Open.** 406.78 MB and 377.1 MB both appear in the record. Neither is checkable now. `[unverified]` |
| "the 4.x roster has 43 characters" | `[reported]` from an official web API query; the JSON is not in `<repo>` (`<local>/historical/research/upstream/角色盘点.txt` only records asset filename keywords such as `*_ruri_*.png` and the four builtin bundle names). Not verifiable here. |
| "`libzxprotect.so` is a protection library" | `[unverified]` — the file is present in the 4.4.2 `lib/` census but its role was never established. Recorded so nobody assumes 4.x is unpacked-protection-free. |

## 6. The pure-launcher build (official MimikkoUI 1.0.1)

This is a separate, fully official artefact and it *is* on disk.

| Property | Value | Grade |
|---|---|---|
| file | `<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` | `[verified]` |
| package | `com.mimikko.launcher` | `[verified]` via manifest string pool |
| `versionName` / `versionCode` | `1.0.1` / `962` | `[verified]` via manifest string pool |
| zip entries | 1,645 | `[verified]` |
| size | 18,874,747 bytes | `[verified]` |
| MD5 | `f4ff4e714a842cb8f3956c540ab45ac9` | `[verified]` |
| signer | `CN=Mimikko Technology, OU=mimikko.cn, O=mimikko.cn, L=Pudong, ST=Shanghai, C=CN`, certificate SHA-256 `83:82:B5:A7:…:DE:B1:01` — **the same certificate as official 2.7.6** | `[verified]` |
| `sharedUserId` | `cn.mimikko.uid.shared` — same as the desktop app | `[verified]` |
| `INTERNET` | present | `[verified]` |
| timestamp spread | all 1,645 entries dated 2020-11-12 | `[reported]` |

The identical signing certificate is the decisive authenticity evidence: it is the same
2048-bit key valid to 2041-11-23, so nobody who lacked the company's private key could
have produced this package. The prior forensic note's conclusion — that this is an
official farewell build retaining only the desktop-shell half of the 2.x product — is
therefore supported, not merely asserted. `[verified]` for the certificate identity;
`[reported]` for the release-note quotation.

What it contains and lacks, per the prior forensics `[reported]`:

- Keeps the whole `launcher3` shell: start activity, launcher, app hiding with password,
  drag/add-item, drawer settings, desktop settings, backup/restore, default-launcher
  guides, plus notes, album/gallery/camera, filters, wallpaper setting, custom skin,
  eye-shield, and the bangumi/service-card surfaces.
- Lacks the Live2D assistant entirely: the strings `live2d`, `Live2D` and `cubism`
  appear zero times in its dex; `assets/` holds only the note editor, agreement page,
  city and pinyin tables; the only native library is `lib/armeabi/libBugly.so`.
- Because it declares a different package name and the same `sharedUserId`, it can be
  installed side by side with the desktop app without either replacing the other.

Practical significance for this project: it is the only *fully official, unmodified,
installable* desktop available, and it needs no signature change, no rebuild and no
patching. It also cannot host the assistant. `[inferred]`

## 7. Implications

1. **The desktop-product line is terminal.** The official successor stopped being a
   launcher. Anything that wants the "pet lives on my home screen" form factor has to
   stay on the 2.7.6 code base or build something new. `[reported]` + `[inferred]`
2. **The 4.x line is not a migration target for this repository.** No APK, no
   reproducible measurement, a different transport, a different model generation and a
   different asset-encryption scheme. Everything that could be reused has already been
   extracted into `<local>/historical/research/` (decrypted bundles, models, proto definitions). `[verified]`
   for the absence of the APK; `[inferred]` for the conclusion.
3. **The durable value on both lines is the art and audio**, not the code: 9 cubism-2
   outfits with 290 voice clips and 404 scripted lines on the desktop line; 4 built-in
   bundles plus a 393-file extraction on the 4.x side. Any future application should
   start from those assets. `[verified]` for inventories; `[inferred]` for the strategy.
4. **The pure-launcher build is a free win for daily use** and a useful reference
   implementation of the launcher half, since its code is less obfuscated and its
   package is cleanly separable. `[inferred]`
5. **Do not invest further in 4.x reverse engineering** unless a fresh APK sample is
   obtained. Every conclusion in that branch is now unfalsifiable. `[inferred]`

## 8. What would change these conclusions

- A fresh 4.x APK sample would let the structural census, the `category.HOME` count, the
  encryption parameters and the server liveness all be re-measured. Until then, treat
  every 4.x number in this repository as a quotation from a document, not a measurement.
- Evidence that the desktop line's servers are alive would change the offline strategy
  far more than anything about 4.x.

## Sources

- `<repo>/<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk`
- `<repo>/<local>/upstream/official-2.7.6/兽耳桌面_官方原版_2.7.6.apk`
- `<repo>/<local>/historical/research/upstream/新版调研总览.md` (`4.x overview`)
- `<repo>/<local>/historical/research/upstream/新版深挖报告.md` (`4.x deep dive`)
- `<repo>/<local>/historical/research/upstream/新版兽耳助手调研结论.md` (`4.x consolidated conclusions`)
- `<repo>/<local>/historical/research/upstream/新版_关键字符串.txt` (`4.x key strings`)
- `<repo>/<local>/historical/research/compatibility/新版本分析.txt` (`4.x structural census`, lines 1–200)
- `<repo>/<local>/historical/research/network/modern/新版_proto.txt`, `新版_grpc端点.txt`, `新版_grpc细节.txt`, `新版_urls.txt`, `新版_AI类.txt`, `新版_AI服务.txt`, `下载机制.txt`
- `<repo>/<local>/historical/research/security/asset-encryption-modern/` (24 dumps + `native-samples/libEncryptorP-arm64.so`)
- `<repo>/<local>/historical/research/rendering/modern-builtin-extracted/` (393 files, 31.5 MB)
- `<repo>/<local>/historical/research/launcher/官方纯净版_MimikkoUI1.0.1_取证与评估.md` (`pure-launcher 1.0.1 forensics`, lines 20–121)
- `<repo>/<local>/historical/research/launcher/桌面能力对比.txt` (`desktop capability comparison`)
- `<workspace>/新版线_4.4.2/` (`new line 4.4.2` research tree, eight subdirectories)
- `<repo>/<local>/historical/docs-planning/new-line-manifest.md` (`new-line publication audit`, §3.1–§4.1)
- Scratch: `<local>/_scratch/B2/apkcmp.py`, `<local>/_scratch/B2/axml_pool.py`
