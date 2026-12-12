# Environment setup

Scope: legacy build and analysis tooling. For experimental Android source builds use [the Gradle experiment](../../experiments/gradle-recovery/README.md); the formal app build is not present yet.

The toolchain is deliberately small and every piece of it is pinned. This document
says what to install, where each piece comes from, how to prove the installation is
correct, and which environment variables the tooling reads.

Two rules apply throughout:

1. No tool is installed into the repository. The toolchain lives in
   `tools/build/.cache/toolchain/`, which `.gitignore` excludes.
2. Nothing is read from the environment except `JAVA_HOME`,
   `MIMIKKO_LOCAL_ARCHIVE` and the three signing variables. No script has a drive
   letter, a user-profile path or a key literal in it.

## 1. The full requirement table

| Component | Version | Required for | Where it comes from | How to verify | Status |
|---|---|---|---|---|---|
| JDK | Eclipse Temurin **17.0.20.1+1** | Running apktool, the signer and (optionally) jadx. apktool 2.9.3 does not run on Java 8. | The Adoptium release of that tag, installed outside the repository | `"$env:JAVA_HOME\bin\java.exe" -version` prints `openjdk version "17.0.20.1"`; `rebuild.ps1` echoes `java_version=` | `[verified]` on the build host |
| apktool | **2.9.3** | `apktool b archived/decoded` — the rebuild | `provision-toolchain.ps1` downloads it from the iBotPeaches release URL | SHA-256 must equal `7956EB04194300CE0D0A84AD18771EEBC94B89FB8D1DDCCE8EA4C056818646F4` (23,254,968 bytes) | `[verified]` |
| uber-apk-signer | **1.3.0** | zipalign and sign the rebuilt APK. Bundles zipalign 33.0.2, so no SDK build-tools are needed. | `provision-toolchain.ps1`, patrickfav release URL | SHA-256 must equal `E1299FD6FCF4DA527DD53735B56127E8EA922A321128123B9C32D619BBA1D835` (3,208,194 bytes) | `[verified]` |
| Android platform-tools | **37.0.1** | `adb` for device work only. **Not** needed by the build, the signing step or any test. | `provision-toolchain.ps1`, `dl.google.com` | `adb.exe` SHA-256 (`B4A6B455702684652CCCF7B46258B29E653538904359A58FD4931CF3EF286B3F`) is enforced; the archive hash is **not** pinned | `[verified]` for the extracted `adb.exe`; the archive is `[unverified]` |
| Python | **3.9 or newer**, standard library only for most tools | Every tool in `tools/analysis/`, `tools/verification/` and `tools/assets/`, plus `repo-hygiene.py` before a commit | The platform's own distribution, or any CPython build | `python --version`; `python tools\verification\repo-hygiene.py --help` | `[verified]` |
| PowerShell | Windows PowerShell **5.1.26100.7920** | Every `.ps1` under `tools/build/` and `tests/build/` | Preinstalled with Windows | `$PSVersionTable.PSVersion`; run `tests\build\run-all.ps1` and read `exit=0` | `[verified]` on 5.1. **PowerShell 7 is untested** — it does not exist on the verification host, so no claim is made about it. |
| jadx | **1.5.1** | Optional. Only to regenerate the Java trees in the local archive, never for the build. | jadx release `1.5.1` | SHA-256 `dc717e51c08d31a66357933c8d4896755d7c4939745e03aefd02427041f9aa53` (126,980,139 bytes) for `jadx-1.5.1-all.jar` | `[verified]` for the jar; the tree it produces is version-dependent |

Optional third-party Python packages, needed only by specific tools and declared in
each tool's docstring: `androguard` (+`loguru`) for `tools/analysis/dex-query.py`,
and `cryptography` for the decryption paths of `tools/analysis/servant-pack.py`.
Everything else is standard library.

## 2. What you do not need

No Android Studio, no Gradle, no SDK platform, no build-tools, no NDK, no emulator,
no device. The archived build is an apktool project, not a Gradle project: `apktool b`
assembles the smali with `smali.jar`/`baksmali` inside the apktool jar and needs only
a JDK. `adb` is required only for `tools/device/`, and no device work is part of any
acceptance check in this repository.

## 3. Installation, in order

```powershell
# 1. JDK 17 — install anywhere outside the repository, then export the home directory
#    for the session. The build reads JAVA_HOME; it never guesses a JDK location.
$env:JAVA_HOME = '<jdk-17-home>'
& "$env:JAVA_HOME\bin\java.exe" -version

# 2. Python and PowerShell need no installation step beyond being on PATH.
python --version
$PSVersionTable.PSVersion

# 3. Provision the pinned toolchain. Downloads apktool, uber-apk-signer and
#    platform-tools into tools/build/.cache/toolchain/ and verifies each SHA-256.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1

# 4. Prove the cache is good, without touching the network. This is the mode to use
#    in CI and after any change to the host.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1 -Check
```

`-Check` prints one `PRESENT-OK`, `PRESENT-BAD-HASH` or `MISSING` line per artefact
and exits non-zero if anything is not usable. A `PRESENT-BAD-HASH` means the file on
disk is not the file the build was verified against: delete it and re-provision with
`-Force`. A verified copy placed by hand at the expected path is accepted by
`-Check`, which is how an offline host is brought up.

`-SkipPlatformTools` omits `adb` entirely. `-PlatformToolsSha256 <hash>` pins the
platform-tools archive if you have a hash you trust — without it, platform-tools is
the weakest link in the chain, because only the extracted `adb.exe` is verified.

## 4. The local archive

The toolchain is provisioned; the archive is not. It holds material that cannot be,
or need not be,
redistributed and it lives **outside** the working tree, because it is somebody
else's product, asset or private data:

```
<local-archive>/
├── assets/servants/            # the character bundle (49,705,224 B)
├── baseline/                   # archived.apk, archived-rebuilt.apk
├── upstream/                   # official 2.7.6 and launcher 1.0.1 APKs
├── dependencies/framework/     # 1.apk, the apktool framework cache
├── dependencies/lib/           # the ten .so files, staged into the decoded tree
├── decompiled/                 # jadx Java tree
├── deobfuscated/               # re-named Java tree
├── evidence/                   # screenshots, logcat, UI dumps
└── historical/                 # superseded build scripts
```

Resolution order for the archive root, identical in every script that needs it:

1. the `-LocalArchive <path>` argument,
2. the `MIMIKKO_LOCAL_ARCHIVE` environment variable,
3. the sibling directory `Mimikko-local` next to the repository.

`rebuild.ps1` prints the resolved value as `local_archive=<path>` before it does
anything else. Read that line: a stale default is the most common cause of a build
that cannot find its inputs. Sizes, hashes and per-item provenance are in
`external-assets-and-dependencies.md`; the behaviour when a required item is absent
is in `build-guide.md` §5.

Until ADR `0009-track-the-build-inputs-in-the-private-remote.md`, everything in the archive was needed before anything could be built or compared. The part a rebuild and a comparison need — the character bundle, the ten native libraries, the framework cache, the baseline APK, the two official samples and one generated Java tree — is now tracked in this repository, so the archive is a fallback for older checkouts and the store for what is still deliberately out of Git (device evidence, the second Java tree, the rebuilt APK copies, the historical versions).

## 5. Environment variables

| Variable | Read by | Effect | If unset |
|---|---|---|---|
| `JAVA_HOME` | `rebuild.ps1`, `sign-apk.ps1`, `provision-toolchain.ps1` (reporting only) | The JDK home containing `bin/java.exe`. `-JavaHome` overrides it. | The build fails immediately with an explicit message; it does not search `PATH` |
| `MIMIKKO_LOCAL_ARCHIVE` | `rebuild.ps1` and every tool that reads archive material | The archive root. `-LocalArchive` overrides it. | Falls back to the sibling directory `Mimikko-local` |
| `MIMIKKO_KEYSTORE` | `sign-apk.ps1` | Path to the signing keystore. `-Keystore` overrides it. | Signing fails with a usage error |
| `MIMIKKO_KEYSTORE_ALIAS` | `sign-apk.ps1` | Key alias inside the keystore | Signing fails with a usage error |
| `MIMIKKO_KEYSTORE_PASS` | `sign-apk.ps1` | Keystore password | Signing fails with a usage error |
| `MIMIKKO_KEYSTORE_KEYPASS` | `sign-apk.ps1` | Key password; defaults to the keystore password (PKCS#12 behaviour) | Falls back to `MIMIKKO_KEYSTORE_PASS` |
| `MIMIKKO_MODEL_KEY` | `tools/analysis/servant-pack.py` decryption paths | The asset key, supplied at runtime. Never stored in the repository. | The decrypting subcommands refuse with a one-line message; `list`/`skins` still work |

No other variable is read. In particular the scripts do not consult `ANDROID_HOME`,
`ANDROID_SDK_ROOT`, `JAVA_OPTS`, an `.env` file or a per-user config file, so a
misconfigured host fails loudly instead of silently using a different tool.

## 6. Verifying a complete setup

Run these in order and stop at the first failure. The expected output for each is
`build-guide.md` §4.

```powershell
& "$env:JAVA_HOME\bin\java.exe" -version
python --version
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1 -Check
powershell -NoProfile -ExecutionPolicy Bypass -File tests\build\run-all.ps1
python tools\verification\repo-hygiene.py
```

Then, and only then, the build. Two verification items are **not** closed by this
sequence and cannot be closed on an offline host: the upstream URL behind each pinned
jar hash was never exercised (`[unverified]`), and platform-tools has no archive-level
pin. Both are recorded in `known-limitations.md` with their impact.

## Sources

- `tools/build/provision-toolchain.ps1` lines 88–128 (pinned versions, URLs and
  SHA-256 values), lines 130–330 (modes, output keys, exit codes, platform-tools
  handling), lines 40–74 (the documented contract).
- `tools/build/rebuild.ps1` lines 40–56 and 160–201 (`-LocalArchive`,
  `MIMIKKO_LOCAL_ARCHIVE`, sibling default, `JAVA_HOME` resolution and the
  `java_version` output key), lines 233–303 (staging of `lib/`, the character bundle
  and the framework file).
- `tools/build/sign-apk.ps1` lines 1–92 (keystore and password variables, refusal
  when the keystore resolves inside the repository).
- `docs/development/external-assets-and-dependencies.md` §2 (toolchain table), §3
  (archive payload sizes and hashes), §4 (provisioning contract), §5 (archive
  layout), §9 (gaps).
- `archived/README.md` "Toolchain versions required" — the JDK, apktool and signer
  versions the archived build was produced with, and the note that PowerShell 7 was
  unavailable on the verification host.
- `tools/README.md` — per-tool runtime dependencies (`androguard`, `cryptography`)
  and the verification status of each tool.
- `tests/build/README.md` — what `run-all.ps1` needs (no JDK, no network, no device).
- `.gitignore` lines 211–218 — the cache paths that must stay untracked.
