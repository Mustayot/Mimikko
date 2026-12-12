# Mimikko

A reverse-engineering research repository for a 2020 Android home-screen
replacement ("launcher") with an embedded Live2D character companion, published as
`com.mimikko.mimikkoui`, and for the frozen legacy implementation that this
project reverse-engineered and kept patching.

The application is a real Launcher3 fork that declares
`android.intent.category.HOME` and injects a Live2D character as a widget into its
own workspace. It bundles a large first-party feature set (notes, schedule,
wallpaper, album, check-in, store, account) and a business layer that used to talk
to `mimikko.cn` services which no longer exist. The version it was built from is
the official 2.7.6 desktop release, repackaged locally in 2023 and then patched 19
times; that frozen result is what `archived/` contains
(`docs/research/version-lineage.md`).

## Read this first

Three facts decide whether you can do anything with this checkout.

1. **This checkout is the primary working copy, and it is almost self-contained.**
   The frozen apktool project, the character bundle, the ten native libraries, the
   reference baseline APK, the apktool framework cache and one generated Java tree
   are all tracked here. What a *rebuild* still needs from outside is a JDK 17 and
   the pinned apktool/signer jars, which `tools/build/provision-toolchain.ps1`
   downloads and hash-checks. Nothing else has to be restored from a private
   machine's disk any more (ADR
   `docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md`).
2. **The Java tree is a reading aid, not source code.** `reference/source/` is
   jadx output with recovered class names: 7,639 files that do not compile, with
   hard-coded resource ids and unstructured control flow. The buildable artefact is
   `archived/decoded/`, an apktool project. `reference/README.md` says which is
   which, and `docs/research/modernization-feasibility.md` §3 says why the Java
   cannot be compiled.
3. **This is unlicensed third-party material, kept for interoperability research.**
   None of the application code, resources, models, textures or voice audio in
   `archived/`, `baseline/`, `upstream/` or `reference/` was written by this
   project, and none of it is MIT-licensed or otherwise granted to you. The remote
   is private, there is no release, no binary download and no mirror. Read
   `THIRD_PARTY_NOTICES.md` before you copy, publish, distribute or install
   anything from this repository.

Everything that can be checked without a JDK — reading the documentation, browsing
the Java reference tree, running the analysis tools, running the structural tests,
scanning for policy violations — works from a bare clone, offline.


## What is tracked and what is not

| Tracked in Git | Not tracked |
|---|---|
| The frozen apktool project `archived/decoded/`: 16,160 smali files across four dex roots, 2,353 resource files, `AndroidManifest.xml`, `apktool.yml`, `META-INF/`, `original/`, `unknown/`, `kotlin/` | The rebuilt APK copies (`archived-rebuilt.apk`, the v01–v18 patch line) |
| Its build inputs: the character bundle `assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` (49,705,224 B) and the ten native libraries under `lib/` (`armeabi-v7a`, `x86`) | Toolchain binaries: `apktool.jar`, `uber-apk-signer.jar`, platform-tools, the JDK |
| `reference/source/` — the 7,639-file generated Java tree with recovered class names — plus `reference/source-index.tsv` and the curated `reference/annotated/` | The jadx tree without recovered names (regenerable; the obfuscated identifiers live in `data/mappings/`) |
| `baseline/archived.apk` (the reference of every comparison), `upstream/official-2.7.6.apk` and `upstream/official-launcher-1.0.1-962.apk` | `archived-rebuilt.apk`, the intermediate mother build, and the v01–v18 patched APKs |
| `dependencies/framework/1.apk`, the apktool framework cache the build decodes against | Any keystore, key or signing credential |
| The documentation in `docs/`, the derived data in `data/`, the tooling in `tools/`, the tests in `tests/`, the reconstruction experiments in `experiments/` | Screenshots, logcat dumps, UI dumps, the `.venv`, `node_modules`, build caches, the SQLite code index |
| The root policy files: this README, `AGENTS.md`, `CONTRIBUTING.md`, `SECURITY.md`, `THIRD_PARTY_NOTICES.md`, `.gitignore`, `.gitattributes`, `.editorconfig` | Device evidence and raw research notes that carry runtime identifiers or absolute personal paths |

Measured effect of that policy `[verified]` on 2026-12-12 with
`git ls-files`: **26,603 files, 407,867,804 bytes (407.9 MB / 389.0 MiB)**, of which
18,664 are the frozen apktool project, 7,783 are the reference tree and 156 are the
documentation, data, tooling, tests, experiments and root policy files. 15 of the
tracked files are APK/ZIP/SO payload entries and account for 225 MB of that total.
The rules that produce those numbers are in `.gitignore`, the payload decision is
`docs/decisions/0009`, and the per-class reasoning is in
`docs/development/third-party-material.md`.


## Repository map

| Path | What it is | Start here if you want to |
|---|---|---|
| `archived/decoded/` | The frozen apktool project of the legacy build: smali bytecode, resources, manifest. No Java sources, no Gradle project. | Change or read the program itself. `archived/README.md` explains what it is and what cannot be reproduced. |
| `archived/README.md` | What the archive is, its lineage, its build, its measured facts, its retired scripts. | Understand the frozen tree before touching it. |
| `reference/` | The generated Java reading of the same classes: `source/` (7,639 files), `source-index.tsv` (Java file → smali class), `annotated/` (141 files with descriptor, recovered name and member symbols in the header). **Not source code, not buildable.** | Read the program as Java instead of smali. Begin with `reference/README.md` and `annotated/`. |
| `baseline/archived.apk` | The reference build the rebuild is compared against. 77,954,996 B, SHA-256 `a71335e7…756207`. | Run the acceptance gate. `baseline/README.md`. |
| `upstream/` | The two official vendor samples: 2.7.6 (the comparator's negative control) and the 1.0.1 plug-in launcher. | Cross-version comparison. `upstream/README.md`. |
| `dependencies/framework/1.apk` | The apktool framework cache `apktool b` resolves against; `apktool.yml` pins `usesFramework.ids: [1]`. | Build offline without seeding a cache. `dependencies/README.md`. |
| `docs/architecture/` | Six documents describing the program as it is: application lifecycle, launcher subsystem, Live2D rendering, character assets, network and protocols, and an overview that indexes the rest. | Learn how the application works. Begin with `docs/architecture/overview.md`. |
| `docs/research/` | Nine documents of investigation results: version lineage, patch history and defects, de-obfuscation, asset formats and encryption, offline feasibility, modernization feasibility, platform compatibility and security, the upstream 4.x study, and the evidence index. | Find out what was proven, what was only reasoned, and what is still open. |
| `docs/development/` | The engineering standards and procedures: environment, build, testing, documentation style, tool conventions, legacy policy, known limitations, secrets policy, third-party verdicts, external dependencies. | Set up a host and run the build chain. Begin with `docs/development/README.md`. |
| `docs/decisions/` | Architecture decision records, `0001`–`0009`, including `0009`, which reverses the payload exclusions of `0003`, `0004` and `0006` for this private remote. | Know why the repository is shaped this way. |
| `data/mappings/` | The de-obfuscation deliverable: 4,219 obfuscated classes mapped, 3,645 recovered names, the rules that derive them, plus a keyword index. | Look up what an obfuscated class actually is. |
| `data/contracts/` | Interface and data contracts extracted from the code: Retrofit endpoints, servant beans, status constants, asset formats. | Work on the network layer or the asset format without re-reading smali. |
| `tools/` | Sixteen retained tool entry points in five categories (`build`, `analysis`, `device`, `assets`, `verification`), each with a documented interface and a recorded verification status. 228 superseded one-shot scripts were relocated out of the repository. | Run an analysis or a build. `tools/README.md` is the inventory. |
| `tests/build/` | Three offline smoke-test scripts that guard the frozen tree and the comparison tooling: 72 + 12 checks, no skip in a clone, no JDK, no network, no device. | Confirm nothing drifted. |
| `SECURITY.md` | How to report a security problem, and which risks are accepted by design. | Report a vulnerability or check the accepted-risk list. |
| `THIRD_PARTY_NOTICES.md` | What in this repository belongs to somebody else, under which terms. | Before you reuse anything. |

## State of the build and verification

All results below were produced on 2026-12-12 and are `[verified]` by the commands
named beside them. Nothing in this section was inferred.

| Check | Command | Result |
|---|---|---|
| Rebuild | `tools/build/rebuild.ps1` | exit 0, 75–119 s across runs, output 77,765,294 B. `-StageAssets` is no longer needed: the bundle and the libraries are in the tree |
| Payload comparison against the archived baseline | `tools/build/verify-build.ps1` | `result=PASS`: 0 payload content mismatches and 0 non-signature entries unique to either side. The reference holds 2,393 entries and the unsigned candidate 2,390; the three-entry gap is exactly `META-INF/MANIFEST.MF`, `META-INF/ANDROIDD.SF` and `META-INF/ANDROIDD.RSA`, which signing writes. The tool reports signature entries in their own counters (`signature_only_in_reference`), not in `only_in_*`, which is why `entries_hashed` is 2,393 while `candidate_entries` is 2,390. |
| Determinism | two independent rebuilds, compared with each other | identical payloads |
| Negative control | baseline against the official 2.7.6 build (both tracked; asserted by `tests/build/Test-VerifyBuild.ps1`) | 4,658 differences reported, i.e. the comparator does not pass everything |
| Signing | `tools/build/sign-apk.ps1` with a freshly generated keystore outside the repository | v1, v2 and v3 signatures verify |
| Class-name map reproduction | `tools/analysis/deobfuscation-map.py map` then `verify` | map reproduced exactly: 4,219 obfuscated classes, 3,645 recovered (86.39 %); `verify` reports PASS with 0 problems |
| Structural and comparator tests | `tests/build/run-all.ps1` | exit 0, 72 + 12 checks, 0 skips |
| Repository hygiene | `tools/verification/repo-hygiene.py` | exit 0: 0 errors, 0 warnings, 906 findings classified as vendored (inside `archived/decoded/` and the generated `reference/` tree) and 7 as tracked-by-design (the payload in section "What is tracked"), 26,599 files scanned |
| Auxiliary files verified | `Get-FileHash` over the bundle, the baseline, both official samples and the framework cache | every SHA-256 equals the value pinned in `docs/development/external-assets-and-dependencies.md` §3 |
| Remote | `git ls-remote origin` and the GitHub API | private repository, `main` at the commit named in "Scope and legal position" |

Toolchain actually used: apktool 2.9.3 on Eclipse Temurin JDK 17.0.20.1, with
uber-apk-signer 1.3.0. Every script was executed on Windows PowerShell 5.1.
PowerShell 7 was not present on the verification host, so 5.1 is the only proven
edition.

What that does **not** establish: no build from this pass was installed on a
device, so every statement about runtime behaviour in `docs/` is `[inferred]`, and
no offline or modernization idea has been proven on hardware. The full list, with
impact and closure conditions, is in `docs/development/known-limitations.md`.

## Five-minute quick start

Prerequisites for the read-only path: Windows, Python 3.9 or newer on `PATH`, and
Windows PowerShell 5.1. No JDK, no Android SDK, no network.

```powershell
# 1. Confirm the interpreter.
python --version

# 2. Guard the frozen tree and the comparison tooling. 72 + 12 checks, offline.
powershell -NoProfile -ExecutionPolicy Bypass -File tests\build\run-all.ps1

# 3. Scan the working tree for policy violations: drive letters, absolute user
#    paths, Windows reserved names, forbidden binaries, oversized files, secrets.
python tools\verification\repo-hygiene.py

# 4. Read the two documents that tell you what the program is.
#    docs\architecture\overview.md
#    docs\research\version-lineage.md
```

`pwsh -File <script>` is the equivalent invocation once PowerShell 7 is installed;
the scripts are written for both editions but only 5.1 is proven.

To rebuild the APK you need two more things: a JDK 17 and the pinned toolchain. The
character bundle, the native libraries, the framework cache and the reference
baseline are all in this checkout, so no local archive is required. Then:

```powershell
# 5. Fetch and verify the pinned toolchain into a git-ignored cache.
#    Verify-only afterwards with -Check; neither mode writes into tracked paths.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1

# 6. Build. JAVA_HOME must point at a JDK 17. No staging step is needed; the build
#    refuses to run rather than produce an APK that is not comparable to the baseline.
$env:JAVA_HOME = '<jdk-17-home>'
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\rebuild.ps1

# 7. Compare the result with the reference baseline. This is the acceptance gate;
#    -ReferenceApk defaults to the tracked baseline/archived.apk.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\verify-build.ps1 `
  -CandidateApk tools\build\.cache\out\v19-unsigned.apk
```

Signing is a separate step and needs a keystore that lives outside the repository;
see `docs/development/build-guide.md`. The complete procedure, including every
precondition and what to do when one fails, is in that document.

## Documentation

- `docs/development/README.md` — index of the development documents.
- `docs/development/environment-setup.md` — the exact toolchain, where each piece
  comes from and how to verify it.
- `docs/development/build-guide.md` — provision, rebuild, sign, verify.
- `docs/development/testing-and-verification.md` — every executable check, what it
  proves and what none of them proves.
- `docs/development/known-limitations.md` — the honest open-issues table.
- `docs/architecture/overview.md` — the program, layer by layer, with an index of
  the other five architecture documents.
- `docs/research/evidence-index.md` — where the underlying evidence lives, and
  which of it is deliberately outside Git.
- `reference/README.md` — what the generated Java tree is, how to trace a file back
  to its smali class, and what it cannot do.
- `docs/decisions/0001-record-architecture-decisions.md` — how a decision gets
  recorded here.
- `AGENTS.md` — the entry point for an AI agent working in this repository.
- `CONTRIBUTING.md` — the entry point for a human contributor.

## Scope and legal position

This repository exists to record reverse-engineering research on a discontinued
Android application: what the program does, how it is built, what can be
reconstructed from it, and where the reconstruction stops. It is a **private**,
research-only working copy: one remote, no releases, no mirror and no download
(`git ls-files` holds 26,603 files, 407,867,804 B, of which 225 MB is vendor
payload; the remote is `origin`, a private GitHub repository `[verified]`).

It is **not** a redistribution of the application. The application, its resources,
its Live2D models and textures, its voice recordings and the SDKs embedded in it
belong to their respective owners; `archived/decoded/` is third-party material
kept because it is the only executable artefact of the research and the regression
baseline every future change has to match. Nothing here is offered under an
open-source licence, and the presence of a file in this repository grants no right
to redistribute it. Class-by-class verdicts and the reasoning behind each are in
`docs/development/third-party-material.md`; the notices themselves are in
`THIRD_PARTY_NOTICES.md`.

Deliberately out of scope, permanently: producing further patched APK versions,
making this repository public or mirrored anywhere, and modifying the read-only
historical workspace the material was migrated from. The conditions under which the
vendor payload is tracked are part of the decision record, not a preference: a
public remote would break them. See
`docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md`,
`docs/development/legacy-implementation-policy.md` and
`docs/decisions/0002-archived-is-the-frozen-legacy-baseline.md`.

## Sources

- `archived/README.md` — lineage, measured facts about the frozen tree, build and
  verification results, retired scripts, excluded inputs.
- `archived/decoded/AndroidManifest.xml`, `archived/decoded/apktool.yml` — package,
  SDK levels, version strings, apktool version.
- `docs/architecture/overview.md` §1, §2, §5 — what the application is, its scale,
  its embedded dependencies and native libraries.
- `docs/research/version-lineage.md` §2, §3 — the five lineups and what exists on
  disk.
- `docs/development/external-assets-and-dependencies.md` §2, §3, §5 — toolchain
  versions, archive payload sizes and hashes, local-archive layout.
- `docs/development/third-party-material.md` §5 — tracked file count and size.
- `docs/development/sensitive-data-policy.md` §7 — disposition of hygiene findings.
- `docs/development/known-limitations.md` — the limitations summarised above.
- `tools/build/rebuild.ps1`, `tools/build/provision-toolchain.ps1`,
  `tools/build/sign-apk.ps1`, `tools/build/verify-build.ps1` — the commands and
  their output keys.
- `tools/README.md` — retained entry points and their verification status.
- `tests/build/README.md`, `tests/build/run-all.ps1` — test inventory and counts.
- `reference/README.md`, `baseline/README.md`, `upstream/README.md`,
  `dependencies/README.md` — what each tracked payload directory is for, with the
  hashes that identify the files.
- `docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md` — why the
  payload is tracked and under which conditions.
- `.gitignore` — the tracking policy that produces the numbers in "What is
  tracked".
