# Asset formats

On-disk formats of the two asset lines, as observed on the files in this
repository. Nothing here is inferred from Live2D documentation alone; each row
names the file it was read from.

## 1. Servant bundle (legacy line, v19)

The v19 build ships exactly one servant bundle:
`<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip`
(47.4 MB). `[verified]`

### 1.1 Container

| Property | Value |
| --- | --- |
| Container | plain ZIP, readable without a key |
| Entries | 779, of which 46 are directory entries |
| Compression | deflate, unencrypted at the ZIP layer |
| Payload encryption | per-entry, see section 2 |

`[verified]` - `zipfile.ZipFile(...).infolist()` on the file above.

### 1.2 Directory layout

| Path | Entries | Content |
| --- | --- | --- |
| `meta.json` | 1 | servant manifest (see 1.3) |
| `actions.json` | 1 | action / dialogue table |
| `action_categories.json` | 1 | action category table |
| `skin_default.json` | 1 | which skin and colour is selected by default |
| `cover/` | 2 | cover image (`<uuid>.png`) and nothing else |
| `skins/` | 160 | one directory per skin, see 1.4 |
| `motions/` | 91 | `<uuid>.mimikko.mtn` |
| `lipsync/` | 231 | `<uuid>.mimikko.mtn`, lip-sync only |
| `sounds/` | 291 | `<uuid>.mimikko.ogg` |

Extension counts: `.mtn` 320, `.ogg` 290, `.json` 63, `.png` 51, `.moc` 9.
`[verified]`

### 1.3 `meta.json`

Decrypted content, one object:

```json
{
  "id": "acfc5434-a131-4cb9-855f-88d6ac07fe3a",
  "dir": "",
  "name": "梦梦奈",
  "cover": "cover/85f90d8f-3458-4ed8-b817-b457973dc8ae.png",
  "level": 1,
  "language": "zh-CN",
  "viewMatrix": { "tr": [1.667, 0.0, ... 16 floats ... ] }
}
```

`[verified]` - decrypted value. Chinese values inside the payloads are quoted data:
`梦梦奈` is the servant's display name and `睡衣` ("pyjamas") / `公式服`
("default outfit") are appearance names. The `viewMatrix.tr` array is the same
16-float matrix as the `com.mimikko.servant.beans.ViewMatrix` bean
(`@SerializedName("tr")`), so the bundle manifest and the network bean share one
shape.

### 1.4 `skins/<skinUuid>/`

```
skins/<skinUuid>/
├── <skinUuid>.moc              Live2D Cubism 2.x model
├── <skinUuid>.physics.json     model physics
├── <skinUuid>.hitarea.json     touch areas
├── index.json                  {"index": 0}
└── <modelUuid>/
    ├── <modelUuid>.model.json  Cubism 2.1 model setting
    ├── index.json              {"index": 0}
    └── textures/<uuid>.png     texture atlas
```

`[verified]` for the nine skins present, e.g. skin
`11e7a54f-a7bd-456c-b836-830214fe6284` with model
`c1e951a4-4078-4f54-acf9-fe46b3bad754`.

`<modelUuid>.model.json` is a stock Cubism 2.1 setting with parent-relative paths:

```json
{"type":"Live2D Model Setting","name":"梦梦奈-睡衣-默认",
 "model":"../11e7a54f-a7bd-456c-b836-830214fe6284.moc",
 "textures":["textures/3a032c6e-....png", "..."],
 "physics":"../11e7a54f-a7bd-456c-b836-830214fe6284.physics.json",
 "hit_areas":"../11e7a54f-a7bd-456c-b836-830214fe6284.hitarea.json"}
```

`[verified]`

`<skinUuid>.hitarea.json` lists touch targets against Cubism part ids:

```json
{"hitareas":[{"action":1,"actionName":"tap_face","areaId":"D_REF.FACE"}, ...]}
```

`[verified]` - entries seen: `D_REF.FACE`, `D_REF.XXX`, `D_REF.ARML`,
`D_REF.ARMR`, `D_REF.WAIST`, `D_REF.CHEST`, `D_REF.HAIR`.

### 1.5 `.mimikko.mtn` and `.mimikko.ogg`

Double extension, and both are plain after decryption:

| Format | Decrypted signature | Note |
| --- | --- | --- |
| `.mimikko.mtn` | ASCII `# Live2D Animator ...` | Cubism 2 motion JSON, text |
| `.mimikko.ogg` | `OggS` (`4f 67 67 53`) | Vorbis |
| `.moc` | `moc` + `0x0a` (`6d 6f 63 0a`) | Cubism 2.x binary model |

`[verified]` - first bytes after decryption of
`motions/00372871-....mimikko.mtn` (13,551 bytes),
`lipsync/00372871-....mimikko.mtn` (418 bytes),
`sounds/00372871-....mimikko.ogg` (56,892 bytes),
`skins/11e7a54f-....moc` (913,086 bytes).

`motions/` and `lipsync/` hold the same file names with different lengths
(13.5 KB vs 418 bytes for the same uuid), i.e. one full motion and one
lip-sync-only cut of it. `[verified]`

## 2. Payload encryption inside the legacy bundle

| Property | Value |
| --- | --- |
| Algorithm | AES, 128-bit |
| Mode | CBC |
| IV | 16 zero bytes |
| Padding | PKCS#7 |
| Key | 16-byte ASCII literal, redacted to `mimikk…` (full key withheld) |
| Scope | every file entry except `cover/*.png` |
| Unit | the entry content only; the ZIP container itself is not encrypted |

`[verified]` - decrypting entry bytes with AES-128-CBC/zero-IV/PKCS#7 and that key
turns `89504e47 0d0a1a0a` (PNG), `OggS`, `moc\n`, `{` and `[` back into valid
files, and 732 of the 733 file entries decrypt cleanly. The one that does not is
`cover/85f90d8f-3458-4ed8-b817-b457973dc8ae.png`, which is already a valid PNG in
the archive.

Consequence worth knowing: the ZIP is readable metadata-wise (names, sizes, CRCs)
without any key, and only the payloads need the key. `[verified]`

## 3. Newer line bundle (4.4.x)

No 4.4.x APK is in this workspace, so this section rests on the extraction
artifacts under `<local>/historical/research/rendering/modern-builtin-extracted/` plus the research
transcripts. Where a claim rests only on a transcript it says so.

### 3.1 Container

The newer line ships each servant part as its own nested ZIP inside the APK, e.g.
`assets/clothes_miruku2_default-builtin.zip`, and installs it through a WorkManager
worker (`com.mimikko.app.lib.assets.workers.AssetWorker` /
`InstallAssetsWorker`). `[reported]` - transcript
`<local>/historical/research/security/asset-encryption-modern/bundle_caller_full.txt` and
`asset_worker_full.txt`; the APK itself is not available, so this pass could not
re-open the container.

### 3.2 Directory layouts actually present

`[verified]` - the extracted directories in
`<local>/historical/research/rendering/modern-builtin-extracted/`:

```
clothes_miruku2_default/                 meta.mko + themes/miruku2-default-blue/
accompany-miruku2_builtin/               meta.mko + themes/miruku2/ + motions/
voice_miruku2_chinese_lv1/               meta.mko + audios/ + motions/ + modules/
exp_miruku2/                             meta.mko + assets/
```

Shared shape:

| Path | Content |
| --- | --- |
| `meta.mko` | protobuf bundle manifest (see 3.4) |
| `themes/<theme>/<name>.moc3` | Cubism 3 model |
| `themes/<theme>/<name>.model3.json` | Cubism 3 model setting |
| `themes/<theme>/<name>.physics3.json` | physics |
| `themes/<theme>/<name>.<px>/texture_NN.png` | texture atlas, size in the directory name |
| `motions/*.motion3.json` | motions |
| `audios/*.ogg` | voice |
| `modules/*.mkai` | AI context modules (11 files) |
| `assets/` | icons and short JSON payloads |

### 3.3 `.moc3` / `.model3.json` / `.motion3.json` / `.physics3.json`

| Format | Observed header | Note |
| --- | --- | --- |
| `.moc3` | `MOC3` + `03 00 00 00` | version 3, no other framing |
| `.model3.json` | `{"Version": 3, ...` | Cubism 3 model setting |
| `.physics3.json` | `{"Version": 3, "Meta": ...` | Cubism 3 physics |
| `.motion3.json` | `{"Version": 3, ...` | Cubism 3 motion |

`[verified]` - decrypted first bytes recorded in
`<local>/historical/research/security/asset-encryption-modern/aes_ctr_test.txt` and re-readable in
the extracted files above.

### 3.4 `meta.mko` - protobuf manifest

`meta.mko` is **not encrypted and not compressed**; it is a protobuf message.
`[verified]` - decoded this pass from
`<local>/historical/research/rendering/modern-builtin-extracted/clothes_miruku2_default/meta.mko`
(4,249 bytes) and `voice_miruku2_chinese_lv1/meta.mko` (35,531 bytes).

Observed shape (field numbers as decoded; names are the meaning, not a schema id):

```
field 1: bundle  { 1: displayName, 2: id, 3: ? , 4: [entry], 5: [file] }
  entry: { 1: key, 2: kind(int), 3: displayName }
  file:  { 1: relative path, 2: flag(int) }
```

Decoded samples: `1.1` = `公式服` on the clothes bundle and `米露可-中文初级` on
the voice bundle; `1.2` = `miruku2-default`, `miruku2-lv1-cn`; `1.4` entries
include `tap_extra_1` / `触碰预留1`, `voiceshow` / `语音展示`, `sleeping` /
`即将入睡`, plus Android package names (`tv.danmaku.bili`, `com.tencent.mm`, …)
used to react to the foreground app. `[verified]`

Two float pairs also appear (`f13`/`f14`, and a `f13`-only variant) that decode as
Cubism canvas coordinates or flags; their meaning was not established. `[unverified]`

### 3.5 `.mkai` - AI context module

`.mkai` is also protobuf, a flat repeated record: `[verified]` - decoded from
`<local>/historical/research/rendering/modern-builtin-extracted/voice_miruku2_chinese_lv1/modules/`
(11 files, 240-2,877 bytes each).

```
record: { 1: id(string), 2: name(string), 3: float32, 4: float32 }
```

First records of `tap.mkai`: `("1","Event",53.0,51.0)`, `("2","Wake",52.0,65.0)`.
`network.mkai` has the same ids with different floats. `[verified]`

The float pair is read as a window (start/end seconds or coordinates); the exact
semantics are `[unverified]`.

### 3.6 Newer-line payload encryption

| Property | Value |
| --- | --- |
| Algorithm | AES |
| Mode | CTR |
| Padding | none (`NoPadding`) |
| IV | 16 zero bytes |
| Key | the same 16-byte ASCII literal as the legacy line, redacted to `mimikk…` (full key withheld) |
| Scope | payload files inside the bundle, including `.moc3`, `.png`, `.model3.json`, `.physics3.json` |

`[verified]` - the bytecode proves mode and IV: class `m10.e` constructs
`Cipher.getInstance("AES/CTR/NoPadding")`, builds a `SecretKeySpec` from the
literal key string, and initialises it with `IvParameterSpec(m10.a->a)`, where
`m10.a->a` is a `static byte[16]` allocated in `<clinit>` and never written, i.e.
sixteen zero bytes. Transcripts: `cryptvfs.txt`, `m10a_full.txt`.
The decryption itself was confirmed empirically in `aes_ctr_test.txt`, where the
same zero-IV CTR stream turns `.moc3` into `MOC3\x03`, the texture into a PNG and
the JSONs into `{"Version": 3,`.

The earlier "16-byte XOR key" reading in `xor_modes.txt` / `png_keyflow.txt` was
the AES-CTR keystream block, not a repeating XOR pad - repeating XOR reproduces the
first 16 bytes and then diverges, which is exactly what those transcripts show.
`[verified]` for the divergence; the keystream interpretation is `[inferred]` and
consistent with the bytecode.

## 4. Filename conventions

| Line | Convention | Example |
| --- | --- | --- |
| Legacy bundle | lower-case UUID v4, one directory per asset kind | `sounds/00372871-99aa-4607-b7c9-0aee568a1ad1.mimikko.ogg` |
| Legacy skins | outer UUID = skin, inner UUID = model, UUID texture names | `skins/11e7a54f-.../c1e951a4-.../textures/3a032c6e-....png` |
| Legacy servant bundle name | servant UUID + `.zip` | `acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` |
| Newer bundles | `<kind>_<servant>_<variant>` | `clothes_miruku2_default`, `accompany-miruku2_builtin`, `voice_miruku2_chinese_lv1`, `exp_miruku2` |
| Newer themes | `<servant>-<variant>` | `miruku2-default-blue`, `miruku2` |
| Newer textures | `<model>.<pixelwidth>/texture_NN.png` | `miruku2_default.2048/texture_00.png` |
| Newer AI modules | fixed module names | `alarm`, `battery`, `dressup`, `idle`, `lifecycle`, `network`, `shake`, `tap`, `tsukommi`*, `userevent`, `weather` |

\* The file is `tsukkomi.mkai`; the list above shows the literal spelling from the
directory listing.

`[verified]` - directory listings of
`archived/decoded/assets/servants/` and `<local>/historical/research/rendering/modern-builtin-extracted/`.

## 5. Formats that are not solved

| Item | Status |
| --- | --- |
| `.mkai` float-pair semantics | `[unverified]` - structure known, meaning not |
| `meta.mko` `f13`/`f14` floats | `[unverified]` |
| Cubism 2 `.moc` internals | `[unverified]` - only the header is documented here; the app renders it with the in-app Java Cubism 2.1 runtime, there is no native Live2D library in `lib/` |
| Where the other `.mko` files in the workspace come from | `[unverified]` - four bundles under `<local>/historical/research/rendering/modern-builtin-extracted/` each have a `meta.mko`; the workspace inventory counts five `.mko` files in total and the fifth was not traced |
| Whether the newer line still ships a `viewMatrix` | `[unverified]` |

## Sources

- `<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip`
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/ViewMatrix.smali`
- `<local>/historical/research/rendering/modern-builtin-extracted/**` (meta.mko, modules/*.mkai, themes, motions, audios, assets)
- `<local>/historical/research/security/asset-encryption-modern/cryptvfs.txt`
- `<local>/historical/research/security/asset-encryption-modern/m10a_full.txt`
- `<local>/historical/research/security/asset-encryption-modern/aes_ctr_test.txt`
- `<local>/historical/research/security/asset-encryption-modern/xor_modes.txt`
- `<local>/historical/research/security/asset-encryption-modern/png_keyflow.txt`
- `<local>/historical/research/security/asset-encryption-modern/asset_worker_full.txt`
- `<local>/historical/research/security/asset-encryption-modern/bundle_caller_full.txt`
- `data/contracts/servant-beans.md` (ViewMatrix field shape)
