# Build guide

The build turns `archived/decoded/` back into an APK whose payload is equivalent to
the archived baseline, entry for entry. It is a five-stage procedure and every stage
refuses to continue when a precondition is unmet, because a build that quietly omits
an input produces an APK that looks plausible and is not the thing it claims to be.

Run everything from the repository root, in Windows PowerShell.

**Clean Git checkout:** Use [the CI reconstruction command](build-and-test.md#legacy-reproduction)
for unsigned acceptance. The five stages below describe the historical direct build.
[verified] The checked-out text differs in line endings from the packaged inputs;
running the raw build without staging can fail despite an intact Git tree.
To inspect a staged result locally, run the following from a clean checkout instead
of the direct build step after provisioning apktool. Use a fresh staging directory.

```powershell
python -B tools/verification/ci.py stage
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build/rebuild.ps1 -DecodedDir tools/build/.cache/diagnostic/decoded -FrameworkDir tools/build/.cache/diagnostic/framework
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build/verify-build.ps1 -CandidateApk tools/build/.cache/out/v19-unsigned.apk
```

## 1. Overview

| Stage | What it does | Command | Writes to |
|---|---|---|---|
| 1. Provision | Downloads and hash-verifies apktool, uber-apk-signer and platform-tools | `tools/build/provision-toolchain.ps1` | `tools/build/.cache/toolchain/` (git-ignored) |
| 2. Stage | Copies the character bundle and the ten native libraries into `archived/decoded/` **if they are absent**; both are tracked, so this stage is a no-op in a clone | `tools/build/rebuild.ps1 -StageAssets` (only for a checkout that lacks them) | `archived/decoded/assets/servants/`, `archived/decoded/lib/` |
| 3. Rebuild | Runs `apktool b --force-all` over the decoded tree | `tools/build/rebuild.ps1` | `tools/build/.cache/out/v19-unsigned.apk`, `tools/build/.cache/logs/` |
| 4. Sign | zipaligns and signs the unsigned APK with an external keystore | `tools/build/sign-apk.ps1` | `tools/build/.cache/out/signed/` |
| 5. Verify | Compares the candidate against the baseline, entry by entry | `tools/build/verify-build.ps1` | stdout summary (optionally `-OutFile`) |

Stages 2 and 3 are one command on purpose: staging without building is never what
you want, and a build without those inputs is refused anyway. With the payload
tracked (`../decisions/0009-track-the-build-inputs-in-the-private-remote.md`), stage
2 normally does nothing: `rebuild.ps1` reports `character_bundle=PRESENT-IN-TREE`
and `native_libs=PRESENT-IN-TREE`.

## 2. Preconditions

| # | Precondition | Check it with |
|---|---|---|
| 1 | JDK 17 at `JAVA_HOME` or `-JavaHome` | `& "$env:JAVA_HOME\bin\java.exe" -version` |
| 2 | Pinned toolchain present and hash-correct | `provision-toolchain.ps1 -Check` |
| 3 | `archived/decoded/` intact: `AndroidManifest.xml`, `apktool.yml`, `smali/`, `res/` | `tests/build/run-all.ps1` |
| 4 | `archived/decoded/assets/servants/*.zip` (49,705,224 B) and `archived/decoded/lib/` (ten `.so`) present — both tracked; a local archive is only a fallback | `rebuild.ps1` reports `PRESENT-IN-TREE`, or stage them with `-StageAssets` and read the `local_archive=` line it prints |
| 5 | For stage 5 only: the reference baseline APK | `baseline/archived.apk` exists; `-ReferenceApk` defaults to it |
| 6 | For stage 4 only: a keystore outside the repository | `sign-apk.ps1` refuses one inside the tree |

Chapter-and-verse on the toolchain, the archive layout and the environment variables
is in `environment-setup.md`.

## 3. Commands

```powershell
# Stage 1 — provision once per host, then verify.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1 -Check

# Stage 2+3 — rebuild. The payload is tracked, so no staging is needed; add
# -StageAssets only for a checkout that lacks the bundle or lib/.
$env:JAVA_HOME = '<jdk-17-home>'
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\rebuild.ps1

# Stage 4 — sign. The keystore must live outside the repository; the passwords come
# from the environment so they never appear in a command line or a file.
$env:MIMIKKO_KEYSTORE          = '<keystore-path-outside-repo>'
$env:MIMIKKO_KEYSTORE_ALIAS    = '<alias>'
$env:MIMIKKO_KEYSTORE_PASS     = '<secret>'
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\sign-apk.ps1 `
  -Apk tools\build\.cache\out\v19-unsigned.apk

# Stage 5 — compare payload against the baseline. This is the acceptance gate;
# -ReferenceApk defaults to the tracked baseline/archived.apk.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\verify-build.ps1 `
  -CandidateApk tools\build\.cache\out\signed\v19-unsigned-aligned-signed.apk
```

`pwsh -File` is the equivalent invocation where PowerShell 7 is installed. Every
script in this chain was verified on Windows PowerShell 5.1 only.

## 4. Expected output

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
both sides, 0 entries unique to either side and 0 payload content mismatches**. The
only entries that differ are the three `META-INF/` signature entries, which an
unsigned apktool build does not produce at all; signature entries are compared and
reported separately from payload entries by design. The equal `META-INF/MANIFEST.MF`
hash on both sides (`8ea388f69984907b0645907a879c757017b6e71df85ebd3d506e8b015881696a`)
is the independent second confirmation, because the signer derives that file from the
whole payload.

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
| `apktool project root not found at '…'` or `missing 'smali'` | Wrong working tree, or `archived/decoded/` was damaged | Run `tests/build/run-all.ps1`; it names the missing path. Restore from the archive. |
| `Native library directory is missing … Re-run with -StageAssets` | `archived/decoded/lib/` was deleted from the working tree; it is tracked | Restore it from `baseline/archived.apk` (§6.3 of `external-assets-and-dependencies.md`), or re-run with `-StageAssets` against an archive copy. |
| `Expected 10 native libraries … found N` | A partial copy of `lib/` | Re-extract all ten from the baseline APK; the per-file hashes are in `external-assets-and-dependencies.md` §6.3. |
| `Required first-party asset is missing … Re-run with -StageAssets` | The 47.4 MB character bundle was deleted from the working tree; it is tracked | Restore a copy whose SHA-256 is `38c4f3a3…f60a80` and whose size is exactly 49,705,224 bytes, or re-run with `-StageAssets`. |
| `Character bundle … is N bytes, expected 49705224` | Truncated or wrong bundle | Replace it. The build refuses rather than shipping a non-equivalent payload. |
| `apktool framework 1.apk not found` | No framework cache in the toolchain cache, in `dependencies/framework/`, or in the archive | Tracked copy: `dependencies/framework/1.apk`. If it is gone, restore that file (SHA-256 `6dffc771…3a779`) or pass `-FrameworkDir <dir>`. |
| `apktool exited with code N` (exit 2) | Assembly failure — a broken smali edit, or a missing resource | Read the printed `build_log=` path. The log is the only useful artefact of a failed build. |
| `apktool reported success but produced no output APK` | Silently failed write, usually a locked or read-only output directory | Check the output directory permissions; delete the target and retry. |
| `2,340 unexpected files under archived/decoded/` | `apktool b` 2.9.x writes intermediates into `<project>/build/` | None if you used `rebuild.ps1`: it prints `intermediate_dir=REMOVED-AFTER-BUILD`. If `build/` pre-existed, it is left alone by design — clean it yourself and re-run. |
| Comparison fails with payload differences after a successful build | A real difference: unstaged input, changed smali, different apktool version | Do not proceed to signing. Read the per-entry difference lines; the three common causes are a missing `.so`, a missing character bundle, and a smali edit. |
| `sign-apk.ps1` refuses the keystore path | The resolved path is inside the repository working tree | Move the keystore outside the tree. This refusal is a feature: an accidentally committed keystore must never be usable. |

## 6. Quick loop versus full loop

For a documentation or tooling change nothing here is needed;
`tests/build/run-all.ps1` plus `repo-hygiene.py` is the whole acceptance sequence.

Run the **full loop** — rebuild, verify, and if relevant sign — when you change
anything under `archived/decoded/`, when you touch `tools/build/`, or when you change a
pinned number in a document. See `testing-and-verification.md` §5.

## 7. Why signing is a separate step

Four reasons, in order of importance.

1. **The payload must be judged before a signature exists.** A signature blocks the
   comparison: the signer rewrites `META-INF/`, aligns the archive and changes entry
   order and sizes. Comparing an unsigned build against the unsigned payload of the
   baseline is the only comparison whose answer is unambiguous.
2. **The build must never need a credential.** `rebuild.ps1` has no keystore
   argument and reads no signing variable, so a build can run on a host that holds no
   secret at all.
3. **The signing key is not part of this project and never will be.** The archived
   baseline was signed with a locally generated debug key whose private key is not in
   any workspace. Any keystore you supply therefore produces a *different application
   identity*: the result cannot update an installed copy in place. Keeping signing
   explicit keeps that fact visible.
4. **Not every consumer needs a signed package.** Analysis, comparison and the tests
   all work on the unsigned output. Signing is only needed to install.

`sign-apk.ps1` runs the signer's own verification pass after signing (v1/v2/v3) unless
you pass `-SkipVerify`. A signing run that exits 0 has therefore verified its own
output; the earlier pass recorded that outcome as v1, v2 and v3 all verifying.

## Sources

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
