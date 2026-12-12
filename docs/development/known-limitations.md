# Known limitations

What this project has not proven, what that costs, and what closing each item would
take. Nothing here is a defect being excused; each row is a gap that a reader could
otherwise assume was closed.

Rule for this document: an item leaves the list only when it has been measured on a
host that has the missing piece, and the row is replaced by the measurement. Upgrading
a row to "resolved" without that is the failure mode this file exists to prevent.

## 1. The seven open items

| # | Limitation | Impact | What would close it |
|---|---|---|---|
| 1 | **No on-device testing was performed in this pass.** | Every statement about runtime behaviour in `docs/` is `[inferred]`. Nobody has observed the rebuilt package launch, render the character, request permissions, or crash. The "offline surrogate restores the assistant features" idea is a code-path argument that has never run on hardware (`../research/offline-feasibility.md` §9). | Attach a 32-bit-capable device or an emulator with a 32-bit ABI, install a signed build, run `tools/device/device-smoke.ps1`, and record the cold-launch, screenshot and crash-scan result. Then re-grade every runtime claim in `docs/architecture/`. |
| 2 | **The provisioner's download path was never exercised, and one hash is unpinned.** The verification host had no outbound network. The SHA-256 pins were computed from local file bytes, so the corresponding upstream URLs are `[unverified]`. The platform-tools archive has no archive-level hash at all — only `adb.exe` is verified after extraction. | On a fresh host, provisioning is the least-proven step: a moved or re-cut upstream release either fails the hash check (safe, but blocking) or, for platform-tools, installs an unverified archive whose `adb.exe` may or may not match. | Provision on a networked host, compare each downloaded byte stream against the recorded hash, record the archive hash for platform-tools, and pin it as the default in `tools/build/provision-toolchain.ps1`. |
| 3 | **PowerShell 7 was never run.** `pwsh` does not exist on the verification host. Every script was executed on Windows PowerShell 5.1.26100.7920 only. | The scripts target both editions by construction, but a 7-only incompatibility — `Set-StrictMode` behaviour, native stderr handling, `Add-Type` availability — would be discovered by the first PowerShell 7 user, not here. | Run `tests/build/run-all.ps1` and the full build loop under `pwsh` 7 and record both results in `../../tools/README.md`. Until then every command in `docs/` uses `powershell -File` for the proven edition. |
| 4 | **The signing key for the historic build is lost.** The baseline was signed with a locally generated debug key whose private key exists in no workspace. | A rebuilt package is a different application identity. It cannot update an installed copy in place, and no amount of rebuild work changes that. Anyone installing a rebuild must uninstall first and loses the app's local data. | Nothing, by this project. Only the original key holder could close it. The consequence is permanent and is why no further patched versions are produced (`legacy-implementation-policy.md` §6). |
| 5 | **Superseded 2026-12-12: a fresh clone could not build byte-faithfully, because `archived/decoded` contained neither `lib/` nor the character bundle.** The character bundle, the ten native libraries, the framework cache and the reference baseline are now tracked, so a clone builds after provisioning the toolchain (`../decisions/0009-track-the-build-inputs-in-the-private-remote.md`). What remains open is the consequence of that decision: the repository carries 225 MB of unlicensed vendor payload, which is only defensible while the remote stays private. | The original impact — a clone that could not be built at all — is closed. What is not closed is that no build produced from a clone has been run on a device (item 1). | Nothing further for the build. Re-run `tests/build/run-all.ps1` and `tools/build/verify-build.ps1` on a fresh clone to confirm the tracked payload is what the baseline carries. |
| 6 | **The de-obfuscated shadow-tree rebuild has two known edge cases and a tie-break divergence.** A jadx file stem that is a Java keyword, and a stem present in more than one dex. The regenerated tree is complete at 7,639 files, but its plain-name tie-break differs from the legacy tree for about 75 classes. | The class-name map is unaffected — it is derived from `.source` attributes, not from the tree — so every stored fact stays checkable. Only a *regenerated* shadow tree can differ from the legacy one for those ~75 classes, which matters if someone diffs a fresh regeneration against an old copy. | Implement deterministic disambiguation for keyword stems and cross-dex stems in the generator, then regenerate and record the resulting diff. Until then, treat a fresh shadow tree as "complete, not identical", and rely on `deobfuscation-map.py verify` for the facts. |
| 7 | **The mother build `app.apk` — the origin of the whole patch lineage — is not in this repository.** It exists only in the read-only historical workspace and in the local archive. | The 19-generation patch history cannot be re-derived from this repository alone; the provenance chain for the repackaging step is cited, not reproducible here. Everything downstream of it (the frozen tree, the baseline APK) is present. | Copy it into the local archive with a recorded hash and cite it from `../research/version-lineage.md` §3.2, or accept the chain as `[reported]` where it depends on it. Do not add it to Git: it is a 76 MB vendor-derived APK. |

## 2. Adjacent gaps recorded elsewhere

These are real, are documented in the documents named, and are not repeated as
rows above because they are narrower than a project-level limitation.

| Gap | Where it is recorded |
|---|---|
| No "dead backend" probe: whether the `mimikko.cn` endpoints are currently reachable was not tested, so the claim is `[reported]` | `../research/offline-feasibility.md` §9 |
| The Live2D viewer was never rendered in a browser. `index.html` and `voice.js` pass `node --check` and are served with HTTP 200, nothing more | `../../tools/README.md` verification column |
| `adb-probe.py` and `device-smoke.ps1` were verified only against a stub `adb`, never against hardware | `../../tools/README.md` verification column |
| No whole-file SHA-256 is reproducible for an APK: zip timestamps and the signature block are non-deterministic | `build-guide.md` §4, `../../archived/README.md` |
| The character bundle is verified by size only; its recorded SHA-256 is not checked automatically | `external-assets-and-dependencies.md` §3 |
| jadx output depends on the jadx version, so a regenerated Java tree is not bit-stable across versions | `external-assets-and-dependencies.md` §9 |
| The environment variables that should locate the toolchain are stale: `ANDROID_HOME` and `ANDROID_SDK_ROOT` point at a directory that no longer exists and `JAVA_HOME` at another one, so a build works only when both are set explicitly. Two working SDKs exist on the host (platforms 34/35/36, build-tools 35.0.0/36.0.0) but neither is registered, and the host has JDK 21 only, not the JDK 17 that `AGENTS.md` §5 names | A reader following §5 literally believes there is no SDK. The AGP build was measured only after both were set by hand, and a fresh host has to be told where they are | `../research/source-recovery-pipeline.md` §1 records the two SDK paths, the Gradle distribution and the cache that make the build work; `../../experiments/gradle-recovery/README.md` lists the six environment variables. This row is not a defect in the project, it is an unregistered machine. A later pass could not reproduce the AGP build at all: the configured `GRADLE_USER_HOME` resolves the plugin marker but holds no AGP 9.1.0 artifact, so `:app:assembleDebug` stops at `Could not download gradle-9.1.0.jar … No cached version available for offline mode` while Gradle itself (9.3.1) and JDK 21 run fine. The aapt2 half of the resource pipeline does not depend on AGP and was re-run in that pass |
| Two large upstream downloads (platform-28, build-tools r34) were dropped mid-stream by the network policy proxy while small files from the same host succeeded, so the SDK could not be provisioned that way; the build uses the two pre-existing SDKs and an offline Gradle cache instead | Nothing is blocked, but a host without a local SDK still cannot build, and `compileSdk` is 34 rather than the `targetSdk 28` generation the app was written against | `../research/source-recovery-pipeline.md` §1 |
| No `R` class can be generated for the shipped resource table: sixteen shipped resource names are Java keywords (`do` and `if` in each of `attr`, `color`, `dimen`, `drawable`, `id`, `layout`, `string`, `style`), and aapt2 aborts every symbol output with `invalid symbol name 'com.mimikko.mimikkoui:attr/do'` | New Java that wants `R.*` against the shipped table has nothing to compile against; the identifiers themselves are unaffected, because the decompiled code carries them as integer literals. Renaming is not available — the names are program semantics | `../research/source-recovery-pipeline.md` §3.5.1, `../../experiments/gradle-recovery/reports/resource-table-reconciliation.md` §5 |
| Behaviour equivalence between the frozen build and any reconstruction is designed but not observed: no device and no emulator with a 32-bit ABI | `../research/review-report.md` §behaviour-comparison test design |
| The frozen tree itself trips the hygiene scanner: resource art, the vendor's own key constants, the public `CERT.RSA` and two hardcoded drive-path literals inside third-party smali. These are reclassified as `vendored` and do not gate, because they are part of the archived record | `sensitive-data-policy.md` §7, `testing-and-verification.md` §5. Measured on this checkout after the payload became tracked: `repo-hygiene: 0 error(s), 0 warning(s), 906 vendored, 7 tracked-by-design, 26599 files scanned` (`python tools/verification/repo-hygiene.py`, 2026-12-12). Neither count is fixed — they move with the tree and with what is staged — so quote the number with the command that produced it |

## 3. What is not on this list

Stated so the list is not read as "nothing works":

- The rebuild is verified equivalent to the baseline, entry for entry: 2,393 = 2,393
  entries, 0 unique either side, 0 payload content mismatches `[verified]`.
- Two independent rebuilds produced identical payloads; the comparator was shown to
  fail correctly on a 4,658-difference negative control `[verified]`.
- Signing and v1/v2/v3 verification work with an externally supplied keystore
  `[verified]`.
- The class-name map is reproducible byte-identically and re-verifies against every
  `.source` in the tree `[verified]`.
- The structural test suite passes on the frozen tree, 57 + 11 checks, 1 documented skip `[verified]`.

The distinction the list enforces: the *files* are verified, the *program* is not.

## 4. Adding an item

Add a row when you could not run something a reader might assume you ran. State the
missing piece, the consequence and the closure condition in the same three columns.
If the gap is narrower than a project-level limitation, add it to §2 instead and put
the detail in the document that owns it.

Do not add an item that a cheaper check already covers — check
`testing-and-verification.md` §1 first.

## Sources

- `<local-archive>/_coord/SPEC.md` §5 (evidence grading), §6 (truth discipline) — the
  obligation this document discharges.
- `archived/README.md` — "What cannot be reproduced, and why", and the note that the
  verification host had no network and no PowerShell 7.
- `tools/build/provision-toolchain.ps1` lines 22–34, 116–128, 276–300 — the
  platform-tools hash gap and the unexercised download path.
- `tools/build/rebuild.ps1` lines 1–26, 233–303 — the refusal to build without the
  excluded inputs, and the bundle size check.
- `docs/development/external-assets-and-dependencies.md` §3, §9 — bundle and APK
  hashes, jadx version dependence, unpinned artefacts.
- `docs/research/offline-feasibility.md` §9 — the unproven offline substitution and
  the unprobed backend.
- `docs/research/deobfuscation.md` §5, §7 — the shadow-tree regeneration path and its
  failure modes.
- `docs/research/version-lineage.md` §3.2, §3.3 — the mother build's location and what
  does not exist anywhere.
- `docs/development/testing-and-verification.md` §1, §6 — the checks that do exist and
  what they do not prove.
- `docs/development/build-guide.md` §4 — the measured build and verification results.
- `docs/development/legacy-implementation-policy.md` §6 — why the signing-key loss is
  permanent.
- `tools/README.md` — per-tool verification status for the viewer and the device tools.
