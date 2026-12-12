# Testing and verification

This document retains historical test mechanics and recorded measurements. For current change-specific requirements use [build and test matrix](build-and-test.md). An exit of zero can include skips; a self-comparison does not establish fresh rebuild equivalence.

Every check in this repository is a script that exits 0 or non-zero. There is no
test framework, no test runner dependency and no network requirement anywhere in the
list. This document says what exists, what each check proves, and — in §6 — what none
of them proves.

Two rules frame the whole document:

- A check that has not been run this pass is `[unverified]`, whatever it says in its
  own output.
- A green suite is evidence about the files, not about the program. Nothing here
  installs, launches or observes the application.

## 1. Inventory

| Check | Command | Proves | Result on 2026-12-12 |
|---|---|---|---|
| Build smoke suite | `tests/build/run-all.ps1` | The frozen tree and the comparator tooling have not drifted | exit 0, **72 + 12 checks**, no skip in a clone `[verified]` |
| Structural invariants | `tests/build/Test-ArchivedDecoded.ps1` | `archived/decoded` still has the pinned file counts, manifest values, ABI set, ELF32-ness and cleanliness | 72 checks pass `[verified]` |
| Comparator self-test | `tests/build/Test-VerifyBuild.ps1` | `verify-build.ps1` passes the tracked baseline pair, fails it under `-SignaturePolicy Strict`, and fails the official 2.7.6 sample as a negative control | 12 checks pass `[verified]` |
| Payload comparison | `tools/build/verify-build.ps1` | A candidate APK carries the same payload entries as the reference baseline | `result=PASS` on the rebuild; 4,658 differences against official 2.7.6 as a negative control `[verified]` |
| Container diff | `tools/verification/apk-diff.py` | Per-entry size/CRC/SHA-256 equivalence with an ignore list for signature blocks | `archived.apk` vs `archived-rebuilt.apk`: 2,393 = 2,393 entries, 0 content differences, 1 ignored difference (`META-INF/ANDROIDD.RSA`), exit 0 `[verified]` |
| Repository hygiene | `tools/verification/repo-hygiene.py` | No drive letters, no absolute user paths, no Windows reserved names, no forbidden binaries, no oversized files, no secret patterns outside the frozen tree | On this tree: exit 0, 0 errors, 0 warnings, 890 vendored, 18,740 files scanned. Control cases: `clean` + exit 0 on a clean tree, 4 errors + exit 1 on a seeded tree, 394 errors on the legacy `tools/` tree before it was relocated `[verified]` |
| Class-map reproduction | `tools/analysis/deobfuscation-map.py map` then `verify` | The stored map is exactly what the frozen tree produces, and every `.source` re-read agrees with it | map reproduced exactly: 4,219 obfuscated classes, 3,645 recovered (86.39 %); `verify` PASS, 0 problems `[verified]` |
| Tool smoke tests | see `../../tools/README.md` "Verification record" | Each retained tool runs against a real input and has one recorded failure path | per-tool, mixed `[verified]` / `[unverified]`; read the table, not this sentence |

Nothing in this list needs a JDK, except the build chain. Nothing needs a device.

## 2. `tests/build/run-all.ps1` — the default gate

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

Three conditions produce a documented SKIP rather than a failure, and only the
second one can occur in a clone: the character-bundle size check (when the bundle is
absent the asset count expectation becomes 48 instead of 49 — impossible in a clone,
the bundle is tracked), the "exactly one differing signature entry" assertion in
`Test-VerifyBuild.ps1` (the historical `archived-rebuilt.apk` is deliberately not
tracked, so the comparator compares the baseline with itself instead), and the
negative control (impossible in a clone, the official 2.7.6 sample is tracked). A
skip is printed with its reason and counted separately, so a green result never
pretends the coverage is identical to a full run.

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
  it from the whole payload: one equal hash is an independent confirmation that no
  payload entry differs.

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

Run these before staging anything. Stop at the first non-zero exit.

| # | Run | When |
|---|---|---|
| 1 | `python tools\verification\repo-hygiene.py` | Always |
| 2 | `powershell -NoProfile -ExecutionPolicy Bypass -File tests\build\run-all.ps1` | Always |
| 3 | `python tools\analysis\deobfuscation-map.py verify --decoded archived/decoded --map data/mappings/class-name-map.json` | When anything in `data/mappings/` changed, or `archived/decoded/` changed |
| 4 | Build loop: `rebuild.ps1`, then `verify-build.ps1` | When `archived/decoded/` or `tools/build/` changed |
| 5 | `python tools\verification\apk-diff.py` against the same pair | When a comparison result is disputed |
| 6 | `git status --porcelain` and `git ls-files --others --exclude-standard` read line by line | Always, last |

Steps 1 and 2 are the whole gate for a documentation-only change. Steps 3–5 exist for
changes that can make a stored fact wrong.

Reading `repo-hygiene.py` output: the scanner walks the **working tree**, not the
index, so it also reports files `.gitignore` already keeps out. Findings whose path
starts with `archived/decoded/` are reclassified as `vendored` and do not gate
acceptance unless `--gate-vendored` is passed, because the frozen tree legitimately
contains resource art, the vendor's own key constants and the public `CERT.RSA`.

Measured on this tree `[verified]`: `0 error(s), 0 warning(s), 890 vendored, 18740 files
scanned`, exit 0. That is the healthy shape — every finding is inside the frozen tree —
and it means a *new* error-level finding is almost certainly yours. If one appears
outside `archived/decoded/`, do not reach for `--exclude` until you have read it: use
`git ls-files --others --exclude-standard` to see whether the file could actually be
committed, and fix the file rather than the scan.

## 6. What none of these checks proves

This is the paragraph to read before you claim anything works.

- **No device, no runtime.** No build from this pass was installed on hardware. A
  passing suite says nothing about launching, rendering, permissions at runtime,
  crash behaviour or Live2D compositing. Every runtime statement in `docs/` is
  `[inferred]`.
- **No offline-surrogate proof.** The idea that a data-layer stub can restore the
  assistant features was never executed on a device; it is a code-path argument
  (`../research/offline-feasibility.md` §9).
- **No backend probe.** Whether `mimikko.cn` endpoints are currently reachable was not
  tested; "dead backend" is `[reported]`.
- **No download-path proof.** `provision-toolchain.ps1`'s download branch could not be
  exercised because the verification host had no outbound network. The SHA-256 pins
  were computed from local file bytes; whether the same bytes are still served at the
  pinned URLs is `[unverified]`, and the platform-tools archive hash is not pinned at
  all — only `adb.exe` is.
- **No PowerShell 7.** `pwsh` does not exist on the verification host. Both editions
  are targeted; only 5.1 is proven.
- **No whole-file reproducibility.** Zip timestamps and the signature block are not
  deterministic, so a file-level SHA-256 is not a valid acceptance criterion and no
  check here asserts one.
- **No licensed artefact's integrity.** The character bundle is checked by size only;
  its SHA-256 is recorded in `external-assets-and-dependencies.md` but no automated
  check compares it.
- **No isolation guarantee.** `tests/build/run-all.ps1` isolates tests from each other
  by process, not from the working tree. A test that writes would pollute the frozen
  tree; none currently does, and `Test-ArchivedDecoded.ps1` would report it.

Anything in this list that you close has to be closed with a measurement on a host
that has the missing piece, and the row moves from `[unverified]` to `[verified]` in
`../../tools/README.md` or `known-limitations.md` in the same change.

## Sources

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
