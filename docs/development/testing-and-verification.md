# Testing and verification

This document retains historical test mechanics and recorded measurements. For current change-specific requirements use [build and test matrix](build-and-test.md). An exit of zero can include skips; a self-comparison does not establish fresh rebuild equivalence.

Use these notes to interpret older results, not to select today's gate. The scripts below concern legacy inputs, not product behavior. The [CI policy tests](../../tests/ci/test_policy.py) and [fresh unsigned comparison](build-and-test.md#legacy-reproduction) are separate checks.

## 1. Inventory

| Check | Command | Proves | Result on 2026-12-12 |
|---|---|---|---|
| Build smoke suite | `tests/build/run-all.ps1` | The frozen tree and the comparator tooling have not drifted | exit 0, **72 + 12 checks** in the recorded environment; not a clean-clone expectation `[verified]` |
| Structural invariants | `tests/build/Test-ArchivedDecoded.ps1` | `archived/decoded` still has the pinned file counts, manifest values, ABI set, ELF32-ness and cleanliness | 72 checks pass `[verified]` |
| Comparator self-test | `tests/build/Test-VerifyBuild.ps1` | `verify-build.ps1` tests the available comparison pair and rejects the official 2.7.6 control | 12 checks pass `[verified]` |
| Payload comparison | `tools/build/verify-build.ps1` | A candidate APK carries the same payload entries as the reference baseline | `result=PASS` on the rebuild; 4,658 differences against official 2.7.6 as a negative control `[verified]` |
| Container diff | `tools/verification/apk-diff.py` | Per-entry size/CRC/SHA-256 equivalence with an ignore list for signature blocks | `archived.apk` vs `archived-rebuilt.apk`: 2,393 = 2,393 entries, 0 content differences, 1 ignored difference (`META-INF/ANDROIDD.RSA`), exit 0 `[verified]` |
| Repository hygiene | `tools/verification/repo-hygiene.py` | No drive letters, no absolute user paths, no Windows reserved names, no forbidden binaries, no oversized files, no secret patterns outside the frozen tree | On the earlier tree: exit 0, 0 errors, 0 warnings, 890 vendored, 18,740 files scanned. Control cases: `clean` + exit 0 on a clean tree, 4 errors + exit 1 on a seeded tree, 394 errors on the legacy `tools/` tree before it was relocated `[verified]` |
| Class-map reproduction | `tools/analysis/deobfuscation-map.py map` then `verify` | The stored map is exactly what the frozen tree produces, and every `.source` re-read agrees with it | map reproduced exactly: 4,219 obfuscated classes, 3,645 recovered (86.39 %); `verify` PASS, 0 problems `[verified]` |
| Tool smoke tests | see `../../tools/README.md` "Verification record" | Each retained tool runs against a real input and has one recorded failure path | per-tool, mixed `[verified]` / `[unverified]`; read the table, not this sentence |

Nothing in this list needs a JDK, except the build chain. Nothing needs a device.

## 2. `tests/build/run-all.ps1` for the frozen build

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tests\build\run-all.ps1
```

Runs every `Test-*.ps1` in its own Windows PowerShell process, so a crash in one test
cannot poison the next. A test passes when it exits 0, which includes the documented
SKIP paths. Exit 1 means at least one assertion failed. Output is one
`test=<name> exit=<code> result=PASS|FAIL` line per test plus a summary.

`Test-ArchivedDecoded.ps1` asserts, among other things `[verified]`:

- required files and directories exist in `archived/decoded`;
- smali file counts per dex root are 6,650 / 6,078 / 3,431 / 1 — **16,160** total;
- `res/` holds 2,353 files in 74 directories; `assets/`, `META-INF/services/`
  (15 files), `original/`, `unknown/` and `kotlin/` match their recorded counts;
- `apktool.yml` still records apktool 2.9.3, `minSdkVersion 19`, `targetSdkVersion 28`,
  `versionCode 114514`, `versionName 4.0.1`;
- `AndroidManifest.xml` still declares `com.mimikko.mimikkoui`, 36 `uses-permission`
  entries, 6 permission declarations, and `android.permission.INTERNET`;
- the native ABI set is exactly `armeabi-v7a` and `x86`, with no `arm64-v8a`, and
  every `.so` is ELF32 with the machine type its ABI implies;
- the tree contains no build residue, editor backups, OS junk, zero-byte files or
  committed build artefacts.

[verified] In the [CI smoke run](../../tools/verification/ci.py), the baseline is compared with itself, the official sample must be rejected, and only `baseline_single_signature_difference` may be skipped. A historical rebuilt APK in the external archive can change the local test path. Other local skips, such as a missing bundle or comparison input, require investigation even if the runner exits zero.

If an assertion fails, the usual explanation is that the tree changed, not that the
test is stale. Check what changed before editing an expectation, and update
`../../archived/README.md` in the same change, because that is where the same numbers
are documented as facts.

## 3. `tools/build/verify-build.ps1` — the acceptance gate for a build

Compares two APKs entry by entry: name sets both ways, per-entry SHA-256, entry counts,
the `META-INF/MANIFEST.MF` digest list, and the X.509 fingerprint of every
`META-INF/*.RSA`.

Comparison rules that matter when you read its output:

- Signature entries are `META-INF/*.SF`, `*.RSA`, `*.DSA`, `*.EC` and
  `META-INF/MANIFEST.MF`. Everything else, **including `META-INF/services/…`**, is
  payload and is always compared strictly.
- A payload difference always fails the comparison. A signature difference does not,
  because a re-signed rebuild is the normal case. `-SignaturePolicy` selects the
  behaviour: `Expected` (default) reports it, `Strict` fails on it, `Ignore` prints
  only the certificate fingerprints.
- `META-INF/MANIFEST.MF` is also compared as a single hash, because the signer derives
  it from the whole payload: it can help explain a signed-pair comparison but does not
  replace entry-by-entry payload checks.

Exit codes: 0 comparison passed, 2 unexpected differences, 1 usage or IO error.

The measured results are in `build-guide.md` §4. What makes them credible is the
negative control: the same comparator, run over the baseline against the official
2.7.6 APK, reported 4,658 differences. It does not pass everything.

## 4. `tools/verification/apk-diff.py` — the same question, Python edition

A container-level comparison with a default ignore list for the signature block. It
exists because "apktool output is byte-identical to the archived APK apart from the
signature" is a claim that has to be re-measured, not remembered. Use it when
`verify-build.ps1` is not available (a non-Windows host), or to double-check a
`verify-build.ps1` verdict by a second implementation.

```bash
python tools/verification/apk-diff.py <reference.apk> <candidate.apk> --json
```

Exit codes: 0 equivalent after `--ignore`, 1 differences found, 2 bad input.

## 5. The acceptance sequence

Use the [validation matrix](build-and-test.md#scope-specific-validation) and [outgoing review](sensitive-data-policy.md#7-review-before-committing). A historical pass count is not an expected result for another revision. Report which pair was compared, signature policy, payload differences and skipped assertions.

## 6. What none of these checks proves

A matching payload or static API surface cannot establish that an installation launches, that the character reacts to touch, that local progression persists, or that a replacement works offline. Record those observations separately under [product runtime evidence](build-and-test.md#product-runtime-evidence). See [known limitations](known-limitations.md) for the remaining gaps.

## Sources

- [CI driver](../../tools/verification/ci.py), lines 180–235 and [comparison tests](../../tests/build/Test-VerifyBuild.ps1), lines 99–197.
- `tests/build/README.md` — test inventory, assertion counts, the two documented
  skips, the rule about changing an expected number.
- `tests/build/run-all.ps1` — runner behaviour, per-test isolation, output format,
  exit codes.
- `tests/build/Test-ArchivedDecoded.ps1` — the pinned invariants enumerated in §2.
- `tests/build/Test-VerifyBuild.ps1` — comparator self-test, including the strict-mode
  failure assertion.
- `tools/build/verify-build.ps1` lines 1–66 — comparison rules, signature policies,
  exit codes.
- `tools/verification/apk-diff.py` lines 1–30 — purpose, default ignore list, exit
  codes.
- `tools/verification/repo-hygiene.py` lines 1–30, 47–87 — the checks it performs,
  exit codes, `--strict`, `--json`, `--check`, `--exclude`.
- `tools/analysis/deobfuscation-map.py` lines 1–40, and its `verify` subcommand —
  what reproduction means for the class map.
- `tools/README.md` "Verification record" — per-tool smoke-test results, including the
  stub-`adb` results for `device/adb-probe.py` and `device/device-smoke.ps1` and the
  `[unverified]` rendering note for the viewer.
- `archived/README.md` — the measured verification results and the negative control.
- `docs/development/build-guide.md` §4, §5 — expected build output and failure
  recovery.
- `docs/development/sensitive-data-policy.md` §7 — classification of hygiene
  findings.
- `docs/research/offline-feasibility.md` §9 — what was never proven offline.
- `docs/development/known-limitations.md` — the same gaps recorded with impact and
  closure conditions.
