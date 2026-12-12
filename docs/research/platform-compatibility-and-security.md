# Platform compatibility and security

Permissions and what they actually do, the `INTERNET` history, the signing scheme and
certificate facts, `targetSdk`/`minSdk` consequences, ABI compatibility on 64-bit-only
hardware, and the hardening question. Every key material is redacted per SPEC §8.

Pass date: 2026-12-12. Evidence tags per SPEC §5.

## 1. Redaction policy applied here

Two literal secrets were found in the artefact and are redacted to their first six
characters:

| Label | Where | Redacted value |
|---|---|---|
| asset-package AES key (the one used for the in-box servant ZIP) | referenced from resource-decryption code paths | `mikkou…` (full key withheld) |
| `def/ath.smali:9` constant `bIS` | `archived/decoded/smali_classes3/def/ath.smali:9` | `mikkou…` (full key withheld) |

Both literals are 16 characters and share the same six-character prefix, so they are
distinguished by their location rather than by the redacted text. Cipher parameters are
not secret and are recorded: AES-128, CBC mode, all-zero IV, PKCS#7 padding for the
in-box package; AES-CTR with a zero IV for the 4.x bundles
(`docs/research/asset-format-and-encryption.md` owns the verification).

Also withheld: a third-party analytics SDK `APP_ID` string constant at
`def/ath.smali:7` (value withheld — it is vendor credential material, not project
evidence).

No keystore, private key, password, token or device serial number exists in any of the
three workspaces `[verified]`. `<repo>/<local>/dependencies/tools/` contains only `apktool.jar` and
`uber-apk-signer.jar`.

## 2. Permissions and their real effect

The frozen baseline declares 36 `uses-permission` entries `[verified]`. Grouped by what
they actually buy:

### 2.1 Launcher-essential

| Permission | Real effect | Needed? |
|---|---|---|
| `com.android.launcher.permission.READ_SETTINGS` / `WRITE_SETTINGS` | read/write launcher provider state so the app can be the default home | yes for launcher mode |
| `com.mimikko.mimikkoui.permission.READ_SETTINGS` / `WRITE_SETTINGS` | the app's own signature-protected settings permissions (`WRITE_SETTINGS` is declared `signatureOrSystem`) | self-consistent |
| `BIND_APPWIDGET` | host widgets — only granted to the default launcher | yes |
| `SET_WALLPAPER`, `SET_WALLPAPER_HINTS` | set the wallpaper, set dimension hints | yes |
| `RECEIVE_BOOT_COMPLETED` | restart the launcher/assistant after reboot | yes |
| `SYSTEM_ALERT_WINDOW` | the float-ball / assistive overlay | feature-specific |
| `INTERACT_ACROSS_USERS` | multi-user aware launcher behaviour | benign, ungrantable without privilege |
| `GET_TASKS` | enumerate recent tasks | deprecated on modern Android |
| `READ_LOGS` | read other apps' logs | no longer grantable to third-party apps on modern Android |
| `MOUNT_UNMOUNT_FILESYSTEMS` | legacy external-storage mount | no longer grantable; harmless leftover |
| `REQUEST_DELETE_PACKAGES` | uninstall apps from the launcher | works via the system dialog |
| `REQUEST_INSTALL_PACKAGES` | install packages (self-update path) | stripped by the mother build, restored in v19 |
| `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` | prompt to exempt from battery optimisation | matters for a persistent assistant |
| `FOREGROUND_SERVICE` | run the assistant as a foreground service | yes |
| `WAKE_LOCK`, `VIBRATE`, `com.android.alarm.permission.SET_ALARM` | keep-awake, haptics, set system alarms | yes |

### 2.2 Data and capture

| Permission | Real effect |
|---|---|
| `READ_EXTERNAL_STORAGE` / `WRITE_EXTERNAL_STORAGE` | the app's entire local model/skin/wallpaper pipeline writes to external storage by absolute path |
| `CAMERA`, `RECORD_AUDIO` | album/camera and voice-interaction features |
| `READ_PHONE_STATE`, `CALL_PHONE` | caller-ID / call-handling surface in the launcher |
| `ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION` | weather, city picker |
| `ACCESS_NETWORK_STATE`, `ACCESS_WIFI_STATE`, `CHANGE_WIFI_STATE` | connectivity gating, "home Wi-Fi" trigger |
| `WRITE_SETTINGS` (system) | change system settings from the eye-shield / quick settings surfaces |

### 2.3 Network and self-permissions

| Permission | Real effect |
|---|---|
| `android.permission.INTERNET` | the only permission that lets the process resolve names and open sockets |
| `com.mimikko.mimikkoui.user.read` / `.write` | the app's own cross-process data permissions, used with `sharedUserId=cn.mimikko.uid.shared` |
| `com.mimikko.common.permissions.ACTION_VIEW` | a `signature`-level permission other Mimikko apps hold to invoke this one |

Note the `sharedUserId`: both the desktop app and the pure-launcher build declare
`android:sharedUserId="cn.mimikko.uid.shared"` `[verified]`, so any Mimikko app signed
with a different key cannot share that UID and cannot exchange data with the installed
official package. This is a second, independent reason a self-signed rebuild is an
island.

## 3. The `INTERNET` permission history

This is the clearest fully-verified chain in the project's history.

| Stage | `INTERNET` | Evidence |
|---|---|---|
| official 2.7.6 (2020-08-04) | **present** — official manifest carries `android.permission.INTERNET`, plus `REQUEST_INSTALL_PACKAGES` and `com.mimikko.common.permissions.ACTION_VIEW` | `[verified]` — parsed from the binary manifest string pool of the official APK |
| mother build (2023-05-01) | **absent** — all three permission strings, and the `ACTION_VIEW` `<permission>` declaration, are gone | `[verified]` — the mother's string pool contains none of the three, and its permission-like set is exactly 3 smaller |
| v01 … v18 | absent (inherited) | `[verified]` by digest: the `AndroidManifest.xml` entry is byte-identical across v01–v18 (`bf8ec60060e0`) |
| v19 | **restored** — manifest digest changes to `709c72d29c32`; decoded manifest shows `INTERNET` at line 22 and 36 `uses-permission` entries | `[verified]` |
| official 4.x | present | `[reported]` |
| official pure-launcher 1.0.1 | present | `[verified]` |

Consequences of its absence, as established by prior on-device work `[reported]`:

- Every hostname resolution fails at the kernel netd layer with
  `android_getaddrinfo failed: EPERM (Operation not permitted)`. That is not "the
  server is down"; it is "the process may not open a socket". Even a live backend would
  have been unreachable.
- The visible symptoms were the WebView error pages, the infinite spinner on the
  wallpaper list, and the `net::ERR_CACHE_MISS` announcement page.

Prior material also noted an important correction that this pass confirms: the
deletion happened in the **mother build**, not in any project patch. The mother is not a
project artefact; it arrived that way. `[verified]` by the digests above.

One stale statement to retire: an early note claimed the workspace's APKs all had
`INTERNET` count 0 and that only the 4.x sample had 1. That measurement predated the
official 2.7.6 copy entering the workspace. The official build in
`<local>/upstream/` does declare `INTERNET` `[verified]`.

The shipped network security configuration is
`<base-config cleartextTrafficPermitted="true"/>`
(`archived/decoded/res/xml/t.xml`) `[verified]`, which is why both `http://` and
`https://` base URLs work, and why a future local HTTP substitution is not blocked by
platform policy.

## 4. Signature scheme and certificates

### 4.1 Schemes present

Measured from the APK Signing Block and the `META-INF` entries `[verified]`:

| Package | v1 (JAR) | v2 block | v3 block | other block IDs |
|---|---|---|---|---|
| official 2.7.6 | `MIMIKKOU.RSA` / `.SF` | yes | no | `0x42726577` verity padding; `0x881155FF` unidentified |
| launcher 1.0.1 | `MIMIKKOU.RSA` / `.SF` | yes | no | verity padding |
| archived (v19) | `ANDROIDD.RSA` / `.SF` | yes | yes | verity padding |
| archived-rebuilt | `ANDROIDD.RSA` / `.SF` | yes | yes | verity padding |

The unidentified `0x881155FF` pair in the official build is worth a note only because it
is absent from every other package; its meaning was not established `[unverified]`.

### 4.2 Certificates

Public identity data only; no private key material is involved.

| Package | Subject | Validity | Key | Cert SHA-256 | Grade |
|---|---|---|---|---|---|
| official 2.7.6 and launcher 1.0.1 | `CN=Mimikko Technology, OU=mimikko.cn, O=mimikko.cn, L=Pudong, ST=Shanghai, C=CN` (serial `0x4ab8f03a`) | 2016-11-29 → 2041-11-23 | 2048-bit RSA, `SHA256withRSA` | `83:82:B5:A7:7E:93:C4:99:F9:00:B1:9C:03:FF:EA:5B:F8:5B:4C:18:10:86:55:51:9F:9B:E8:41:69:DE:B1:01` | `[verified]` |
| mother build | `CN=np, OU=np, O=np, L=南京, ST=江苏, C=中国` — the MT Manager bundled test certificate | — | — | `49:26:82:F8:77:60:7E:E9:9D:F2:DD:D2:BD:59:53:FD:72:7B:DF:6E:19:D3:97:DE:9D:BB:AF:D5:82:BC:AD:75` | `[verified]` |
| archived (v19) | `C=US, O=Android, CN=Android Debug` (serial `1`) | 2026-09-08 → 2056-08-31 | 2048-bit RSA | `37:71:3B:C7:07:5B:63:B3:62:3D:4B:39:70:E2:11:F7:02:C4:0C:20:A3:05:B5:E2:5F:88:BB:31:C1:BB:D2:91` | `[verified]` |
| archived-rebuilt | `C=US, O=Android, CN=Android Debug` (serial `1`) | — | — | `7D:07:CB:26:47:9B:B1:42:59:C2:DB:3C:0A:AB:2F:4F:B3:C5:1A:99:A9:5F:59:D4:BB:E9:90:2B:C7:53:77:6D` | `[verified]` |

Two facts follow directly:

1. **The official and pure-launcher packages share one certificate**, which is the
   decisive proof that the pure-launcher build is genuine: a third party did not have
   that private key. `[verified]`
2. **The v19 baseline and its rebuild were signed by two different debug keys.** The
   keystore that produced `archived.apk` is not in any workspace. Therefore no rebuild
   can be installed over an existing v19 without uninstalling it, and uninstalling
   destroys the app's local data (shared preferences, databases, extracted skins). `[verified]`

Prior documents quote the two v19-family "certificate block SHA-256" values
`88DD135E21B162A6…` and `A8671E61E4344272…`. Those are the hashes of the
`META-INF/ANDROIDD.RSA` entry bytes, not of the X.509 certificate; both reproduce
exactly `[verified]`.

There is **no way to obtain the official key**: it was never in any workspace, and the
official certificate is valid until 2041, so no re-issue path exists either. Any future
package is permanently a separate application identity. `[verified]` for absence,
`[inferred]` for the conclusion.

## 5. `targetSdk 28` / `minSdk 19` consequences

Both values come from `archived/decoded/apktool.yml`; the packaged manifest records
`compileSdkVersion="28"` `[verified]`.

At `targetSdk 28` on a modern device, the following platform behaviours are **not**
enforced, which is precisely why the app still works `[inferred]` from documented
platform policy:

| Behaviour | Introduced | Applies at targetSdk 28? | Effect on this app |
|---|---|---|---|
| Scoped storage | Android 10 (`targetSdk 29`) | no | the model/skin/wallpaper pipeline keeps writing to external storage by absolute path |
| Package visibility filtering (`<queries>`) | Android 11 (`targetSdk 30`) | no | the launcher can enumerate installed apps and icon packs without declaring queries |
| Foreground-service types | Android 14 (`targetSdk 34`) | no | `BootstrapService`, `ServantControllerService` keep running with a bare `FOREGROUND_SERVICE` |
| `POST_NOTIFICATIONS` runtime permission | Android 13 (`targetSdk 33`) | no | notification-driven features need no extra flow |
| Background activity starts | Android 10 (`targetSdk 29`) | partial — OEM restrictions still bite | occasional "nothing happened" behaviour is plausible |

`minSdk 19` (Android 4.4) has two consequences: the code and its dependencies were
compiled against a 2018-era toolchain, and every dependency is pinned to a version that
still supported API 19 — which is why the bundled libraries look old. It is not itself a
compatibility problem on modern devices. `[inferred]`

Raising `targetSdk` is not a manifest edit. Scoped storage alone would break the
external-storage pipeline, and the file layer that would have to be rewritten is exactly
the decompiled-but-unnameable code discussed in
`docs/research/modernization-feasibility.md` §4. `[inferred]`

## 6. ABI and native-library compatibility

`<local>/dependencies/lib/` contains two ABI directories and ten `.so` files `[verified]`:

```
armeabi-v7a/  libBugly.so  libpingpp.so  librsjni.so  libRSSupport.so  libweibosdkcore.so
x86/          libBugly.so  libpingpp.so  librsjni.so  libRSSupport.so  libweibosdkcore.so
```

There is no `arm64-v8a`. There is also no `Live2D` native library of any kind — the
renderer is pure Java `jp.live2d` Cubism 2.x `[verified]`. So the 32-bit constraint is
about crash reporting (Bugly), the payment SDK (Ping++), the RenderScript JNI bridge
(`librsjni`, `libRSSupport`) and the Weibo SDK; it has nothing to do with rendering.
Library attribution re-verified by ASCII scan of all ten files for the strings `Bugly`,
`pingpp`, `RenderScript`, `rsjni`, `weibo`; no file contains `sqlite`, `requery` or
`Live2D` `[verified]`. This settles the open question from prior material.

On a device with only 64-bit ABIs the install fails at the ABI filter, before any code
executes `[inferred]`. Prior work records one installation on a device with 32-bit support
`[reported]`. This is not a [support matrix](../development/build-and-test.md#product-runtime-evidence) for the reconstructed app.

Nothing in the artefact can lift this: the archived native libraries have no native
source available and are not this project's code to rebuild. Options are to keep a
32-bit-capable device, to drop those SDKs (a code change with reach into payment and
crash reporting), or to abandon this APK as the runtime. `[inferred]`

## 7. Hardening and tamper detection — the open risk

Prior material named "does the APK have integrity verification?" as the top open risk,
because it was never checked. It was investigated this pass. The result is that the risk
is **real but much narrower than stated**.

### 7.1 What was checked, and what was found

| Check | Method | Result |
|---|---|---|
| commercial packers / dex shells | byte-scan all four APKs for `libjiagu`, `StubShell`, `com/qihoo`, `com/ali/mobisecenhance`, `bangcle`, `SecShell`, `libDexHelper`, `libshella`, `libexec.so`, `mobisec`, `SecNeo`, `libnesec`, `tencent/StubApp` | **zero hits in all four** `[verified]` |
| application entry point | read `AndroidManifest.xml` and the application class | `android:name="com.mimikko.common.App"`, extending `AppLifeApplication`, whose `attachBaseContext` does `MultiDex.install(...)` then a normal `ApplicationDelegate` bootstrap. No reflective dex loading, no stub indirection `[verified]` |
| `debuggable` gating | grep app code for `FLAG_DEBUGGABLE` / `isDebuggable` / `"debuggable"` | **no hits** `[verified]` |
| signature-API usage | grep `getPackageInfo` / `GET_SIGNATURES` / `signatures` inside `com.mimikko.*` and `def/` | 10 files: the `def/amf` cluster (`amf`, `amf$1`, `amf$a`, `amf$b` — `ApkSignatureSchemeV2Verifier`) plus six helpers, `def/asf` (`Utils`), `def/asr` (`AppInfo`), `def/avq` (`ResolverUtil`), `def/bfi` (`IconPackHelper`), `def/bgp` (`AppUtils`), `def/gj` (`PackageUtils`). The `def/amf*` cluster is only referenced by its own siblings (`ama`, `amd`, `ame`) and by nothing in `com.mimikko.*` `[verified]` |
| startup path | read `App.onCreate` | logs a tag, stores a static self-reference, calls `super.onCreate()`, registers an activity-lifecycle callback. Nothing else `[verified]` |

Interpretation: the `def/amf*` cluster is the bundled AndroidX `ApkSignatureSchemeV2Verifier`
machinery, and it is only used by adjacent launcher helper classes for reading *other*
apps' packages (icon packs, labels) — not for verifying this app's own signature
`[inferred]`.

### 7.2 The strongest evidence is empirical

Nineteen rebuilt, self-signed packages exist. At least one of them (v19) was installed
and observed running on a real device, and its failures were behavioural, not
startup-blocking `[reported]`. A signature-based kill switch or a startup integrity
check would have prevented that. So a **startup-blocking** integrity check can be
considered ruled out in practice. `[reported]`, reinforced by §7.1.

### 7.3 What remains genuinely open

| Residual risk | Why it cannot be closed here |
|---|---|
| integrity checks inside the 10 native libraries (`libBugly`, `libpingpp`, `libRSSupport`, `libweibosdkcore`) | no disassembly was performed; any of them could compare a hash or a signer |
| a *selective* check that only fires on paths never exercised (payment, VIP purchase, OAuth) | those paths were never run in a modified build |
| a server-side integrity beacon | not assessed; current service availability is unknown |
| the app has never been exercised after modifying the exchange or verification paths | no device run this pass |

Recommended handling: treat the risk as "unlikely on any path the project has used, and
untested on the paths it has not". Lower than prior framing, not zero. `[inferred]`

A related consequence falls out of §2.3 and §4.2: because the package has a
`sharedUserId` and is signed with a throwaway debug key, a rebuilt package not only
cannot be upgraded in place — it also cannot share data with any other Mimikko app
installed on the same device.

## 8. Summary of what a reader should take away

1. The app is a launcher, so its permission set is dominated by launcher and storage
   needs; the network permission was restored in the patch lineage, not proof of a working service.
2. No packer, no shell, no `debuggable` gate, and no evidence of an app-level
   signature check. The remaining hardening risk is in third-party native code.
3. The signing story is a dead end by construction: different key, different identity,
   shared UID blocked, no upgrade path.
4. The 32-bit ABI constraint comes from the libraries in §6, including RenderScript and Weibo, not from an ORM or the Java Live2D renderer.
5. Treat `targetSdk 28` as an archived input. Test behavior changes when targeting another platform; do not copy it into a support promise.

## Sources

- `<repo>/archived/decoded/AndroidManifest.xml` (lines 2–45; `INTERNET` at line 22, `<application>` at line 45)
- `<repo>/archived/decoded/apktool.yml` (`minSdkVersion` / `targetSdkVersion`, `versionCode`, `versionName`)
- `<repo>/archived/decoded/res/xml/t.xml` (cleartext traffic permitted)
- `<repo>/archived/decoded/smali_classes3/def/ath.smali` (`:7`, `:9`, `:11`)
- `<repo>/archived/decoded/smali/com/mimikko/common/App.smali`, `smali/com/mimikko/mimikkoui/toolkit/applife/AppLifeApplication.smali`
- `<repo>/archived/decoded/smali_classes3/def/amf*.smali`, `def/ama.smali`, `def/amd.smali`, `def/ame.smali`, `def/asf.smali`, `def/asr.smali`, `def/avq.smali`, `def/bfi.smali`, `def/bgp.smali`, `def/gj.smali`
- `<repo>/<local>/dependencies/lib/armeabi-v7a/**`, `<local>/dependencies/lib/x86/**`
- `<repo>/<local>/upstream/official-2.7.6/兽耳桌面_官方原版_2.7.6.apk` (manifest string pool, `META-INF/MIMIKKOU.RSA`, signing block)
- `<repo>/<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` (same)
- `<repo>/<local>/baseline/archived.apk`, `archived-rebuilt.apk` (`META-INF/ANDROIDD.RSA`, signing blocks, `sign.log`, `sign-embedded.log`)
- `<workspace>/旧版线_4.0.1/00_APK更新记录/01_母本/app.apk` (`META-INF/CERT.RSA`, manifest string pool)
- `<repo>/<local>/historical/research/security/manifest_report.txt` (mother-build manifest and certificate dump, lines 200–203)
- `<repo>/<local>/historical/research/launcher/官方纯净版_MimikkoUI1.0.1_取证与评估.md` (`pure-launcher forensics`, lines 20–56)
- `<repo>/<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` (`network-failure root cause`, lines 9–64, 97–108)
- `<repo>/<local>/historical/docs-planning/README_v19_改造可行性.md` (`v19 feasibility`, §1.2, §1.5, §2, §7)
- `<repo>/<local>/historical/docs-planning/工程现状报告_给高级模型.md` (`engineering status report`, §2, §6.1)
- `<repo>/<local>/historical/research/upstream/母本来源取证_官方原版对质与联网权限丢失.md` (`mother-build provenance`, §2, §3)
- Scratch: `<local>/_scratch/B2/hardening.py`, `<local>/_scratch/B2/sigblock.py`, `<local>/_scratch/B2/axml_pool.py`, `<local>/_scratch/B2/certs/`
