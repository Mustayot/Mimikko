# Archived v19 implementation

`archived/` holds the frozen implementation of the modified application build that
this project refers to as **v19**. It is an apktool decode of a real APK: smali
bytecode, resources, native libraries and assets, with no Java sources and no
Gradle project. It is kept because it is the only executable artifact of the
reverse-engineering work, and because it is the regression baseline that any
future change has to match.

Nothing here is upstream source code. Nothing here is MIT-licensed original work.
It is third-party application material, kept for interoperability research under the
constraints recorded in `../THIRD_PARTY_NOTICES.md`.

## What this directory contains

| Path | Content | File count | Notes |
|---|---|---|---|
| `decoded/` | apktool project root: `smali/`, `smali_classes2/`, `smali_classes3/`, `smali_classes4/`, `res/`, `assets/`, `lib/`, `META-INF/`, `original/`, `unknown/`, `kotlin/`, `AndroidManifest.xml`, `apktool.yml` | 18,663 | 187.12 MB. The only directory you build from. |
| `framework/1.apk` | apktool framework cache extracted from the target ROM | 1 | Regenerable. Excluded from version control. |
| `<local>/dependencies/tools/apktool.jar`, `<local>/dependencies/tools/uber-apk-signer.jar` | toolchain copies left over from the historical workspace | 2 | Superseded by `../tools/build/provision-toolchain.ps1`. Excluded from version control. |
| `rebuild.cmd`, `build1.py`, `install.cmd` | superseded build and install scripts | 3 | Retired, see [Retired scripts](#retired-scripts). |

All counts are `[verified]` on 2026-12-12 by recursive file enumeration of the
archived tree.

## Lineage

The build carries three different version stories at once. This is the part most
likely to be misread, so it is stated explicitly.

| Stage | Identity | Evidence |
|---|---|---|
| Upstream release | `versionName=2.7.6`, `versionCode=8894`, signed `CN=Mimikko Technology`, certificate not valid before 2016-11-29 | `[verified]` manifest attributes `platformBuildVersionCode="8894"` / `platformBuildVersionName="2.7.6"` inside `decoded/AndroidManifest.xml`, and the signer certificate decoded from the upstream APK |
| Repack (the "mother build") | renaming, `versionName` raised to `4.0.1`, `versionCode` to `114514`, five launcher icons replaced, three permissions removed, re-signed with a locally generated debug key | `[reported]` by the prior engineering status report; the resulting values are visible in `decoded/apktool.yml` (`versionCode: 114514`, `versionName: 4.0.1`) and in the debug-key signature of `../<local>/baseline/archived.apk` `[verified]` |
| v19 | the mother build plus successive payload patches, with `android.permission.INTERNET` restored | `[verified]` `INTERNET` is present in `decoded/AndroidManifest.xml`; the whole payload reproduces byte for byte from this tree (see [Verification](#verification-procedure-and-current-result)) |

Practical consequence: the `4.0.1` / `114514` pair is a local edit, not an upstream
release number. The DEX payload under it is the 2020 upstream bytecode.

## Tracked in Git versus supplied from a toolchain

### Tracked in Git

The whole of `decoded/` is tracked: all smali trees, `res/`, `assets/` (including
the character bundle), `lib/`, `META-INF/`, `original/`, `unknown/`, `kotlin/`,
`AndroidManifest.xml` and `apktool.yml` — 18,663 files, 187.12 MB. It is the
complete tree the shipped APK was decoded from, and it is what `rebuild.ps1`
assembles.

Two of those inputs used to be excluded and are now tracked, because a clone has to
be able to rebuild and to compare against the baseline
(`../docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md`):

| Input | Size | How it is identified |
|---|---|---|
| `decoded/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` | 49,705,224 bytes | SHA-256 `38c4f3a33cbe079b5c01ff55f4135dea4ccd58f5b7e9806e98b1b07da34f60a80`; `rebuild.ps1` checks the size exactly |
| `decoded/lib/` — ten `.so` files, `armeabi-v7a` and `x86` | 2,610,580 bytes | Per-file SHA-256 values in `../docs/development/external-assets-and-dependencies.md` §6.3; ELF32 assertions in `../tests/build/Test-ArchivedDecoded.ps1` |

### Inputs that stay out of version control

| Input | Why it is not tracked | Where the build looks for it |
|---|---|---|
| `framework/1.apk` in this directory | regenerable apktool framework cache; the tracked copy lives at `../dependencies/framework/1.apk` | `../dependencies/framework/1.apk`, then `<local-archive>/dependencies/framework/1.apk` |
| `apktool.jar`, `uber-apk-signer.jar` | third-party binaries; pinned and hash-checked instead of republished | `../tools/build/provision-toolchain.ps1` cache, or any path passed to `-ApktoolJar` / `-SignerJar` |
| Android platform-tools | only needed for `adb install`, not for the build | `../tools/build/provision-toolchain.ps1` cache |
| `rebuild.cmd`, `build1.py`, `install.cmd` in this directory | retired; superseded by `../tools/build/*.ps1` | not needed |

`<local-archive>` is the local archive root outside Git. By default the build
resolves it as the sibling directory `../Mimikko-local` of the repository; override
it with `-LocalArchive <path>` or the environment variable `MIMIKKO_LOCAL_ARCHIVE`.
No path is hardcoded anywhere in the build scripts, and with the payload now tracked
the archive is a fallback rather than a prerequisite.

The character bundle is a hard precondition, not a nicety: `rebuild.ps1` refuses to
build when it is missing, because an APK built without it has a different entry set
and is therefore not comparable to the baseline. The size is also checked, so a
truncated copy fails loudly instead of producing a plausible-looking APK.

## Toolchain versions required

| Component | Version | Verification |
|---|---|---|
| JDK | Temurin 17.0.20.1+1 (OpenJDK 17) | `[verified]` `java -version` on 2026-12-12; apktool 2.9.3 requires a JDK, and the archived build was produced with JDK 17 |
| apktool | 2.9.3 | `[verified]` `apktool --version`, and `decoded/apktool.yml` records `version: 2.9.3` |
| apktool.jar SHA-256 | `7956EB04194300CE0D0A84AD18771EEBC94B89FB8D1DDCCE8EA4C056818646F4` | `[verified]` two independent byte-identical copies hashed on 2026-12-12 |
| uber-apk-signer | 1.3.0 | `[verified]` `--version`; it bundles zipalign 33.0.2 so no SDK build-tools are required |
| uber-apk-signer.jar SHA-256 | `E1299FD6FCF4DA527DD53735B56127E8EA922A321128123B9C32D619BBA1D835` | `[verified]` two independent byte-identical copies hashed on 2026-12-12 |
| Android platform-tools | 37.0.1 | `[verified]` `source.properties`; optional, `adb` only |
| PowerShell | Windows PowerShell 5.1.26100.7920 | `[verified]` every script in `../tools/build/` and `../tests/build/` was executed on this host. PowerShell 7 was not available on the verification host, so the scripts are written to run on both editions but only 5.1 is proven |

The apktool and uber-apk-signer archives were not re-downloaded during verification
because the verification host had no network access `[verified]`. Their pinned hashes
describe the exact bytes that reproduce the result below. Whether the same bytes are
still served at the upstream release URLs is `[unverified]`.

## How to build

```powershell
# 1. Provision the pinned toolchain into a git-ignored cache.
pwsh -File tools/build/provision-toolchain.ps1

# 2. Build. JDK comes from -JavaHome or JAVA_HOME; nothing else is taken from the
#    environment. -StageAssets copies the excluded character bundle into the tree.
pwsh -File tools/build/rebuild.ps1 -StageAssets

# 3. Sign. The keystore must live outside the repository; the script refuses
#    otherwise. Passwords come from the environment, never from a file in the repo.
$env:MIMIKKO_KEYSTORE         = '<keystore-path-outside-repo>'
$env:MIMIKKO_KEYSTORE_ALIAS   = 'mimikko-archived-debug'
$env:MIMIKKO_KEYSTORE_PASS    = '<secret>'
pwsh -File tools/build/sign-apk.ps1 -Apk tools/build/.cache/out/v19-unsigned.apk

# 4. Compare the result against the baseline.
pwsh -File tools/build/verify-build.ps1 `
  -ReferenceApk <local>/baseline/archived.apk `
  -CandidateApk tools/build/.cache/out/signed/v19-unsigned-aligned-signed.apk
```

Conventions enforced by the scripts: no drive letters, no user-profile paths, no
credentials in the repository, and no keystore lookup inside the repository. Signing
material is only accepted from `-Keystore` or `MIMIKKO_KEYSTORE`, and a keystore that
resolves inside the working tree is rejected with an explanatory error.

### Build intermediate cleanup

apktool 2.9.x writes its intermediates into `<project>/build/` - 2,340 files,
including a 21.8 MB `resources.zip`. The archived tree is a frozen artifact, so
`rebuild.ps1` records whether that directory already existed and removes it again
when the run created it (`intermediate_dir=REMOVED-AFTER-BUILD`). A build/ directory
that existed before the run is never touched. `[verified]` the tree returns to
exactly 18,663 files after every build.

## Verification procedure and current result

`verify-build.ps1` compares two APKs entry by entry: name sets both ways, SHA-256 per
entry, entry counts, the `META-INF/MANIFEST.MF` digest list, and the X.509
certificate fingerprint of every `META-INF/*.RSA`. Payload differences fail the
comparison; signature differences are reported separately because a rebuild signed
with a different key is the normal case (`-SignaturePolicy Expected`, `Strict`,
`Ignore`).

Result of the clean build performed on 2026-12-12 `[verified]`:

| Step | Command | Outcome |
|---|---|---|
| Rebuild | `rebuild.ps1` with JDK 17, apktool 2.9.3, `--force-all` | exit 0, 118.7 s, `v19-unsigned.apk` 77,765,294 bytes |
| Sign | `sign-apk.ps1` with a freshly generated debug keystore stored outside the repo | exit 0, `v19-aligned-signed.apk` 77,954,996 bytes, signature verified `[v1, v2, v3]` |
| Compare | `verify-build.ps1 -ReferenceApk <local>/baseline/archived.apk` | `result=PASS` |

| Comparison fact | Value |
|---|---|
| Entries in reference | 2,393 |
| Entries in candidate | 2,393 |
| Entries only in reference | 0 |
| Entries only in candidate | 0 |
| Payload entries with different content | **0** |
| `META-INF/MANIFEST.MF` SHA-256, both sides | `8ea388f69984907b0645907a879c757017b6e71df85ebd3d506e8b015881696a` |
| Signature entries only in reference | `META-INF/ANDROIDD.RSA`, `META-INF/ANDROIDD.SF` |
| Signature entries only in candidate | `META-INF/MIMIKKO-.RSA`, `META-INF/MIMIKKO-.SF` |
| Reference signer certificate SHA-256 | `37713bc7075b63b3623d4b3970e211f702c40c20a305b5e25f88bb31c1bbd291` |
| Candidate signer certificate SHA-256 | `5184446e25eca0b61563758cf55b7a0fc994e49c826c31a9b6f18e716ad982a9` |

Reading: the payload is byte-identical, and the only difference is the signing block.
The equal `MANIFEST.MF` hash is independent confirmation, because the signer derives
that file from the whole payload.

Cross-checks that were also run `[verified]`:

| Check | Result |
|---|---|
| Two independent rebuilds compared with each other | 2,390 vs 2,390 entries, 0 payload differences - apktool output is payload-deterministic |
| `archived.apk` vs `archived-rebuilt.apk` (the historical pair) | 2,393 vs 2,393, 0 unique entries, one differing signature entry `META-INF/ANDROIDD.RSA`, `ANDROIDD.SF` and `MANIFEST.MF` identical |
| Negative control: `archived.apk` vs the upstream 2.7.6 APK | 4,658 unexpected differences, exit code 2 - the comparator does not pass everything |

The claim inherited from the prior status report - "2,393 vs 2,393 entries, 0
one-sided entries, exactly one content-hash difference, `META-INF/ANDROIDD.RSA`" - is
therefore `[verified]` for the historical pair. One refinement: the two packages were
signed with two *different* keys that happen to share the subject `CN=Android Debug`,
so the difference is not a certificate name but different key material, which is why
only the `.RSA` block differs while the `.SF` digest list does not.

What is **not** reproducible at file level: the SHA-256 of the APK file itself. Two
rebuilds of identical input produced `c806ab71...` and `4e139be1...` unsigned, and three
signings produced three different signed hashes, because zip entry timestamps and the
signature block are not deterministic. Equivalence has to be judged entry by entry,
which is exactly what `verify-build.ps1` does.

Two fingerprints quoted by the prior status report could not be reproduced: the
"original v19 certificate `88DD135E...`" and the "rebuilt certificate `A8671E61...`" match
neither the MD5, SHA-1 nor SHA-256 of any certificate in the workspace. The measured
values are the ones in the table above. The prior figures are `[unverified]`; do not
reuse them.

## Measured facts about the decoded tree

| Property | Value | Evidence |
|---|---|---|
| `package` | `com.mimikko.mimikkoui` | `[verified]` `decoded/AndroidManifest.xml` |
| `versionCode` / `versionName` | `114514` / `4.0.1` | `[verified]` `decoded/apktool.yml` |
| `minSdkVersion` / `targetSdkVersion` | `19` / `28` | `[verified]` `decoded/apktool.yml` (`sdkInfo`); apktool 2.9.3 strips `<uses-sdk>` from the manifest and stores it here |
| `compileSdkVersion` | `28` (codename `9`) | `[verified]` `decoded/AndroidManifest.xml` |
| `platformBuildVersionCode` / `Name` | `8894` / `2.7.6` | `[verified]` `decoded/AndroidManifest.xml` |
| apktool version recorded | `2.9.3` | `[verified]` `decoded/apktool.yml` |
| `apkFileName` | `app.apk` | `[verified]` `decoded/apktool.yml` |
| `forcedPackageId` | `127` | `[verified]` `decoded/apktool.yml` |
| framework id | `1` | `[verified]` `decoded/apktool.yml` (`usesFramework.ids`) |
| smali files | 6,650 + 6,078 + 3,431 + 1 = **16,160** | `[verified]` recursive count |
| `res/` files / directories | 2,353 / 74 | `[verified]` recursive count |
| `assets/` files | 49 with the character bundle, 48 without | `[verified]` recursive count |
| `lib/` files | 10 | `[verified]` recursive count |
| `META-INF/services/` files | 15 | `[verified]` recursive count |
| `original/` files | 66, including the preserved `META-INF/CERT.RSA`, `CERT.SF`, `MANIFEST.MF` | `[verified]` recursive count |
| `unknown/` files | 2 (`androidsupportmultidexversion.txt`, `okhttp3/internal/publicsuffix/publicsuffixes.gz`) | `[verified]` `apktool.yml` `unknownFiles` and directory listing |
| `kotlin/` files | 6 `.kotlin_builtins` | `[verified]` recursive count |

### Declared permissions

`decoded/AndroidManifest.xml` declares 36 `<uses-permission>` entries `[verified]`:

```text
android.permission.INTERACT_ACROSS_USERS
android.permission.REQUEST_DELETE_PACKAGES
com.android.launcher.permission.READ_SETTINGS
com.android.launcher.permission.WRITE_SETTINGS
android.permission.READ_EXTERNAL_STORAGE
com.mimikko.mimikkoui.permission.READ_SETTINGS
com.mimikko.mimikkoui.permission.WRITE_SETTINGS
android.permission.WRITE_EXTERNAL_STORAGE
android.permission.READ_PHONE_STATE
android.permission.WRITE_SETTINGS
android.permission.CALL_PHONE
android.permission.SET_WALLPAPER
android.permission.SET_WALLPAPER_HINTS
android.permission.BIND_APPWIDGET
android.permission.RECEIVE_BOOT_COMPLETED
android.permission.ACCESS_NETWORK_STATE
android.permission.ACCESS_WIFI_STATE
android.permission.INTERNET
android.permission.CHANGE_WIFI_STATE
android.permission.ACCESS_FINE_LOCATION
android.permission.ACCESS_COARSE_LOCATION
android.permission.SYSTEM_ALERT_WINDOW
android.permission.READ_LOGS
android.permission.GET_TASKS
com.mimikko.mimikkoui.user.read
com.mimikko.mimikkoui.user.write
android.permission.WAKE_LOCK
android.permission.VIBRATE
com.android.alarm.permission.SET_ALARM
android.permission.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS
android.permission.MOUNT_UNMOUNT_FILESYSTEMS
android.permission.REQUEST_INSTALL_PACKAGES
com.mimikko.common.permissions.ACTION_VIEW
android.permission.CAMERA
android.permission.RECORD_AUDIO
android.permission.FOREGROUND_SERVICE
```

It also declares 6 custom permissions `[verified]`:

| Name | Protection level |
|---|---|
| `com.mimikko.mimikkoui.permission.READ_SETTINGS` | `normal` |
| `com.mimikko.mimikkoui.permission.WRITE_SETTINGS` | `signatureOrSystem` |
| `com.mimikko.mimikkoui.permission.INSTALL_SHORTCUT` | `dangerous` |
| `com.mimikko.mimikkoui.user.read` | `normal` |
| `com.mimikko.mimikkoui.user.write` | `dangerous` |
| `com.mimikko.common.permissions.ACTION_VIEW` | `signature` |

`android.permission.INTERNET` is present, which is what makes the v19 line different
from its immediate predecessor. `[verified]` the permission is in the manifest and the
rebuilt APK reproduces it.

## Native libraries and the ABI gap

The payload ships five native libraries in two 32-bit ABIs and nothing else
`[verified]` by ELF header inspection:

| Library | Origin | Loaded by | ABI coverage |
|---|---|---|---|
| `libBugly.so` | Tencent Bugly crash reporting; embedded strings `POWERED BY bugly.qq.com`, `printBuglySoArch` | `com.tencent.bugly.crashreport.crash.jni.NativeCrashHandler`, string `"bugly"` | `armeabi-v7a`, `x86` |
| `libpingpp.so` | Ping++ payment SDK; built with NDK r20 (clang 8.0.7) | `com.pingplusplus.android.crypto.Crypt.<clinit>`, string `"pingpp"` | `armeabi-v7a`, `x86` |
| `librsjni.so` | AOSP RenderScript JNI bridge; strings `android/support/v8/renderscript/RenderScript`, `RenderScript JNI` | framework RenderScript runtime, on demand | `armeabi-v7a`, `x86` |
| `libRSSupport.so` | AOSP RenderScript CPU reference implementation; mangled `android::renderscript::Allocation*` symbols | `librsjni.so` via `dlopen` | `armeabi-v7a`, `x86` |
| `libweibosdkcore.so` | Sina Weibo SDK; symbol `Java_com_sina_weibo_sdk_net_HttpManager_calcOauthSignNative`, built with GCC 4.6 (2012) | no reachable Java caller in this DEX | `armeabi-v7a`, `x86` |

Every one of the ten files is `ELF32` and `ET_DYN`; there is no `arm64-v8a` directory
and no 64-bit ELF anywhere `[verified]`. Consequences:

- A device with a 64-bit-only userspace and no 32-bit compatibility layer cannot
  install this APK at all. Nothing in the project can fix that: 64-bit builds of
  Bugly, Ping++ and the Weibo SDK would have to come from their vendors.
- All ten files must be kept for the build to stay equivalent to the baseline, even
  the two whose Java side is not reachable. `apktool b` copies `lib/` verbatim, and
  dropping any of them changes the entry set.
- The Live2D engine is **not** one of these libraries. The Cubism runtime in this
  build is pure Java (`live2d` appears in 2,646 smali files); there is no Live2D
  native library in the payload `[verified]`. The 32-bit constraint and the Live2D
  engine are unrelated problems, contrary to a reading that lumps them together.

## What cannot be reproduced, and why

| Item | Why not |
|---|---|
| A signature that updates the baseline in place | The baseline's signing key was generated locally on 2026-09-08 under subject `CN=Android Debug` and the private key is not in the workspace. `[verified]` `<local>/baseline/archived.apk` carries certificate `37713bc7...`; nothing in the project holds its key. |
| `<local>/baseline/archived-rebuilt.apk` bit for bit | The historical rebuild was signed with a debug keystore that lived in a personal profile directory (`<user-dir>/.android/debug.keystore`). `[verified]` from the preserved `sign.log`; the path is redacted here on purpose. |
| A file-level SHA-256 for any build | Zip entry timestamps and the signature block are not deterministic. Entry-level equivalence is reproducible; whole-file hashes are not. See the numbers above. |
| `lib/` 64-bit variants | Vendor binaries; sources are not available. `[verified]` absence of any `arm64-v8a` payload anywhere in the workspace. |
| The original `debug.keystore` from the historical build | Excluded from the workspace by the signing-credential policy. `[reported]`; the current tree contains no keystore `[verified]`. |
| Provenance of `framework/1.apk` | It is an apktool framework cache extracted from the target device system image; the exact source image and build fingerprint are not recorded. Regenerable by re-running `apktool if` against the same ROM, which is not in the workspace. `[unverified]` |
| The upstream `mimikko.cn` services | Out of scope for this directory; recorded here only so nobody expects the rebuilt APK to reach a live backend. |

## Retired scripts

Three scripts from the historical workspace are kept in this directory as evidence and
are **not** part of the build chain. They are superseded by `../tools/build/`.

| Script | What it actually did | Why it is retired |
|---|---|---|
| `rebuild.cmd` | `cd` to its own directory, locate a JDK by trying `..\tools\jdk`, `tools\jdk`, `JAVA_HOME`, then `PATH`, then run `apktool b --force-all decoded -p framework -o out-<random>\v19.apk` and sign it in place with the bundled uber-apk-signer debug key. Relative paths, structure-aware, correct for the tree as it was. | It signs with whatever debug key the signer finds, so it silently produces a differently signed APK every time; it requires a `<local>/dependencies/jdk` or `<local>/dependencies/tools/apktool.jar` layout that version control does not provide; it leaves apktool's `build/` intermediates and an `out-<random>` directory behind; and it has no precondition checks, so a missing character bundle would be silently baked into a wrong APK. |
| `build1.py` | Tagged release builder: takes a version tag argument, runs apktool with `--force-all`, signs, and moves the result to `mimikkoui_<tag>.apk`. Its own comments warn that `--force-all` must never be removed because stale `classesN.dex` reuse produced `VerifyError` builds. | Hardcodes `root = Path('<workspace>')` and writes into the historical workspace's directory tree, so it cannot run anywhere else. The working knowledge it encodes - always pass `--force-all` - is carried forward in `../tools/build/rebuild.ps1`, which passes the flag by default. |
| `install.cmd` | Device installer menu, not a build script: maps historical version tags to APK files under the old workspace, then `adb install -r`, force-stop and cold-launch the package. Also dumps the crash buffer to a log file. | Hardcodes `ROOT=<workspace>`, an APK directory that no longer exists and a device package path. Nothing in it belongs to a reproducible build; device workflows are out of scope for this directory. |

The working knowledge worth keeping from these three is small and now lives in the new
scripts: `--force-all` is mandatory, apktool must be given the framework directory
explicitly, signing needs an external keystore, and the payload must be verified
against the baseline before it is called a rebuild.

## Excluded as junk

A full scan of `decoded/` found `[verified]`: no zero-byte files, no `.DS_Store`,
`Thumbs.db` or `desktop.ini`, no editor backups (`*.orig`, `*.bak`, `*.rej`, `*.tmp`,
`*~`, `*.swp`), no `.git`, `.gradle`, `node_modules` or `__pycache__`, no stray `.apk`,
`.jar`, `.dex` or `.idsig` files, no `build/` residue, and no duplicate implementation
trees inside the project root. Directories named `cache` under `okhttp3/`,
`com/umeng/...` and `io/requery/` are Java packages, not build caches.

Two real findings came out of the audit:

1. **apktool intermediates.** Any `apktool b` run against this tree creates
   `<decoded>/build/` with 2,340 files and a 21.8 MB `resources.zip`. This was observed
   first-hand during the verification build and the directory was removed again;
   `rebuild.ps1` now performs that cleanup automatically. Nothing in the tree had it
   at inventory time.
2. **Historical logs sitting next to the baseline APKs.** `<local>/baseline/`
   contains `build.log`, `sign.log` and `sign-embedded.log` alongside the two APKs.
   These are evidence, not junk: they record the apktool version of the historical
   rebuild and the keystore that signed it. They must not be deleted, and they must
   not be committed either, because `sign.log` contains a personal account path.
   Whether they stay with the baseline or are archived separately is a decision for the
   lead.

## Tests

`../tests/build/` contains offline smoke tests that guard this tree:

```powershell
pwsh -File tests/build/run-all.ps1
```

- `Test-ArchivedDecoded.ps1` asserts the structural invariants listed above - required
  files and directories, smali counts per dex directory, resource and asset counts,
  manifest package and SDK values, `apktool.yml` scalars, the exact native ABI set,
  ELF32-ness of every `.so`, and the absence of junk. 73 checks.
- `Test-VerifyBuild.ps1` exercises `verify-build.ps1` against the archived baseline
  pair, and asserts that `Strict` mode really does fail on a signature difference.
  11 checks, or a documented skip when the baseline APKs are not present.

Both suites pass on the current tree `[verified]`.

## Sources

- `archived/decoded/AndroidManifest.xml` - package, `compileSdkVersion`,
  `platformBuildVersion*`, 36 `<uses-permission>` and 6 `<permission>` declarations.
- `archived/decoded/apktool.yml` - apktool version, `sdkInfo`, `versionInfo`,
  `forcedPackageId`, `usesFramework.ids`, `unknownFiles`, `doNotCompress`.
- `<local>/historical/archived-scripts/rebuild.cmd`, `<local>/historical/archived-scripts/build1.py`, `<local>/historical/archived-scripts/install.cmd` - retire reasons.
- `<local>/dependencies/lib/armeabi-v7a/*.so`, `<local>/dependencies/lib/x86/*.so` - ELF headers
  and embedded strings used to attribute each library.
- `archived/decoded/smali*/**` - `const-string "bugly"`, `const-string "pingpp"`,
  `smali_classes3/def/bhz.smali` (`RenderScript.create`), and the absence of any
  `com.sina.weibo.sdk.net` class.
- `<local>/baseline/archived.apk`, `<local>/baseline/archived-rebuilt.apk` -
  comparison results and signer certificates.
- `<local>/baseline/build.log`, `<local>/baseline/sign.log`,
  `<local>/baseline/sign-embedded.log` - historical apktool version and keystore
  source (path redacted).
- `tools/build/provision-toolchain.ps1`, `tools/build/rebuild.ps1`,
  `tools/build/sign-apk.ps1`, `tools/build/verify-build.ps1` - build chain.
- `tests/build/Test-ArchivedDecoded.ps1`, `tests/build/Test-VerifyBuild.ps1`,
  `tests/build/run-all.ps1` - invariants and comparison smoke tests.
