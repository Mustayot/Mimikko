# Environment setup

Scope: legacy build and analysis tooling. For experimental Android source builds use [the Gradle experiment](../../experiments/gradle-recovery/README.md); the formal app build is not present yet.

For a normal legacy rebuild use Windows PowerShell 5.1, Git, Python 3.9+ and JDK 17. The [unsigned gate](build-and-test.md#legacy-reproduction) provisions apktool. Signing, device tools and the external research archive are separate concerns.

## 1. Requirements by job

The [input inventory](external-assets-and-dependencies.md) §2 owns the tool versions and digests. Select tools by the job rather than installing all of them.

| Job | Required locally |
| --- | --- |
| Repository integrity | Python 3.9+, Git and a full checkout |
| Legacy smoke | Windows PowerShell 5.1 for the scripts; Python for the CI entry point |
| Legacy unsigned comparison | Windows PowerShell 5.1, Python, Git, JDK 17 and the pinned apktool jar |
| Optional signing or device work | Signer and an external test identity for signing; platform-tools for device access |
| Analysis | Check the [tool inventory](../../tools/README.md) and [surface suite](../../tests/behaviour/README.md) for tool-specific dependencies |

## 2. What the unsigned legacy build does not need

No Android Studio, no Gradle, no SDK platform, no build-tools, no NDK, no emulator,
no device. The archived build is an apktool project, not a Gradle project: `apktool b`
assembles the smali with `smali.jar`/`baksmali` inside the apktool jar and needs only
a JDK. `adb` is required only for `tools/device/`, not for unsigned comparison. Product compatibility needs [runtime evidence](build-and-test.md#product-runtime-evidence).

## 3. Installation, in order

```powershell
# 1. JDK 17 — install anywhere outside the repository, then export the home directory
#    for the session. The build reads JAVA_HOME; it never guesses a JDK location.
$env:JAVA_HOME = '<jdk-17-home>'
& "$env:JAVA_HOME\bin\java.exe" -version

# 2. Python and PowerShell need no installation step beyond being on PATH.
python --version
$PSVersionTable.PSVersion

# Optional: prepare and verify only the jar required for unsigned reproduction.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1 -BuildOnly
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1 -BuildOnly -Check
```

[verified] `-Check` inspects the selected cache. Omit `-BuildOnly` and use `-SkipPlatformTools` if the signer is needed. For device work review the [platform-tools limitation](known-limitations.md) before provisioning.

## 4. The local archive

The optional [archive layout](external-assets-and-dependencies.md) §5 is for external evidence, historical comparisons and older workspaces. [ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) tracks the legacy reproduction inputs. The ordinary gate does not require a second copy.

[verified] For `rebuild.ps1`, the explicit `-LocalArchive` takes precedence over `MIMIKKO_LOCAL_ARCHIVE`, then the sibling `Mimikko-local` directory. Keep private paths and raw diagnostics out of reports.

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

The table covers common legacy inputs, not every process variable. The [CI driver](../../tools/verification/ci.py) sets Java text encoding for the rebuild. Do not include actual signing values in commands or reports. Read the [signing limitations](build-guide.md#7-why-signing-is-a-separate-step) before any installation test.

## 6. Verifying a complete setup

Use the [build matrix](build-and-test.md#reproduce-a-check) to reproduce the intended job. A toolchain cache check is not a rebuild, a successful download test or a device run.

## Sources

- [Provisioning selection](../../tools/build/provision-toolchain.ps1), lines 265–280; [unsigned driver](../../tools/verification/ci.py), lines 206–235.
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
