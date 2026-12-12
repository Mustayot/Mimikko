# External assets and dependencies

## 1. Two kinds of external input

The [legacy rebuild](build-and-test.md#legacy-reproduction) uses **provisioned tools** and **preserved inputs**. The latter are tracked on the existing private remote under [ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md). The optional local archive holds historical and excluded material. Do not add a second copy or treat these as product dependencies.

## 2. Toolchain requirements

| Tool | Version | Needed for | Source | Verification | Regenerable |
|---|---|---|---|---|---|
| JDK | Eclipse Temurin **17.0.20.1+1** `[verified]` | Running apktool, the signer and jadx. apktool 2.9.3 does not run on Java 8 | Adoptium release of the corresponding tag | `java -version`; `provision-toolchain.ps1 -JavaHome <dir>` reports the resolved executable and version | Reinstall |
| apktool | **2.9.3** `[verified]` | `apktool b archived/decoded` — the rebuild | `https://github.com/iBotPeaches/Apktool/releases/download/v2.9.3/apktool_2.9.3.jar` | SHA-256 `7956eb04194300ce0d0a84ad18771eebc94b89fb8d1ddcce8ea4c056818646f4` (23,254,968 bytes) `[verified]` | Re-download; also still present as the legacy local copy `<local>/dependencies/tools/apktool.jar` in a pre-cleanup tree |
| uber-apk-signer | **1.3.0** `[verified]` | zipalign + sign the rebuilt APK | `https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar` | SHA-256 `e1299fd6fcf4da527dd53735b56127e8ea922a321128123b9c32d619bba1d835` (3,208,194 bytes) `[verified]` | Re-download |
| Android SDK platform-tools | **37.0.1** `[verified]` | `adb` for device work only — **not** needed by the build or the signing step | `https://dl.google.com/android/repository/platform-tools_r37.0.1-win.zip` | `adb.exe` hash pinned inside the provisioner; the *archive* hash is not pinned (`[verified]`, see §9) | Re-download |
| jadx | **1.5.1** `[verified]` | Producing the Java trees in the local archive; not needed for the build | jadx release `1.5.1` | SHA-256 `dc717e51c08d31a66357933c8d4896755d7c4939745e03aefd02427041f9aa53` (126,980,139 bytes) `[verified]` for `jadx-1.5.1-all.jar` | Re-download |

## 3. Archive payload requirements

Historical measurements [reported]. Tracked paths take precedence over older archive names. The signed comparison copy and raw decompiler output are external. See the [reference index](../../reference/README.md) for the tracked, renamed reading aid.

| Item | Size | SHA-256 | Needed for | Where it comes from | Regenerable by |
|---|---|---|---|---|---|
| `archived/decoded/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` (first-party character bundle) | 49,705,224 B (47.4 MB) `[verified]` | `38c4f3a33cbe079b5c01ff55f4135dea4ccd58f5b7e9806e98b1b07a34f60a80` `[verified]` | A rebuild that is byte-equivalent to the baseline. `apktool.yml` lists it as a stored entry, and the app downloads it from its own asset service | `<local-archive>/assets/servants/` | No. It is product content; it cannot be recomputed. Obtain from a copy of the product or from the operator's archive |
| `baseline/archived.apk` | 77,954,996 B (74.34 MB) `[verified]` | `a71335e7ada33b2117100389b3b8c8f33cc3e6b605e4b92252382e9c46756207` `[verified]` | The reference for `verify-build.ps1`, and the source of `lib/` (§6) | `<local-archive>/baseline/` | No. Vendor build |
| `<local-archive>/baseline/archived-rebuilt.apk` | 77,954,996 B (74.34 MB) `[verified]` | `9f381764baee24dc44f61b82cc18575c03ccf7d22463f38d628c07ed55f49c92` `[verified]` | Historical rebuild result, kept for comparison | `<local-archive>/baseline/` | Rebuild for payload comparison, not to reproduce the historical signature or digest. Note the two baseline files have **equal size but different hashes** `[verified]`: do not treat them as byte-identical, and do not "fix" the difference by copying one over the other |
| `upstream/official-2.7.6.apk` (official 2.7.6) | 75,853,825 B (72.34 MB) `[verified]` | `3f556a60d6298db063e6fab71b661fd58ae9f96e6a94be515ed6771a0ab64f1e` `[verified]` | Cross-version research: what changed between 2.7.6 and the 4.0.1 line | `<local-archive>/upstream/` | No. Vendor build |
| `upstream/official-launcher-1.0.1-962.apk` (official launcher 1.0.1) | 18,874,747 B (18.0 MB) `[verified]` | `497a78f300a518dcf4d76dbb108489012219a70784a8bb100245fc2e666f7b34` `[verified]` | Research on the plug-in launcher variant | `<local-archive>/upstream/` | No. Vendor build |
| `dependencies/framework/1.apk` (apktool framework cache) | 4,233,851 B (4.04 MB) `[verified]` | `6dffc77137c7d3f8946a1e2931ed3ecdd2ab0b7d9fce263feacece50e313a779` `[verified]` | Resolution of framework resource IDs during `apktool b`; `apktool.yml` pins `usesFramework.ids: [1]` | `<local-archive>/dependencies/framework/`; a legacy copy exists at `<local>/dependencies/framework/1.apk` before cleanup | Yes — `apktool if <original apk>` regenerates it, but only from an APK with the same framework |
| `decompiled/` (jadx Java tree) | 7,639 files, 47,068,995 bytes `[verified]` | not pinned | Reading the program as Java instead of smali | `<local-archive>/decompiled/` | Yes — `jadx -d <out> <baseline apk>` with jadx 1.5.1 |
| `deobfuscated/` (re-named Java tree) | 7,639 files, 46.6 MB `[verified]` | not pinned | Reading the program with readable identifiers | `<local-archive>/deobfuscated/` | Yes — regenerated from `decompiled/` by the deobfuscation tooling; contains the Win32-reserved `def/aux.java`, so keep it on a filesystem that tolerates it |
| `archived/decoded/lib/` (10 native libraries) | 2.49 MB `[verified]` | per-file hashes in §6 `[verified]` | A rebuild whose payload matches the baseline entry for entry | Extracted from `archived.apk` | Yes — §6, verified byte-identical |

## 4. Provisioning contract of `tools/build/provision-toolchain.ps1`

Use `-BuildOnly` for apktool alone. The JDK is supplied separately.

| Aspect | Contract |
|---|---|
| Modes | Default mode provisions; `-Check` verifies only, never downloads and never writes |
| Cache location | `-CacheDir`, default `<repo>/tools/build/.cache/toolchain` — git-ignored, must stay outside version control |
| Pinning | Every jar has an exact version and an expected SHA-256. A mismatch is a hard failure; a bad artefact is never installed |
| Platform-tools | Optional (`-SkipPlatformTools`); archive hash not pinned in this pass, `adb.exe` hash always enforced; `-PlatformToolsSha256` accepts a hash you trust |
| Java | `-JavaHome` is reporting-only; the provisioner itself does not need a JDK |
| Output | Machine-readable `key=value` lines on stdout (`apktool.status=PRESENT-OK`, `result=OK`, …) |
| Exit codes | `0` success, `1` usage or verification failure, `2` download failure |
| Offline behaviour | Once the cache is populated the build runs fully offline; `-Check` never touches the network |

A contributor with no network access can therefore place a verified copy at the
expected path by hand and run `-Check` to have it accepted.

## 5. Local archive layout expected by the tooling

```text
<local-archive>/
├── assets/servants/            # first-party character bundles
├── baseline/                   # archived.apk, archived-rebuilt.apk
├── upstream/                   # official vendor APKs
├── dependencies/framework/     # 1.apk
├── decompiled/                 # jadx Java tree
├── deobfuscated/               # re-named Java tree
├── evidence/                   # screenshots, logcat, UI dumps
└── historical/                 # superseded build scripts
```

`tools/build/provision-toolchain.ps1` is the write scope for the *toolchain*;
the archive paths above are read scopes for `tools/build/rebuild.ps1`,
`tools/build/sign-apk.ps1` and `tools/build/verify-build.ps1`.

## 6. Restoring the build inputs

Restore missing tracked files from the pinned Git revision after preserving any local work. Do not extract files over the frozen tree or use the comparison APK to supply assembly bytes.

**6.1 Character bundle.** [verified] `rebuild.ps1` checks presence and size. The optional `-StageAssets` mode can supply missing inputs from an archive in an older workspace. This is not the [CI line-ending stage](build-and-test.md#legacy-reproduction).

**6.2 Framework file.** [verified] If the selected framework directory lacks `1.apk`, the script checks the tracked `dependencies/framework/1.apk` before the archive. The CI build uses a fresh directory.

**6.3 Native libraries** — `archived/decoded/lib/` holds five third-party libraries
in ten files (two ABIs each): Bugly, Ping++, the AOSP RenderScript pair
`librsjni`/`libRSSupport`, and the Sina Weibo SDK. It is tracked, and it is also
exactly recoverable from the baseline APK, which is itself tracked at
`baseline/archived.apk`. Verified: all ten extracted entries are byte-identical to
the tracked files, with no extras `[verified]`.

| Restored file | Bytes | SHA-256 `[verified]` |
|---|---|---|
| `lib/armeabi-v7a/libBugly.so` | 144,964 | `00cc30e78daf63f75bd0a470b19b359df42b48f648ed998f2241f2f826b95d9b` |
| `lib/armeabi-v7a/libpingpp.so` | 18,092 | `a785396134017fb82f5e86fcb661385dafc25d1a6b0cdbcea7bd853511a3f27b` |
| `lib/armeabi-v7a/librsjni.so` | 51,704 | `f31f66c0141f1f225cf69f7a06ad13f8d7a9393f3a14dd51a1cd1eb69bdd8ba7` |
| `lib/armeabi-v7a/libRSSupport.so` | 919,408 | `1258786e03f00c0a21bf4f8eac1437286ce107bf4aac5758dc77f485be860cb2` |
| `lib/armeabi-v7a/libweibosdkcore.so` | 21,752 | `8cf07177b48341e17d1cfb7a64e5e8363dfacefc6abe06fba40b34d7590878d8` |
| `lib/x86/libBugly.so` | 169,540 | `fa694e7e699b9a16ec5d7ff4211bd295909d40960c89b5cdf3cc316844174cb8` |
| `lib/x86/libpingpp.so` | 5,644 | `74df0f9f6f7951296e176a5e76c93dff17d3c8e193d46a13da5aa9cb5820d467` |
| `lib/x86/librsjni.so` | 59,788 | `0c50f73de2165fa460c9fdb1c6d2527324e7af7a6ebb72d09ac55cc98554b9db` |
| `lib/x86/libRSSupport.so` | 1,197,900 | `48e9c09f3ae9b1e3d8fe11521f20beeb7e4305aba485f0ca7c07bee0149c982f` |
| `lib/x86/libweibosdkcore.so` | 21,788 | `6fc88b0967d355ffee899eb138da3fdfee54c4c2dda97af88f53ffffd427c412` |

[verified] A missing library directory without successful staging or a count other than ten stops the wrapper before assembly. A file count alone cannot verify contents; check the locked tree and compare the fresh result.

## 7. Verifying a setup

Use the [environment guide](environment-setup.md) and [CI entry points](build-and-test.md#reproduce-a-check). The direct wrapper alone is not the clean-checkout acceptance command.

## 8. What a contributor does not need

- No Android Studio, no Gradle, no SDK platform, no NDK: the archived build is an
  apktool project, not a Gradle project.
- No `adb` unless a physical device or emulator is involved.
- No network at build time once the toolchain cache is populated.
- No account, subscription or key for any of the tooling above. The only
  credentials in the whole workflow are the optional APK signing keystore and its
  passwords, which are supplied from outside the repository.

## 9. Known gaps and unverified items

1. **The platform-tools archive hash is not pinned.** The provisioning host had no
   network access during this pass, so only the extracted `adb.exe` is verified.
   Supply `-PlatformToolsSha256` with a hash you trust to close the gap; without
   it, treat platform-tools as the weakest link in the toolchain `[verified]`.
2. **`archived.apk` and `archived-rebuilt.apk` are not byte-identical.** Equal
   size, different SHA-256 `[verified]`. The difference is not characterised in
   this document; `verify-build.ps1` exists to say exactly what differs, and its
   output for this pair is recorded by the build verification work, not here.
3. **The Java trees are regenerable but not reproducible bit for bit.** jadx output
   depends on the jadx version. Pin 1.5.1 if a diff against an older tree matters.
4. **Static inputs are not compatibility evidence.** See the [runtime comparison](build-and-test.md#product-runtime-evidence).
5. **No distribution is authorized.** The existing remote is private. Every hash above identifies a
   file; the payload a build needs is in the tree, and the toolchain is fetched from
   the vendor URLs in section 2.

## Sources

- [Wrapper input checks](../../tools/build/rebuild.ps1), lines 240–301; [input locks](../../tools/verification/ci.py), lines 27–35, 127–137.
- `tools/build/provision-toolchain.ps1` (lines 95-128: pinned versions and hashes; 133-330: behaviour, output keys, exit codes)
- `tools/build/rebuild.ps1` (lines 1-60: required inputs, archive resolution, refusal condition)
- `tools/build/sign-apk.ps1` (lines 1-55: keystore and password handling)
- `tools/build/verify-build.ps1` (lines 1-45: comparison rules and signature policy)
- `archived/decoded/apktool.yml` (framework id, doNotCompress entries including the servant bundle and `lib/`)
- `<local>/baseline/`, `<local>/upstream/`, `<local>/dependencies/framework/`, `<local>/dependencies/lib/` (sizes and SHA-256 values computed in this pass)
- `<local-archive>/_inventory/report-mimikko.txt` (extension and size inventory)
- `docs/development/third-party-material.md` §2 (why each item is excluded)
