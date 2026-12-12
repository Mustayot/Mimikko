# Build guide

For the application, follow the [standalone Home build and installation procedure](../../app/README.md). Use the [unsigned rebuild](build-and-test.md#legacy-reproduction) for the frozen baseline. This is not an application build. For the experimental Android module see the [Gradle experiment](../../experiments/gradle-recovery/README.md).

## 1. Overview

[verified] The [CI driver](../../tools/verification/ci.py) checks the preserved inputs, provisions apktool, stages a temporary decode with the recorded raw line endings, builds an unsigned candidate and compares it against the reference. It does not sign or retain that candidate. Running `rebuild.ps1` directly on the checked-out decode bypasses the line-ending step. `-StageAssets` is unrelated: it supplies missing files from an external archive.

## 2. Preconditions

Use a complete clean checkout, Python 3.9+, Git, Windows PowerShell 5.1 and a JDK 17 installation selected by `JAVA_HOME`. See [environment setup](environment-setup.md). The normal gate needs neither a signing key nor a local archive. The first run needs the pinned apktool jar or network access to provision it.

## 3. Commands

Run the [acceptance command](build-and-test.md#legacy-reproduction) first. For private diagnostics only, the following alternative retains the staged input and unsigned output. Use a fresh diagnostic directory, stop on an error and verify that the build produced a new candidate before comparing it.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1 -BuildOnly -Check
python -B tools\verification\ci.py stage
$env:JAVA_TOOL_OPTIONS = '-Dfile.encoding=UTF-8'
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\rebuild.ps1 -DecodedDir tools\build\.cache\diagnostic\decoded -FrameworkDir tools\build\.cache\diagnostic\framework -ApktoolJar tools\build\.cache\toolchain\apktool-2.9.3.jar
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\verify-build.ps1 -ReferenceApk baseline\archived.apk -CandidateApk tools\build\.cache\out\v19-unsigned.apk
```

## 4. Expected output

[verified] The unsigned [gate](../../tools/verification/ci.py) expects 2,393 reference entries, 2,390 candidate entries, three reference-only signature entries, no candidate signer and no unexpected differences. A signed pair is a separate comparison.

### Historical local artifacts

Measured on 2026-12-12 with apktool 2.9.3 on Temurin JDK 17.0.20.1 `[verified]`.

| Artefact | Path | Size | Notes |
|---|---|---|---|
| Unsigned APK | `tools/build/.cache/out/v19-unsigned.apk` | **77,765,294 B** | apktool output, unaligned, unsigned |
| Signed APK | `tools/build/.cache/out/signed/v19-unsigned-aligned-signed.apk` | **77,954,996 B** | zipaligned, v1/v2/v3 signed |
| apktool log | `tools/build/.cache/logs/apktool-<timestamp>.log` | — | the path is printed as `build_log=` |
| Java version record | `tools/build/.cache/logs/java-version.txt` | — | echoed as `java_version=` |

Build duration: **75–119 s** across the runs of this pass, dominated by the
`--force-all` re-assembly of 16,160 smali files. `rebuild.ps1` prints
`elapsed_seconds=` and `result=OK` on success.

`verify-build.ps1` on the baseline pair reports `result=PASS` with **2,393 entries on
both sides, 0 entries unique to either side and 0 payload content mismatches**. This historical signed-pair result is not the unsigned CI expectation. The
signature policy is explained in [testing and verification](testing-and-verification.md) §3.

**Do not expect a stable whole-file hash.** Two rebuilds of identical input produced
`c806ab71…` and `4e139be1…` unsigned, and three signings produced three different
signed hashes: zip entry timestamps and the signature block are not deterministic.
Equivalence is judged entry by entry. That is what `verify-build.ps1` and
`tools/verification/apk-diff.py` exist for.

## 5. When a precondition fails

| Symptom | Cause | Action |
|---|---|---|
| `No JDK supplied. Pass -JavaHome <path> or set JAVA_HOME.` | `JAVA_HOME` unset and no `-JavaHome` | Set `JAVA_HOME` for the session. The build does not fall back to `PATH`, deliberately. |
| `java.exe not found under -JavaHome '…'` | `JAVA_HOME` points at a JRE or a wrapper directory | Point it at the directory that contains `bin\java.exe`. |
| `apktool.jar not found. Run tools/build/provision-toolchain.ps1 first` | Toolchain cache empty or moved | Provision, or pass `-ApktoolJar <path>`. |
| `apktool … has the wrong SHA-256` from `-Check` | The cached jar is not the verified bytes | Delete it and re-run the provisioner with `-Force`. |
| `apktool project root not found at '…'` or `missing 'smali'` | Wrong working tree, or `archived/decoded/` was damaged | Run `tests/build/run-all.ps1`; it names the missing path. Check the tracked revision first. |
| `Native library directory is missing … Re-run with -StageAssets` | `archived/decoded/lib/` was deleted from the working tree; it is tracked | Restore the tracked inputs from the same revision after preserving local work. |
| `Expected 10 native libraries … found N` | A partial copy of `lib/` | Restore the tracked directory; the per-file hashes are in `external-assets-and-dependencies.md` §6.3. |
| `Required first-party asset is missing … Re-run with -StageAssets` | The 47.4 MB character bundle was deleted from the working tree; it is tracked | Restore a copy whose SHA-256 is `38c4f3a3…f60a80` and whose size is exactly 49,705,224 bytes, or re-run with `-StageAssets`. |
| `Character bundle … is N bytes, expected 49705224` | Truncated or wrong bundle | Replace it. The build refuses rather than shipping a non-equivalent payload. |
| `apktool framework 1.apk not found` | No framework cache in the toolchain cache, in `dependencies/framework/`, or in the archive | Tracked copy: `dependencies/framework/1.apk`. If it is gone, restore that file (SHA-256 `6dffc771…3a779`) or pass `-FrameworkDir <dir>`. |
| `apktool exited with code N` (exit 2) | Assembly failure — a broken smali edit, or a missing resource | Read the printed `build_log=` path. The log is the only useful artefact of a failed build. |
| `apktool reported success but produced no output APK` | Silently failed write, usually a locked or read-only output directory | Check the output directory permissions; delete the target and retry. |
| `2,340 unexpected files under archived/decoded/` | `apktool b` 2.9.x writes intermediates into `<project>/build/` | None if you used `rebuild.ps1`: it prints `intermediate_dir=REMOVED-AFTER-BUILD`. If `build/` pre-existed, it is left alone by design — clean it yourself and re-run. |
| Comparison fails with payload differences after a successful build | A real difference: unstaged input, changed smali, different apktool version | Do not proceed to signing. Read the per-entry difference lines; the three common causes are unstaged line endings, a modified input and toolchain drift. |
| `sign-apk.ps1` refuses the keystore path | The resolved path is inside the repository working tree | Move the keystore outside the tree. This refusal is a feature: an accidentally committed keystore must never be usable. |

## 6. Quick loop versus full loop

Choose the [checks for the change](build-and-test.md#scope-specific-validation). Only a fresh candidate compared against the baseline supplies rebuild evidence. A smoke self-comparison or a signed historical pair answers a different question.

## 7. Why signing is a separate step

Sign only for an authorized installation test, after verifying the unsigned result. Use an isolated host, a dedicated external test keystore and the [signing settings](environment-setup.md) §5. Do not use a production identity. Preserve the unsigned candidate and compare the signed output separately. Keep signer verification enabled.

[verified] [The signing wrapper](../../tools/build/sign-apk.ps1) reads environment variables but forwards passwords to the child process as arguments. Console redaction is not process isolation. Keep logs and process captures private. A new signature does not establish continuity with an installed copy. Follow the [security policy](../../SECURITY.md).

## Sources

- [Staging and unsigned comparison](../../tools/verification/ci.py), lines 85–102 and 198–235; [signer argument handling](../../tools/build/sign-apk.ps1), lines 184–258.
- `tools/build/rebuild.ps1` — the whole file: parameter surface (lines 28–91),
  precondition checks and their exact failure messages (lines 176–311), the
  `--force-all` invocation (lines 313–317), intermediate cleanup (lines 115–131,
  318–345), output keys and exit codes (lines 70–73, 334–358).
- `tools/build/sign-apk.ps1` — keystore sourcing and the inside-repository refusal
  (lines 1–27, 40–76), output paths and exit codes (lines 29–66).
- `tools/build/verify-build.ps1` — comparison rules and signature policy (lines 1–66).
- `tools/build/provision-toolchain.ps1` — pinned artefacts, `-Check` mode, exit codes
  (lines 88–128, 196–330).
- `archived/README.md` — "How to build", the measured clean-build table (output
  sizes, `MANIFEST.MF` hash, signature entry names, signer certificate
  fingerprints), the non-deterministic whole-file hashes, and the `build/`
  intermediate finding.
- `docs/development/external-assets-and-dependencies.md` §3, §6 — archive item sizes,
  the ten native-library hashes, the bundle size check.
- `docs/development/environment-setup.md` — toolchain versions, archive resolution
  order, environment variables.
- `docs/development/testing-and-verification.md` §5 — the acceptance sequence.
- `tests/build/README.md` — what the offline tests cover, which is the cheap
  substitute for a rebuild when nothing build-related changed.
