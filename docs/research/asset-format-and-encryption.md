# Asset formats and the two encryption schemes

The workspace contains assets from two product lines that use two different
encryption schemes under the same key material. This document states what each
scheme is, what was actually decrypted during the review, and what is still open.
Field-level detail lives in `data/contracts/asset-formats.md`.

## 1. The short version

| Line | Container | Cipher | Mode | IV | Padding | Status |
| --- | --- | --- | --- | --- | --- | --- |
| Legacy v19 (2.7.6 base) | plain ZIP | AES-128 | CBC | 16 zero bytes | PKCS#7 | key recovered, payloads decrypted |
| Newer 4.4.x | nested ZIP inside the APK | AES | CTR | 16 zero bytes | none | key recovered, mode confirmed from bytecode, decryption confirmed on samples |

Both lines use **the same 16-byte ASCII key literal**, redacted here to
`mimikk…` (full key withheld). Only the mode and the padding differ. That is the
single most useful fact in this document: knowing the key once is enough for both
lines.

## 2. Legacy line

### 2.1 Where the key comes from

The literal sits in a static string field of the network-settings class:

- `archived/decoded/smali_classes3/def/ath.smali`, `.source "Keys.java"`,
  field `bIS`, value redacted to `mimikk…` (full key withheld).
- The same class holds the API hostnames (`bIV` = `https://api3.mimikko.cn`,
  `bIW` = `https://api1.mimikko.cn/`, the dev and test hosts, and the store and
  shopping hosts) and the environment flag `bIT` that selects between them.

`[verified]` - field and value read from the smali file.

A second literal, redacted to `mimikk…` as well but ending in `2016` rather than
`2`, also exists in the same class. **It is not the asset key**: the bundle does not
decrypt with it under any mode/IV combination tried, and it does decrypt with the
first one. Its purpose is `[unverified]`; the earlier notes flagged the same open
question.

### 2.2 Scheme

| Parameter | Value |
| --- | --- |
| Algorithm | AES, 128-bit, key = the 16 ASCII bytes of the literal |
| Mode | CBC |
| IV | sixteen `0x00` bytes |
| Padding | PKCS#7 |
| Unit | each ZIP entry's content, independently |
| Key derivation | none - the ASCII literal is used directly as the AES key |

`[verified]` - a decryption run this pass. The evidence is that the output has the
right magic bytes and the right structure, not merely "it ran":

| Entry | Ciphertext | Plaintext | First bytes |
| --- | --- | --- | --- |
| `skins/11e7a54f-.../textures/3a032c6e-....png` | 130,384 B | 130,379 B | `89 50 4e 47 0d 0a 1a 0a` (PNG) |
| `sounds/00372871-....mimikko.ogg` | 56,896 B | 56,892 B | `4f 67 67 53` (`OggS`) |
| `meta.json` | 368 B | 367 B | `7b 0d 0a 09 22 69 64 22` (`{` then tab-indented JSON) |
| `actions.json` | 155,056 B | 155,055 B | `5b 7b 22 6c 65 76 65 6c 22` (`[{"level"`) |
| `skins/11e7a54f-....moc` | 913,088 B | 913,086 B | `6d 6f 63 0a` (`moc` + `0x0a`) |

The decrypted JSON parses and the decrypted images are valid PNGs. `[verified]`

### 2.3 What gets encrypted, and what does not

Of the 733 file entries in the bundle, **732 decrypt** and **one does not**. The one
is `cover/85f90d8f-....png`, which is stored as a normal PNG.

`[verified]` - attempted on every entry.

So the rule is: everything is encrypted except the cover image. Note the practical
consequence - the ZIP container is *not* encrypted, so entry names, sizes and CRCs
are readable without any key. Only the payloads need the key.

### 2.4 Bundle layout

779 entries (46 of them directory entries): `meta.json`, `actions.json`,
`action_categories.json`, `skin_default.json`, `cover/` (2), `skins/` (160),
`motions/` (91, `*.mimikko.mtn`), `lipsync/` (231, `*.mimikko.mtn`), `sounds/`
(291, `*.mimikko.ogg`).

`meta.json` after decryption:

```json
{
  "id": "acfc5434-a131-4cb9-855f-88d6ac07fe3a",
  "dir": "",
  "name": "梦梦奈",
  "cover": "cover/85f90d8f-....png",
  "level": 1,
  "language": "zh-CN",
  "viewMatrix": { "tr": [ 16 floats ] }
}
```

The `viewMatrix.tr` array is the same shape as the network bean
`com.mimikko.servant.beans.ViewMatrix` (`@SerializedName("tr")`, `float[16]`), i.e.
the bundle manifest and the API share one contract. `[verified]`

Chinese values inside the payload are quoted data, not prose: `梦梦奈` is the
servant display name, `睡衣` is "pyjamas" and `公式服` is "default outfit".

Each skin is `skins/<skinUuid>/` with `<skinUuid>.moc`, `<skinUuid>.physics.json`,
`<skinUuid>.hitarea.json`, `index.json` (`{"index": 0}`), and a nested
`<modelUuid>/` holding `<modelUuid>.model.json` plus `textures/<uuid>.png`.

`[verified]` - the nine skins in the bundle, e.g. skin
`11e7a54f-a7bd-456c-b836-830214fe6284` / model
`c1e951a4-4078-4f54-acf9-fe46b3bad754`, whose `model.json` is a stock Cubism 2.1
setting with parent-relative paths (`../<skinUuid>.moc`).

The `hitarea.json` files map touch targets onto Cubism part ids:
`D_REF.FACE`, `D_REF.XXX`, `D_REF.ARML`, `D_REF.ARMR`, `D_REF.WAIST`,
`D_REF.CHEST`, `D_REF.HAIR`. `[verified]`

### 2.5 What was actually decrypted successfully

- All 9 `.moc` models (Cubism 2.x, `moc` + `0x0a` header).
- All 290 `.ogg` voices (Vorbis).
- All 320 `.mtn` motions, which are **text**: `# Live2D Animator ...` followed by
  Cubism 2 motion JSON.
- All 63 JSON files, including `actions.json` (155 KB, the action / dialogue table)
  and the per-skin `model.json` / `physics.json` / `hitarea.json`.
- 51 PNG textures.

That is the complete payload of the only servant bundle in the build. Nothing in the
legacy bundle remains unreadable. `[verified]`

## 3. Newer line (4.4.x)

No 4.4.x APK is in this workspace. What exists is the extracted output of several
bundles under `<local>/historical/research/rendering/modern-builtin-extracted/` plus the research
transcripts. The extraction worked, so the scheme below is known; the *container*
step (getting the nested ZIP out of the APK) is `[reported]`, since the APK itself is
not here.

### 3.1 Scheme

| Parameter | Value |
| --- | --- |
| Algorithm | AES |
| Mode | CTR |
| Padding | none (`AES/CTR/NoPadding`) |
| IV | 16 zero bytes |
| Key | the same 16-byte ASCII literal, redacted to `mimikk…` (full key withheld) |
| Key derivation | none - ASCII literal used directly |

`[verified]` for the parameter set, from two independent directions:

1. **Bytecode.** Class `m10.e` (in `classes4.dex` of the newer build) builds
   `Cipher.getInstance("AES/CTR/NoPadding")`, constructs a `SecretKeySpec` from the
   key literal, and initialises the cipher with `IvParameterSpec(m10.a->a)`.
   `m10.a->a` is a `static byte[16]` allocated in `<clinit>` and never written, so
   it is sixteen zero bytes. Transcripts: `cryptvfs.txt`, `m10a_full.txt`.
2. **Decryption.** With a zero IV and the CTR stream, `.moc3` yields `MOC3\x03`, the
   texture yields a PNG header, and `.model3.json` / `.physics3.json` yield
   `{"Version": 3,`. Transcript: `aes_ctr_test.txt`.

### 3.2 A dead end worth recording

Earlier passes concluded the newer line used a **16-byte repeating XOR** with the
key `de4c54b1…`. That reading is wrong in an instructive way: XORing the ciphertext
with that 16-byte sequence does reproduce the first 16 bytes of plaintext exactly,
and then diverges (`xor_modes.txt`, `png_keyflow.txt`, `compare_keyflow.txt`).

The sequence is the **AES-CTR keystream for block 0**, recovered by XORing known
plaintext against ciphertext. For a stream cipher that is the expected result, so
the "XOR key" was a real observation with the wrong interpretation attached.
`[verified]` for the divergence; `[inferred]` for the keystream explanation, which is
consistent with the bytecode and with the fact that the same 16 bytes appear in front
of three different file types.

This is why "it decrypts the header" is not evidence of a correct scheme. A
plausible-looking 16-byte hit is exactly what a keystream gives you.

### 3.3 Bundle content and `.mkai`

Layout of the extracted bundles (`clothes_miruku2_default`, `accompany-miruku2_builtin`,
`voice_miruku2_chinese_lv1`, `exp_miruku2`):

| Path | Content |
| --- | --- |
| `meta.mko` | **protobuf**, not encrypted, not compressed |
| `themes/<theme>/<name>.moc3` | Cubism 3 model, `MOC3` + version 3 |
| `themes/<theme>/<name>.model3.json` | Cubism 3 model setting |
| `themes/<theme>/<name>.physics3.json` | Cubism 3 physics |
| `themes/<theme>/<name>.<px>/texture_NN.png` | texture atlas |
| `motions/*.motion3.json` | motions |
| `audios/*.ogg` | voice |
| `modules/*.mkai` | 11 AI-context modules |
| `assets/` | icons and short JSON payloads |

`[verified]` - the directories above exist with exactly these shapes.

Two format observations that were not in the prior material:

- **`meta.mko` is protobuf.** Decoding it yields the bundle's own manifest: a
  `bundle` message containing a Chinese display name, a slug
  (`miruku2-default`, `miruku2-lv1-cn`), a file list of relative paths with a
  per-entry flag, an action list, and a set of Android package names used to react
  to the foreground app (`tv.danmaku.bili`, `com.tencent.mm`, `com.taobao.taobao`,
  …). `[verified]`
- **`.mkai` is protobuf.** A flat repeated record
  `{id, name, float32, float32}`; for `tap.mkai` the first records are
  `("1","Event",53.0,51.0)`, `("2","Wake",52.0,65.0)`. `[verified]` for the structure;
  `[unverified]` for what the two floats mean.

The 11 modules are `alarm`, `battery`, `dressup`, `idle`, `lifecycle`, `network`,
`shake`, `tap`, `tsukkomi`, `userevent`, `weather`. Their names describe an
event-driven context system, which is the mechanism behind the newer line's
"the character reacts to your phone" behaviour. `[inferred]` from the module names
and the package-name action list.

## 4. What is still unsolved

| Item | Status |
| --- | --- |
| The second key literal (`…2016`) in `Keys.java` | not the asset key; purpose `[unverified]` |
| Whether the newer line's `ErrorCode` set and the legacy `ErrorCode$Error` overlap | `[unverified]` - not mapped |
| Semantics of the two floats in each `.mkai` record | `[unverified]` - structure known |
| `meta.mko` `f13`/`f14` floats | `[unverified]` |
| The native encryptor `libEncryptorP.so` (`<local>/historical/research/security/asset-encryption-modern/native-samples/`) | present as a sample, never disassembled; not needed for the above, since both schemes were resolved from Java call sites |
| Whether the newer line has its own integrity/signature check on bundles | `[unverified]` - not investigated |
| Cubism 2 `.moc` internals | `[unverified]` - only the header is documented; the app uses an in-app Java Cubism 2.1 runtime, there is no Live2D native library in `lib/` |

## 5. Format facts, with evidence grades

| Fact | Value | Grade |
| --- | --- | --- |
| Legacy bundle is a plain ZIP | 779 entries, 733 files | `[verified]` |
| Legacy payload cipher | AES-128-CBC, zero IV, PKCS#7 | `[verified]` |
| Legacy key literal | `mimikk…` (full key withheld), used as raw key bytes | `[verified]` |
| Legacy entries encrypted | 732 of 733; only `cover/*.png` is plaintext | `[verified]` |
| Legacy `.moc` header | `moc` + `0x0a` | `[verified]` |
| Legacy `.mimikko.mtn` | text, `# Live2D Animator ...` | `[verified]` |
| Legacy `.mimikko.ogg` | `OggS`, Vorbis | `[verified]` |
| Legacy `meta.json` fields | `id`, `dir`, `name`, `cover`, `level`, `language`, `viewMatrix.tr[16]` | `[verified]` |
| Legacy skin directory shape | outer skin UUID, inner model UUID, `textures/` | `[verified]` |
| Newer bundle cipher | AES-CTR, no padding, zero IV | `[verified]` (bytecode + sample decryption) |
| Newer key | same literal as legacy | `[verified]` |
| Newer `.moc3` header | `MOC3` + version 3 | `[verified]` |
| Newer `model3.json` / `physics3.json` / `motion3.json` | `{"Version": 3, ...` | `[verified]` |
| Newer `meta.mko` | protobuf manifest, unencrypted | `[verified]` |
| Newer `.mkai` | protobuf repeated `{id, name, f32, f32}` | `[verified]` |
| Number of `.mkai` modules | 11 | `[verified]` |
| Newer container is a nested ZIP in the APK, installed by a WorkManager worker | - | `[reported]` |
| `.mkai` float semantics | - | `[unverified]` |
| `…2016` key purpose | - | `[unverified]` |

## Sources

- `<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip`
- `archived/decoded/smali_classes3/def/ath.smali` (`.source "Keys.java"`)
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/ViewMatrix.smali`
- `<local>/historical/research/rendering/modern-builtin-extracted/**`
- `<local>/historical/research/security/asset-encryption-modern/cryptvfs.txt`
- `<local>/historical/research/security/asset-encryption-modern/m10a_full.txt`
- `<local>/historical/research/security/asset-encryption-modern/aes_ctr_test.txt`
- `<local>/historical/research/security/asset-encryption-modern/xor_modes.txt`
- `<local>/historical/research/security/asset-encryption-modern/png_keyflow.txt`
- `<local>/historical/research/security/asset-encryption-modern/compare_keyflow.txt`
- `<local>/historical/research/security/asset-encryption-modern/json_body_analysis.txt`
- `<local>/historical/research/security/asset-encryption-modern/asset_worker_full.txt`
- `<local>/historical/research/security/asset-encryption-modern/bundle_caller_full.txt`
- `<local>/historical/research/security/asset-encryption-modern/native-samples/libEncryptorP-arm64.so`
- `data/contracts/asset-formats.md`, `data/contracts/servant-beans.md`
