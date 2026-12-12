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
| `Test-VerifyBuild.ps1` | `tools/build/verify-build.ps1` works. It runs the comparator over the tracked baseline (`baseline/archived.apk`, default `-ReferenceApk`) and a comparison APK, asserts a PASS with zero payload differences, asserts that the summary exposes the fields the tooling depends on, and asserts that `-SignaturePolicy Strict` exits non-zero on an input that differs. It also runs a negative control: the baseline against the tracked official 2.7.6 sample must report payload differences, so a comparator that passes everything fails the test. When the historical `archived-rebuilt.apk` is present, the comparison uses it and asserts the recorded single differing signature entry `META-INF/ANDROIDD.RSA`; when it is absent the test compares the baseline with itself and reports that one assertion as SKIP. |

## Assertion counts

Current result on the v19 tree `[verified]` on 2026-12-12, with the character bundle
and the ten native libraries present in the tree (they are tracked):
`Test-ArchivedDecoded.ps1` 72 checks pass, `Test-VerifyBuild.ps1` 12 checks pass,
0 failures, 0 skips. The archived tree holds 18,663 files in that state.

## Skips are deliberate

Every input these tests need is tracked, so a bare clone runs the full suite. The two
skip paths that remain exist for older checkouts and for the one artefact that is
deliberately not tracked:

| Skip | Condition |
|---|---|
| Character bundle size | The bundle is absent from `archived/decoded/assets/servants/`. The asset count assertion then expects 48 files instead of 49. Cannot happen in a clone, because the bundle is tracked. |
| Single differing signature entry | `archived-rebuilt.apk` is absent, which is the normal case: it is a duplicate rebuild of this same tree and is not tracked. The comparator then compares the baseline with itself, which still asserts PASS and zero payload differences. |
| Negative control | `upstream/official-2.7.6.apk` is absent. Cannot happen in a clone, because the sample is tracked. |

A skip is printed with its reason and counted separately, so a green result never
pretends the coverage is the same as a full run.

## Changing the expected numbers

The pinned counts and SDK values describe a frozen artifact. If an assertion fails,
the usual explanation is that the tree changed, not that the test is stale. Check what
changed before editing an expectation, and update `archived/README.md` in the same
change, because that is where these numbers are documented as facts.

## Related

- `archived/README.md` - what the archive is, how to build it, and what cannot be
  reproduced.
- `baseline/README.md`, `upstream/README.md` - the fixtures these tests compare.
- `tools/build/` - provision, rebuild, sign and verify scripts.

## Sources

- `archived/decoded/` - the tree under test; its counts and manifest values are the expected values listed above.
- `archived/README.md` - the documented meaning of every pinned count.
- `tools/build/verify-build.ps1` - the comparator exercised by `Test-VerifyBuild.ps1`, and the definition of signature versus payload entries.
- `baseline/archived.apk`, `upstream/official-2.7.6.apk` - the tracked fixtures; their hashes are in the two READMEs beside them.
- `tests/build/Test-ArchivedDecoded.ps1`, `tests/build/Test-VerifyBuild.ps1`, `tests/build/run-all.ps1` - the test implementations.
