# Build smoke tests

These tests guard the archived build chain. They are offline, need no JDK, no
Android SDK and no network, and they fail if the frozen v19 tree or the comparison
tooling drifts.

```powershell
pwsh -File tests/build/run-all.ps1
```

`run-all.ps1` executes every `Test-*.ps1` in its own Windows PowerShell process, so a
crash in one test cannot corrupt the next. A test passes when it exits 0; the
documented SKIP paths also exit 0. Exit code 1 means at least one assertion failed.

## What runs

| Test | What it asserts |
|---|---|
| `Test-ArchivedDecoded.ps1` | The structural invariants of `archived/decoded`: required files and directories exist; smali file counts per dex directory are 6,650 / 6,078 / 3,431 / 1; `res/` has 2,353 files in 74 directories; `assets/`, `META-INF/services/`, `original/`, `unknown/` and `kotlin/` match their recorded counts; `apktool.yml` still records apktool 2.9.3, `minSdkVersion 19`, `targetSdkVersion 28`, `versionCode 114514`, `versionName 4.0.1`; `AndroidManifest.xml` still declares `com.mimikko.mimikkoui`, 36 uses-permission entries, 6 permission declarations and `INTERNET`; the native ABI set is exactly `armeabi-v7a` and `x86` with no `arm64-v8a`; every `.so` is ELF32 with the machine type its ABI implies; and the tree contains no build residue, editor backups, OS junk, zero-byte files or committed build artifacts. |
| `Test-VerifyBuild.ps1` | `tools/build/verify-build.ps1` works. It runs the comparator over the archived baseline pair, asserts a PASS with zero payload differences, asserts the recorded single differing signature entry `META-INF/ANDROIDD.RSA`, asserts that the summary exposes the fields the tooling depends on, and asserts that `-SignaturePolicy Strict` exits non-zero on the same input. |

## Assertion counts

Current result on the v19 tree `[verified]` on 2026-12-12: `Test-ArchivedDecoded.ps1`
73 checks pass, `Test-VerifyBuild.ps1` 11 checks pass, 0 failures, 0 skips.

## Skips are deliberate

Two conditions produce a documented SKIP rather than a failure, because the material
is excluded from version control by policy:

| Skip | Condition |
|---|---|
| Character bundle size | `<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` is absent. The asset count assertion then expects 48 files instead of 49. |
| Baseline pair comparison | `<local>/baseline/archived.apk` or `archived-rebuilt.apk` is absent. |

A skip is printed with its reason and counted separately, so a fresh clone is green
without pretending the coverage is the same as a full local run.

## Changing the expected numbers

The pinned counts and SDK values describe a frozen artifact. If an assertion fails,
the usual explanation is that the tree changed, not that the test is stale. Check what
changed before editing an expectation, and update `archived/README.md` in the same
change, because that is where these numbers are documented as facts.

## Related

- `archived/README.md` - what the archive is, how to build it, and what cannot be
  reproduced.
- `tools/build/` - provision, rebuild, sign and verify scripts.

## Sources

- `archived/decoded/` - the tree under test; its counts and manifest values are the expected values listed above.
- `archived/README.md` - the documented meaning of every pinned count.
- `tools/build/verify-build.ps1` - the comparator exercised by `Test-VerifyBuild.ps1`, and the definition of signature versus payload entries.
- `tests/build/Test-ArchivedDecoded.ps1`, `tests/build/Test-VerifyBuild.ps1`, `tests/build/run-all.ps1` - the test implementations.
