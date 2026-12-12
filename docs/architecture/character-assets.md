# Character / servant asset model

How the companion character is packaged, addressed, equipped, voiced and animated.

All counts were measured by **listing** the shipped archive and the `.smali` tree — no
asset was extracted into the repository. Where a JSON payload is quoted, it was decrypted
in memory for inspection only; the ciphertext remains the artefact on disk.

## 1. The single built-in character pack

The archived build ships exactly one character pack `[verified]`:

```
<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip
  49,705,224 bytes  (reported elsewhere as "47.4 MB"; that is the MiB reading)
  779 zip entries   (46 of them directory markers, so 733 real files)
```

Its path is **hard-coded twice** in `com.mimikko.servant.utils.ServantInitUtils`
(`smali_classes2/com/mimikko/servant/utils/ServantInitUtils.smali:53` and `:236`) as
`assets://servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` `[verified]`. A
second pack cannot be added without either patching those two literals or going through
the download path (§7).

The characters' identity is in `meta.json` inside the archive `[verified]`:

```json
{
  "id": "acfc5434-a131-4cb9-855f-88d6ac07fe3a",
  "dir": "",
  "name": "梦梦奈",
  "cover": "cover/85f90d8f-3458-4ed8-b817-b457973dc8ae.png",
  "level": 1,
  "language": "zh-CN",
  "viewMatrix": { "tr": [1.667, 0, 0, 0,  0, 1.667, 0, 0,  0, 0, 1.0, 0,  0, -0.667, 0, 1.0] }
}
```

`梦梦奈` (*Mengmengnai* — "Mengmengnai") is the character name; all Chinese strings inside these payloads are the vendor's own display strings and are quoted verbatim. `level: 1` means this is the tier-1
(level-1) content set; higher tiers lived only on the now-dead server `[inferred]` from
the `level` field and the `VerifyFileByLevel` endpoint (§6).

`viewMatrix.tr` is a 4×4 column-major transform (scale ≈ 1.667, vertical offset −0.667)
applied by the engine's `ViewMatrixConverter` /
`com.mimikko.servant.utils.ViewMatrixConverter` (`h.smali`, `.source "ViewMatrixConverter.java"`)
`[verified]` for the class, `[inferred]` for the exact use.

## 2. Internal structure

Entry counts by extension `[verified]`:

| Extension | Count |
|---|---|
| `.mtn` | 320 |
| `.ogg` | 290 |
| `.json` | 63 |
| `.png` | 51 |
| `.moc` | 9 |
| *(directory markers)* | 46 |
| **total** | **779** |

Entry counts by top-level path `[verified]`:

| Path | Entries | Content |
|---|---|---|
| `sounds/` | 291 | 290 × `<uuid>.mimikko.ogg` + directory marker |
| `lipsync/` | 231 | 230 × `<uuid>.mimikko.mtn` + marker |
| `skins/` | 160 | the model/costume tree (§3) |
| `motions/` | 91 | 90 × `<uuid>.mimikko.mtn` + marker |
| `cover/` | 2 | `85f90d8f-….png` (41,489 B) + marker |
| `meta.json` | 1 | character identity (§1) |
| `skin_default.json` | 1 | the default costume + colour list (§3.3) |
| `actions.json` | 1 | 404 voice/action records (§4) |
| `action_categories.json` | 1 | 94 action categories (§4.2) |

Three observations that make the format legible:

1. **Filenames are UUIDs, not semantic names.** `sounds/00372871-99aa-4607-b7c9-0aee568a1ad1.mimikko.ogg`
   and `lipsync/00372871-….mimikko.mtn` and `motions/00372871-….mimikko.mtn` share a UUID
   when they belong to the same utterance. The `.mimikko` infix before the real extension
   is deliberate: it makes the inner extension opaque to naive mime/extension dispatch
   `[inferred]`.
2. **Every file inside the zip is AES-encrypted at rest** — e.g. the `.moc` files begin
   with `a6 2e 13 63 …`, not the `moc` magic `[verified]`. Decryption is transparent,
   applied as a stream filter before the parser sees the bytes
   (`rendering-live2d.md` §6) `[verified]`.
3. **No asset in this tree is a "thumbnail".** The only preview images that exist for
   the costume list are `assets/previews/*.png`, which are **pipeline artefacts**, not
   original assets (§3.4) `[verified]` for the files, `[reported]` for their provenance.

## 3. Costume / skin model

### 3.1 Three-level tree

```
skins/
├── <skinId>/                                  9 of these
│   ├── <skinId>.moc                           Cubism 2 model    (780,976 – 968,720 B)
│   ├── <skinId>.physics.json                  physics rig       (2,944 B measured sample)
│   ├── <skinId>.hitarea.json                  hit areas         (816 B measured sample)
│   ├── index.json                             {"index": N}      (16 B ciphertext)
│   └── <colourId>/                            16 in total across all skins
│       ├── <colourId>.model.json              Live2D model setting (432 B)
│       ├── index.json                         {"index": N}      (16 B ciphertext)
│       └── textures/
│           ├── <uuid>.png                     ~188–222 KB
│           ├── <uuid>.png                     ~43–49 KB
│           └── <uuid>.png                     ~190–214 KB
```

Measured: **9 skin directories**, **16 colour directories**, **9** `.moc` + **9**
`.physics.json` + **9** `.hitarea.json`, **16** `.model.json`, **25** `index.json`
(9 skin-level + 16 colour-level), **50** `.png` (48 in `textures/` + 1 in `cover/` +
1 elsewhere) `[verified]`.

Note the split of responsibilities: the `.moc`, physics and hit-area live at the
**skin** level (one model shared by all its colours), while `.model.json` and the
textures live at the **colour** level. So a "colour" is not a tint: it is a distinct
texture atlas set bound to the same geometry `[verified]` from the layout, and confirmed
by the model settings all pointing at `"../<skinId>.moc"` `[verified]`.

### 3.2 Model setting (`<colourId>.model.json`)

Decrypted payload, verbatim `[verified]`:

```json
{"type":"Live2D Model Setting",
 "name":"梦梦奈-公式服-碧蓝",
 "model":"../806f15b8-3783-4093-9fa4-20854e507a2b.moc",
 "textures":["textures/c631d50d-9d4b-4030-8852-63313b84f3e3.png",
             "textures/864070b0-32ac-405d-af30-d0ceb4e65a7b.png",
             "textures/81011d76-94f3-48de-81d6-6556be854729.png"],
 "physics":"../806f15b8-3783-4093-9fa4-20854e507a2b.physics.json",
 "hit_areas":"../806f15b8-3783-4093-9fa4-20854e507a2b.hitarea.json"}
```

The `name` value reads "Mengmengnai — formula outfit — azure". This is the standard Cubism 2 model setting schema, unmodified. That matters: it means
the pack can be authored with period-correct Cubism 2.1 tooling and dropped in, and
that no proprietary wrapper format has to be reverse-engineered to add a costume
`[verified]` for the schema, `[inferred]` for the tooling claim.

### 3.3 The costume/colour abstraction

`skin_default.json` (1,952 B ciphertext) defines the default costume and its colours
`[verified]`:

```json
{
  "ServantAppearanceId": "806f15b8-3783-4093-9fa4-20854e507a2b",
  "AppearanceName": "梦梦奈-公式服",
  "AppearanceDisplayName": "公式服",
  "CommodityImageUrl": "http://static.mimikko.cn/commodityResource/96ef10ef-….png",
  "ColourList": [
    { "ServantAppearanceColourId": "0d941b2d-848e-4459-b572-e4a040768d2b",
      "ColourName": "梦梦奈-公式服-默认", "DisplayName": "默认", "ColourValue": "#ff80aa" },
    { "ServantAppearanceColourId": "05f77fcd-e5f9-404d-a344-27a17fab18f4",
      "ColourName": "梦梦奈-公式服-宝蓝", "DisplayName": "宝蓝", "ColourValue": "#45b0e5" },
    { "ServantAppearanceColourId": "09a8c51f-b120-4b42-9c9f-16173442a66f",
      "ColourName": "梦梦奈-公式服-晴空", "DisplayName": "晴空", "ColourValue": "#3dcccc" },
    { "ServantAppearanceColourId": "117a4fbe-a058-46bf-9df0-c14c33f0e205",
      "ColourName": "梦梦奈-公式服-樱桃", "DisplayName": "樱桃", "ColourValue": "#e54545" },
    { "ServantAppearanceColourId": "4f4f62bc-008e-4f35-b516-303fc12a70d1",
      "ColourName": "梦梦奈-公式服-乌黑", "DisplayName": "乌黑", "ColourValue": "#4d4d4d" },
    …
  ]
}
```

Chinese `DisplayName` values in the sample above gloss as: `默认` "default", `宝蓝`
"royal blue", `晴空` "clear sky", `樱桃` "cherry", `乌黑` "jet black", and the costume
name `公式服` "formula outfit". They are the strings the vendor's UI renders and must be
preserved verbatim if the pack is rebuilt.

The abstraction is therefore three nested identities:

| Level | Identity field | Meaning |
|---|---|---|
| Character | `servantId` / pack `id` | the character (one, `acfc5434…`) |
| Costume | `ServantAppearanceId` (`skinId`) | an outfit + its own `.moc` |
| Colour | `ServantAppearanceColourId` (`colourId`) | a texture set for that outfit's geometry, plus a **`ColourValue` hex** used as the UI accent colour |

`ColourValue` is the piece that makes this more than a texture switch: the same hex
drives the accent tint of the costume's UI chrome `[verified]` for the field,
`[inferred]` for where it is consumed (the `ServantColor` bean).

The corresponding beans are all present and readable `[verified]`:

- `com.mimikko.servant.beans.ServantAppearance` (+ `$1`)
- `com.mimikko.servant.beans.ServantAppearanceData` (+ `$1`) — the resolved, on-disk
  form; `needDownload()` was patched to `false` by the modification pipeline `[reported]`
  (`<local>/historical/research/architecture/00_总纲与阅读指南.md` §5)
- `com.mimikko.servant.beans.ServantColor` (+ `$1`)
- `com.mimikko.servant.beans.ServantProduct`, `ServantProductData`,
  `ServantVoicePackage`, `ServantMotionPackage`, `ServantItemModel`,
  `VerifyAppearanceResponse`

### 3.4 The nine costumes

The nine `skinId`s in the pack, with the preview image each is bound to `[verified]`:

| `skinId` | Costume (from preview filename) | Colours |
|---|---|---|
| `806f15b8-3783-4093-9fa4-20854e507a2b` | formula (default) | **8** |
| `11e7a54f-a7bd-456c-b836-830214fe6284` | sleep | 1 |
| `194006cf-eb2c-47a7-9d62-6510720a7032` | autumn | 1 |
| `54f5b9c1-f647-455a-b5ec-0d0244e026b5` | spring | 1 |
| `62c85328-5a21-4c7c-b1cb-197c05c356bd` | maid | 1 |
| `6314e5a9-acec-4ccd-bf01-18e65bd15047` | bride | 1 |
| `6396a7ca-6d5c-4c33-b2b9-5dba2e53a60b` | summer | 1 |
| `a2568a46-d082-45cc-8d5a-d885e0fb44e4` | idol | 1 |
| `e8f7fa69-10c3-4414-9222-efa1aebb96c4` | winter | 1 |

The eight non-default costumes are **hard-coded as one `const-string` JSON literal** in
the "my servant" presenter:

```
smali/com/mimikko/servant/function/myservant/b.smali:1267
  const-string v0, "[{\"ServantAppearanceId\":\"11e7a54f-…\",\"AppearanceName\":\"梦梦奈-睡衣-默认\",
                    \"AppearanceDisplayName\":\"睡衣\",\"CommodityImageUrl\":
                    \"file:///android_asset/previews/sleep.png\",\"ColourList\":[…]} , …]"
```

`[verified]`. The ninth (formula) is injected separately at `b.smali:1254`
(`const-string v1, "file:///android_asset/previews/formula.png"`) `[verified]`.

What this means, and it is the single most consequential fact in this document for
anyone re-packaging the app: **the costume list the user sees is not derived from the
archive at all.** It is a compiled-in JSON string. The archive contains the model data;
the presenter contains the catalogue. Adding a tenth costume requires editing both, and
the catalogue entry must carry a `CommodityImageUrl` that resolves to a real image
because the UI loads it as a URL.

`assets/previews/*.png` (9 files, 24,497–30,602 B, names `autumn bride formula idol maid
sleep spring summer winter`) exist **because** of that `file:///android_asset/previews/`
convention. They were produced by the modification pipeline by offline-rendering each
`.moc` with `pixi-live2d-display`, not shipped by the vendor `[reported]`
(`<local>/historical/docs-development/工作区导航.md` §6 pitfall 5), `[verified]` for the files and their
names. The original `CommodityImageUrl` values point at
`http://static.mimikko.cn/commodityResource/<uuid>.png` — dead `[verified]` in
`skin_default.json`, `[reported]` for availability.

## 4. Voice / audio model

### 4.1 `actions.json` — the utterance catalogue

404 records, 143,553 B of plaintext `[verified]`. Schema, verbatim from record 0:

```json
{"level":1, "language":"zh-CN",
 "doc":"梦梦奈现在精神满满！",
 "salutation":"",
 "categoryId":"62c77469-a460-11e7-9395-00163e005af0",
 "servantId":"acfc5434-a131-4cb9-855f-88d6ac07fe3a",
 "fadeInMsec":1000, "fadeOutMsec":0, "durMsec":2530,
 "motionPath":"motions/7f7b314e-ef92-46a3-8b07-fdcd8c440e08.mimikko.mtn",
 "soundPath":"sounds/7f7b314e-ef92-46a3-8b07-fdcd8c440e08.mimikko.ogg"}
```

The `doc` value reads "Mengmengnai is full of energy right now!" — a voice line, quoted
verbatim because it is the artefact.

| Field | Role |
|---|---|
| `doc` | the spoken line, in Chinese, as text (used for subtitles/lists) |
| `level` | all 404 records are `1` `[verified]` — the shipped tier |
| `language` | all 404 are `zh-CN` `[verified]` |
| `salutation` | nickname-slot marker (empty in record 0) |
| `categoryId` | foreign key into `action_categories.json` |
| `duration`/`fadeIn`/`fadeOut` | audio envelope and lip-sync window |
| `soundPath` | the `.ogg` |
| `motionPath` | the body motion played with the line |

Cross-checks against the actual file sets `[verified]`:

| Measure | Value |
|---|---|
| records | 404 |
| distinct `soundPath` | 273 |
| distinct `motionPath` | 84 |
| distinct `categoryId` used | 89 (of 94 defined) |
| `.ogg` files present | 290 |
| `.mtn` under `motions/` | 90 |
| `.mtn` under `lipsync/` | 230 |

Consequences, all measured:

- **273 referenced sounds vs 290 present** → 17 `.ogg` files are shipped but unreferenced
  by `actions.json`. They are not orphans in the engine's eyes: the lip-sync set is keyed
  separately (§4.3).
- **404 records → 273 distinct sounds** → several lines deliberately reuse one recording
  (greetings, confirmations).
- **Only 57 of the 90 motion filenames coincide with a sound filename** `[verified]`, so
  `motions/` is a *motion library* some of whose members are also used as utterance
  motions; it is not a per-utterance mirror of `sounds/`.

### 4.2 `action_categories.json` — when a line may fire

94 records, 11,598 B `[verified]`. Schema:

```json
{"id":"62c758c0-a460-11e7-9395-00163e005af0", "type_id":"55", "name":"待机",
 "priority":"1", "machineName":"idle"}
{"id":"62c75d4e-a460-11e7-9395-00163e005af0", "type_id":"bilibili", "name":"Bilibili",
 "priority":"2", "machineName":"tv.danmaku.bili"}
```

The two `name` values gloss as `待机` "idle/standby" and `Bilibili`.

`[verified]`. `machineName` is the trigger key. Note two distinct kinds:

- **behaviour states** — `idle`, `sleeping`, … (matching the motion-name constants
  `"idle"`, `"idle_prepare_sleep"`, `"idle_sleep"`, `"in_sleep"` in
  `def/aub` `[verified]`)
- **foreign app package names** — `tv.danmaku.bili` (Bilibili). This is the "the
  character comments on what you open" feature: the category is an Android package id,
  so the launcher's app-resume signal is matched against this table
  `[verified]` for the data, `[inferred]` for the matching path (the hook is
  `IServantBindViewService.IAppResumeService`, registered twice — see `launcher.md` §3.1).

`priority` orders competing lines; `type_id` is a free-form discriminator (numeric for
states, a package id for apps) `[verified]` for the values, `[inferred]` for the
semantics.

### 4.3 Lip-sync

`lipsync/` holds 230 `.mtn` files whose UUID set is a **100 % subset of the `sounds/`
UUID set** (230/230) `[verified]`. So lip-sync is a mouth-parameter Cubism motion
authored per recorded line and played in parallel with the `.ogg`, driven by
`fadeInMsec`/`fadeOutMsec`/`durMsec` from `actions.json` `[verified]` for the pairing,
`[inferred]` for the drive mechanism — there is no audio analysis code anywhere in the
tree, and `def/aub` declares `"lipsync"` and `"sounds"` as peer path constants `[verified]`.

The remaining 60 sounds have no lip-sync clip; presumably they fall back to a static
mouth parameter `[unverified]` — no fallback code was located.

### 4.4 Audio playback path

`IServantService` exposes `playSound(Context, MediaInfo)`, `stopPlaySound(Context)`,
`setMute(boolean)`, `isMute()`, `isAppSilent()`
(`smali_classes2/com/mimikko/mimikkoui/servant_service/IServantService.smali`) `[verified]`,
implemented by `com.mimikko.servant.service.ServantServiceImpl` `[verified]` per the
`META-INF/services` registration. The cross-process variant is
`IServantControllerService.playSound(ServantOrder)`, implemented by
`com.mimikko.servant.service.ServantControllerService` (`.playSound` handling at
`ServantControllerService.smali:1506`, `:2328`) `[verified]` for the interface and method
existence.

`ServantOrder` / `ServantOrderSrc` are the message objects; `ServantUtils.a(ServantAction,
int, int, String)` converts a catalogue record into one
(`smali_classes2/com/mimikko/servant/utils/g.smali:109`) `[verified]`. So the runtime
chain is: catalogue record → `ServantAction` → `ServantOrder` → controller service →
`MediaInfo` → audio + motion `[verified]` for each hop's existence, `[inferred]` for the
end-to-end wiring, which crosses obfuscated `def/` code.

## 5. Motion and expression libraries

| Kind | Format | Where | Count |
|---|---|---|---|
| Utterance motion | `.mtn` | `motions/` | 90 |
| Lip-sync motion | `.mtn` | `lipsync/` | 230 |
| Motion dir total | `.mtn` | both | **320** |
| Expression | `.exp.json` (Cubism 2) | — | **0** |
| Physics | `.physics.json` | per skin (9) + 2 global defaults | 11 |
| Hit areas | `.hitarea.json` | per skin (9) + 1 global default | 10 |

`[verified]`.

Two structural notes:

- **There is no expression library.** `L2DExpressionMotion` (`framework/d`,
  `.source "L2DExpressionMotion.java"`) exists and is wired, but the shipped pack contains
  no `.exp.json`, so the character's facial variation comes from motion `.mtn` files
  alone `[verified]`.
- **Fallback physics/hit-area ship outside the archive**:
  `assets/servants/servant_model.physics.json` (5,136 B) and
  `assets/servants/servant_model.hitarea.json` (976 B), resolved by
  `ServantLive2dHelper` (`def/bkw.smali:175`, `:180`) when a skin lacks its own
  `[verified]`. Both are listed in `apktool.yml`'s `doNotCompress` so they are stored
  uncompressed `[verified]` — a real constraint if the pack is rebuilt
  (`<local>/historical/research/architecture/14_链路_皮肤包与商店.md` §3 `[reported]`).

## 6. Uniformity and integrity checks the server used to run

Two endpoints govern content even when the files are on disk `[verified]` from the
Retrofit interface `def/bky` (`.source "ServantService.java"`):

| Method | HTTP + path | Purpose |
|---|---|---|
| `a(String,int,String,int)` | `client/Servant/VerifyFileByLevel` (`def/bky.smali:79`) | verify the level-`N` language pack |
| `a(String,String,String,int)`… `k(...)` | `client/Servant/VerifyFileByNickname` (`def/bky.smali:535`) | verify the nickname voice pack |
| `jA`/`jB`/`jC`… | `client/Download/GetServant`, `GetServantPackageNickname`, `GetServantPackageOnlySound`, `client/Servant/languages`, `client/Servant/GetServantList?startIndex=0&count=12`, `client/Servant/GetIsOpenServantTools`, `client/Servant/SetDefaultServant`, `client/Commodity/GetUserOwnCommodityByServantId`, `apiclient/skin/info`, `client/user/servantStatus` | catalogue / entitlement / status |

These are the reason the app claims `阁下，Lv1中文的语音文件不完整呢` (the Lv1 Chinese voice
files are incomplete) while the 290 `.ogg` files are in fact all present and decryptable:
the verdict comes from a **failed HTTP verification**, not from a local file check
`[reported]` (`<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` §5), `[verified]` for the
endpoint annotations.

The verifier bean shapes are unobfuscated: `PackageInfo`, `PackageVerify`,
`VerifyAppearanceResponse`, `VoicePackageInfo`, `ServantVoicePackageItem`,
`ServantLocalInfo`, `ServantFileAction` (+ `$Builder`), `ServantStatus`
`[verified]`. These are the surviving machine-readable contracts; the machine-readable
tables themselves are maintained by another agent in `data/contracts/` (see
`network-and-protocols.md` §7).

## 7. Download / install path (for packs beyond the built-in one)

`ServantInitUtils` (`smali_classes2/com/mimikko/servant/utils/ServantInitUtils.smali`,
321 lines) owns initialisation `[verified]`:

```
:40   constructor -> :47 new UnzipReceiver()  (a BroadcastReceiver, inner class)
:53   BUILT_IN_PACK = "assets://servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip"
:225  a(Context, String packPath, IInitCallBack)   -> registers UnzipReceiver, starts unzip
:248  a(String, boolean, IInitCallBack)
:172  hd(Context) -> unregister UnzipReceiver
```

The `UnzipReceiver` inner class is the completion signal — unzipping is asynchronous and
the receiver is how the caller learns it finished `[verified]` for the class and its
register/unregister calls, `[inferred]` for the async framing.

The downstream pieces are `com.mimikko.servant.utils.ServantNetworkHelper`
(`e.smali`), `com.mimikko.servant.utils.FileHelper` (`c.smali`) and
`com.mimikko.mimikkoui.servant_library.utils.ServantResolver`
(`servant_library/utils/c.smali`) — the last of the three is the cross-process resolver
used by the launcher side `[verified]` for all three identities by `.source`.

## 8. The newer line, for contrast

`<local>/historical/research/rendering/modern-builtin-extracted/` holds 393 extracted files from the 4.4.2
line's built-in pack (four sub-trees) `[verified]`:

| Sub-tree | Files | Content |
|---|---|---|
| `accompany-miruku2_builtin` | 13 | `.moc3` (3.87 MB), `.2048/texture_0{0,1,2}.png`, physics3, model3.json, motion3 set |
| `clothes_miruku2_default` | 5 | `miruku2_default.moc3` (1.19 MB), `.model3.json` (866 B), `.physics3.json` (15,958 B), `texture_00.png` (2.29 MB), `meta.mko` (4,249 B) |
| `exp_miruku2` | 6 | expression set |
| `voice_miruku2_chinese_lv1` | 368 | 162 `.ogg`, 121 `.txt`, 87 `.json`, 11 `.mkai`, 6 `.png`, 4 `.mko` |

The modern pack's behavioural extension point is **`.mkai`** — 11 protobuf-encoded
node-graph modules (`alarm`, `battery`, `dressup`, `idle`, `lifecycle`, `network`,
`shake`, `tap`, `tsukkomi`, `userevent`, `weather`) `[verified]`. This is a strictly
richer model than the legacy `actions.json` + `action_categories.json` pair: the legacy
format is a flat table of (trigger category → line), the modern format is a graph with
`Event`/`Wake`/`Branch`/`Action`/`ActionGroup` nodes and typed payloads
(`type.googleapis.com/google.protobuf.StringValue`) `[verified]` by reading
`tsukkomi.mkai` and `dressup.mkai` as text.

**The two are not interchangeable.** Porting a legacy costume into the modern line (or
vice versa) requires re-authoring in the target engine's format, because the model
container differs (`.moc` vs `.moc3`), the setting schema differs
(`.model.json` vs `.model3.json`) and the behaviour layer differs (`actions.json` vs
`.mkai`).

## 9. Corrections to prior material

1. "779 entries in the pack: 290 ogg / 320 mtn / 9 .moc (9 costumes) / 63 json /
   51 png" `[reported]` (translated) — **all five numbers confirmed** `[verified]`. The
   unstated sixth figure is 46 directory markers; 290+320+9+63+51+46 = 779.
2. "`actions.json` holds 404 lines" `[reported]` (translated) — confirmed, 404 records,
   143,553 B of plaintext `[verified]`.
3. "9 costumes" `[reported]` (translated) is correct but incomplete: it is 9 **skins** ×
   16 **colours**, and only the formula skin has more than one colour (8) `[verified]`.
4. "key `mikkoui…` (16 bytes)" and "key `mikkoui…` (first 16 bytes)" — both are the same
   literal, redacted to six characters per SPEC §8; the two prior documents differ only
   in how many characters of it they quote. See `rendering-live2d.md` §6 `[verified]`.
5. `assets/previews/*.png` are **not** vendor assets. They are rendered by the
   modification pipeline and injected together with the hard-coded costume catalogue at
   `myservant/b.smali:1254` and `:1267` `[reported]` for provenance, `[verified]` for the
   files and the literal.
6. `<local>/historical/research/architecture/14_链路_皮肤包与商店.md` §3 says the `.mkai` extension belongs
   to "rig and voice file types" `[reported]` (translated). Actually `.mkai` is the
   **behaviour-module** format and `.mko` is pack metadata `[verified]` (§8).

## Sources

- `<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` — enumerated only (entry names, sizes, extension counts, path counts, UUID set intersections)
- `archived/decoded/assets/servants/servant_model.physics.json`, `servant_model.hitarea.json`
- `archived/decoded/assets/previews/*.png` (9 files)
- `archived/decoded/assets/lottie/**` (character UI animations, listed)
- `archived/decoded/apktool.yml` (`doNotCompress` entries for the servant JSON files)
- `archived/decoded/smali_classes2/com/mimikko/servant/utils/ServantInitUtils.smali` (lines 40-60, 172-260)
- `archived/decoded/smali_classes2/com/mimikko/servant/utils/g.smali` (`ServantUtils.java`, lines 109, 1321-1450, 2848-3040)
- `archived/decoded/smali_classes2/com/mimikko/servant/utils/{a,b,c,d,e,f,h}.smali` (`.source` mapped)
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/*` (enumerated)
- `archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali:1254,1267` (hard-coded costume catalogue)
- `archived/decoded/smali_classes3/def/aub.smali` (`Live2dDefine.java`), `def/bkw.smali:140-200`
- `archived/decoded/smali_classes3/def/bky.smali` (`ServantService.java`, lines 79, 535 and the annotation index)
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_service/IServantService.smali`, `IServantControllerService.smali`
- `archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali` (line index)
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_library/utils/c.smali` (`ServantResolver.java`)
- `<local>/historical/research/character/03_可改项清单.md`, `<local>/historical/research/character/资源清单.txt`, `<local>/historical/research/character/voice_meta.txt`, `<local>/historical/research/character/model_meta.txt`, `<local>/historical/research/character/skin_meta.txt`, `<local>/historical/research/character/skin_structure.txt`
- `<local>/historical/research/rendering/modern-builtin-extracted/**` (file listing; `.mkai` and `meta.mko` inspection)
- `<local>/historical/research/rendering/live2d-format-research.md`
- `<local>/historical/research/architecture/14_链路_皮肤包与商店.md`
- `<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` §5
- `<local>/historical/docs-development/工作区导航.md` §6 pitfall 5
