# tools

Engineering tooling for this repository. Every tool here is a maintained entry
point with a documented interface. The 228 one-shot scripts that accumulated
during the reverse-engineering phase were triaged: 19 entry points were kept or
rewritten into this set and the rest were relocated to the out-of-Git local
archive under `historical/tools/`. Nothing was deleted.

Inputs that are not tracked in this repository are written as `<local>/...`,
meaning the local archive named by `MIMIKKO_LOCAL_ARCHIVE`; see
`../docs/development/external-assets-and-dependencies.md`.

## Inventory

| Tool | Category | Purpose | Runtime dependencies | Verification |
|---|---|---|---|---|
| `analysis/apk-inspect.py` | APK/DEX analysis | Container census (`entries`), binary `AndroidManifest.xml` decoding (`manifest`, `permissions`), DEX string-pool search (`strings`), combined report (`all`). | Python 3.9+, standard library only | `[verified]` on `<local>/baseline/archived.apk`: 2393 entries, package `com.mimikko.mimikkoui`, versionName 4.0.1 / code 114514, minSdk 19 / targetSdk 28, 36 permissions, launcher `com.mimikko.mimikkoui/com.mimikko.mimikkoui.launcher3.MimikkoStartActivity` |
| `analysis/dex-query.py` | DEX analysis | Structural queries: `classes`, `methods`, `dump` (with `--code`), `strings`, `endpoints`. | Python 3.9+, `androguard` (+`loguru`) | `[verified]` on `archived.apk`: `dump --class Ldef/bma;` lists 7 fields and disassembles methods; `endpoints` returns route literals such as `/servant/choose` |
| `analysis/smali-index.py` | Smali analysis | `census` per dex root/package, `sources` (.source recovery statistics), `refcheck` (dangling method/field references), `grep`. | Python 3.9+, standard library only | `[verified]` on `archived/decoded`: 16160 files across 4 roots (6650/6078/3431/1), 96.9 % of classes carry a `.source`, `refcheck` 0 dangling references in 34 s, `grep` finds the asset key literal |
| `analysis/servant-pack.py` | Asset format analysis | Encrypted servant pack: `list`, `skins` (layout gate check), `verify` (decrypt + payload magic), `extract` (idempotent), `voice-map`. | Python 3.9+, `cryptography` (decryption only) | `[verified]` on `<local>/assets/servants/acfc...zip`: 779 entries, 9 appearances all layout-`ok`, `verify` 413 payloads ok / 0 bad / 320 not checkable, `extract` wrote 731 files then 0 on re-run |
| `device/adb-probe.py` | ADB device debugging | `home-check`, `devices`, `info`, `install`, `launch`, `stop`, `logcat`, `screenshot`, `dump-ui`, `tap`, `text`, `wait`. | Python 3.9+, Android platform-tools (`adb`), a connected device | [verified] `python3 -B -m unittest discover -s tests/ci -p test_home_check.py` passed six [stubbed checkpoint controls](../tests/ci/test_home_check.py); prior subcommands tested against stub `adb`; `[unverified]` against a real device - none attached in this environment |
| `device/device-smoke.ps1` | Build/install verification | Install -> cold launch -> screenshot -> crash-scan logcat -> report, exit non-zero on failure. | PowerShell 5.1+, Android platform-tools, a connected device | `[verified]` against a stub `adb` (passes on a clean log, fails on injected `FATAL EXCEPTION`); `[unverified]` on real hardware |
| `build/ci_compiler.py` | Hosted build dependency | Prefetch the pinned Linux compiler with a Maven Central mirror on transport failure | Python 3.10+, standard library | [Hosted jobs](../.github/workflows/quality.yml) |
| `build/prepare_home.py` | Standalone input preparation | Called by the root wrapper. Verify Launcher3, wrapper JAR and protoc, apply the port and generate nano sources. | Python 3.9+, Git, x86-64 host; see [build instructions](../app/README.md#clean-build) | [Input inventory](../experiments/launcher3/README.md) and [port evidence](../app/README.md#runtime-record) |
| `verification/home.py` | Standalone package audit | Check merged components and permissions, signature, notices, DEX namespaces and inventory methods, setup preference and absence of native payloads. | Python 3.9+, JDK 21, Android build-tools 35.0.0, standalone debug build | [Build evidence and device gaps](../app/README.md#runtime-record) |
| `verification/classic_parity.py` | First-run replay | [Capture and compare](../docs/development/classic-replay.md) exact screen and UI states on isolated snapshots | Python 3.10+, Android platform-tools, Pillow 12.3.0 for PNG decode and pixel operations | [Synthetic controls](../tests/ci/test_classic_parity.py). See the [ledger](../docs/research/classic-reference.md) for device status |
| `verification/ci.py` | CI entry point | Run the [repository, smoke or rebuild gate](../docs/development/build-and-test.md#ci-and-evidence); report aggregate results without forwarding tool output. Use `stage` for local diagnostics. | Python 3.9+, Git; Windows PowerShell 5.1 for smoke and rebuild; JDK 17 and pinned apktool for rebuild | [Run history](https://github.com/Mustayot/Mimikko/actions/workflows/quality.yml); check the current revision |
| `verification/repo-hygiene.py` | Repository hygiene | Scans a tree for drive-letter paths, absolute user paths, Windows reserved names, forbidden binary/asset types, oversized files and plaintext secrets. Findings inside third-party material are reported as `vendored`, and findings inside the tracked build payload as `tracked-by-design`; neither gates. | Python 3.9+, standard library only | `[verified]`: exit 0 on this tree with 906 vendored and 7 tracked-by-design findings, 26,599 files scanned (2026-12-12); 4 errors + exit 1 on a seeded tree; 394 errors on the legacy `tools/` tree |
| `verification/apk-diff.py` | Build verification | Entry-by-entry size/CRC/SHA-256 comparison of two APKs with an ignore list for signature blocks. | Python 3.9+, standard library only | `[verified]`: `archived.apk` vs `archived-rebuilt.apk` -> 2393 = 2393 entries, 0 content differences, 1 ignored difference (`META-INF/ANDROIDD.RSA`), exit 0 |
| `verification/apk-surface.py` | Behaviour surface | Extracts and compares the surfaces Android actually enforces and code actually links against: `manifest` (identity, permissions, components, ABIs), `api` (class descriptors with every public/protected member signature), `resids` (the `0x7f……` literals per class, i.e. silent resource renumbering) and optional `strings`; `compare` exits 1 on a difference. | Python 3.9+, `androguard` (+`loguru`, a transitive dependency of it) | `[verified]` on `<local>/baseline/`: 16,160 classes and a 14.2 MB API surface in 15 s; baseline vs `archived-rebuilt.apk` = 0 differences on manifest+api, exit 0; baseline vs the official Launcher 1.0.1 package = 34,530 differences, exit 1; a non-APK path exits 2 |
| `assets/live2d-serve.py` | Asset/Live2D | Serves the viewer from the repo, mounts a model directory at `/model`, generates `/model-manifest.json`; `--check` validates a model tree. | Python 3.9+, standard library only (+ browser) | `[verified]` (`--check` on the archived tree: 2 models; live HTTP GET on `/`, `/model-manifest.json`, `/voice.js`, `/model/...`; traversal rejected; empty model dir exits 1) |
| `assets/live2d-viewer/index.html` | Asset/Live2D | Viewer shell and UI, manifest-driven. | browser + libraries fetched into `live2d-viewer/lib/` | `[unverified]` rendering - no browser here; inline script passes `node --check`, file served with HTTP 200 |
| `assets/live2d-viewer/voice.js` | Asset/Live2D | Voice/motion/lip-sync playback from the manifest. | browser + libraries | `[unverified]` rendering - passes `node --check`, served with HTTP 200 |

| `analysis/code-index.py` | Code index | Builds and queries the machine-readable index of a smali tree as one SQLite database: `build`, then `class`, `method`, `callers`, `callees`, `refs`, `strings`, `resources`, `search`, `context` (the eight-part symbol report), `stats` and a read-only `sql`. | Python 3.9+, standard library only | `[verified]` on `archived/decoded`: 16,160 classes, 103,875 methods, 188,667 fields, 348,871 call edges and 60,589 string literals in a 12.5 s build; `context Ldef/ath;` fills all eight sections; `sql` rejects a non-`SELECT` statement with exit 2 |
| `analysis/symbol-map.py` | Symbol map | `validate` (schema and the confirmed-needs-evidence rule), `seed` (all-classes inventory, optionally joined to the dependency verdicts), `derive` (the statuses the index alone can prove: overrides, synthetic/bridge, `<init>`), `merge` (conflict-detecting union, optional generated seed layers), `coverage` (join against the index, first-party scope, member accounting), `stats`. | Python 3.9+, standard library only | `[verified]`: `merge` of the three module files yields 290 symbols with 0 conflicts; `coverage` over the merged map plus both seed layers reports 100 % class status coverage and exits 0 with `unknown_ids: 0`; three identifiers that the index could not resolve were rejected and corrected by their owning modules |
| `analysis/reference-src.py` | Semantic reference tree | Joins the recovered Java tree with `class-name-map.json` and `symbol-map.json` and writes one annotated directory outside Git: `join` (English provenance header per class listing its mapped members, `INDEX.json`), `index` (plan only), `verify` (re-render and compare, so a hand-edited or stale tree is caught). Member names in the body are deliberately not rewritten. | Python 3.9+, standard library only; needs the out-of-Git recovered Java tree | `[verified]`: 143 classes carry symbols, 141 resolved and written in 1.3 s, 2 anonymous inner classes have no standalone file, 0 render failures; `verify` reports `entries=141 missing=0 stale=0` (exit 0), so the tree is reproducible; a scan for drive-letter paths in the output returns 0 |
| `analysis/upstream-match.py` | Upstream comparison | Matches a checked-out upstream Java tree against the code index in the reverse direction (`descriptor` match, `.source`-attribute match, unmatched upstream files, and the classes in the package with no upstream file). Needs the upstream checkout, which is not distributed. | Python 3.9+, standard library only; needs an upstream checkout and the index database | `[verified]` on Launcher3 `android-8.1.0_r1`: 310 upstream `.java` files, 104 matched by descriptor, 206 by `.source`, **0 unmatched**, and 52 classes in the package with no upstream file (10 lambdas, 21 `R` inner classes, 8 from 7.1.2, 1 from 9.0, 7 from neither) |
| `analysis/deobfuscation-map.py` | Deobfuscation | Regenerates the obfuscated-to-original class-name map from the archived build (`map`), checks a stored map against a fresh scan (`verify`), and rebuilds the deobfuscated Java shadow tree from a jadx tree (`shadow`). | Python 3.9+, standard library only; `shadow` needs a jadx output tree, which is not distributed | `[verified]`: `map` reproduces `data/mappings/class-name-map.json` exactly (4,219 classes, 3,645 recovered, 86.39 %) and `verify` reports `PASS (0 problems)`; `shadow` rebuilt 7,639 of 7,639 files in 17 s |
| `analysis/java-recovery.py` | Source-recovery analysis | [`guide-probe`](../docs/research/source-recovery-pipeline.md#executable-guide-recovery) (compile three pinned methods against host doubles; `--classes` verifies full presenter/master bodies, descriptors and profile behavior), [`profile-probe`](../docs/research/source-recovery-pipeline.md#m188-profile-replay) (four full L3 classes, nine methods and the local M188 editor state), `census` (javac parse/analyse census of a Java tree, classified by javac code), `compile` (same for named files, with `--sourcepath`/`--classpath` and an own-file count), `resources` (hard-coded resource-id literals and their `sget`/`sput` sites from the smali index), `stub` (compile-only Java stubs for archived classes, access flags preserved), `smali-method` (method body via the index), `repair` (only provably behaviour-preserving rewrites). | Python 3.9+, standard library only, plus a JDK 17+ for `census`/`compile`; `resources`/`stub`/`smali-method` need the smali index database | `[verified]`: `census --phase parse` on `<local>/decompiled`: 7,639 files, 265 diagnostics in 52 files, 1 reserved-name file sanitised; `compile --phase analyze` on 355 stratified first-party classes with `-classpath android.jar -sourcepath <tree>`: 21,435 diagnostics in the closure but **252 of 355 classes with none of their own (70.99 %)**, and 80 of 355 (22.54 %) with `android.jar` alone; the four fixtures go 66→57→1 (Activity, with `android.jar` and `-sourcepath`), 435→0 (Retrofit interface), 13→0 (bean), 16→1 (utility, one real type defect); `resources`: 101,767 literal resource-id fields in 898 classes, 5,396 `sget`/`sput` sites in 831 smali files; `stub` emitted stubs that compile, preserve package-private access (the cross-package probe is rejected) and let AGP assemble an 844,857-byte APK against them; `smali-method` printed `def/ath`; `repair` reported `rule[goto-fallthrough]=0`, `rule[banner-comment]=19641` over 7,638 files with the re-census unchanged at 265, which is the evidence that no provable rewrite exists for the dominant defect |
| `analysis/dependency-id.py` | Dependency attribution | Attributes every class in the tree to its owner (first-party, open-source library, vendor SDK, Launcher3 fork, compiler output, undetermined) from the code index instead of the package name, including the reverse direction (a library file copied into `com.mimikko.*`): `report`, `library`, `classes`, `sample`, `export`, `verify`. Also discovers library versions from `BuildConfig`-shaped classes and surviving literals, and writes `data/contracts/dependencies.json`. | Python 3.9+, standard library only; reads the index built by `analysis/code-index.py build` (`$MIMIKKO_CODE_INDEX`) | `[verified]` on the 2026-12-12 index, 16,160 classes: 2,122 `first-party`, 7,668 `opensource-dependency`, 1,459 `proprietary-dependency`, 882 `patched-legacy`, 1,840 `compiler-generated`, 2,189 `undetermined`, totals equal to the index counts; 53 library identifiers, 26 with a version, 43 classes moved out of the app namespace by the reverse check (`reverse_check`); `export` then `verify` -> `PASS: 53 libraries and 16160 class verdicts reproduce exactly`; `sample`/`library`/`classes --evidence` exercised; failure path: a missing database exits 2 with the `code-index.py build` hint |

The build pipeline lives in `build/` and is documented in
`../docs/development/build-guide.md`. The legacy deobfuscation scripts, which
hardcoded the old workspace path, were superseded by
`analysis/deobfuscation-map.py` and relocated to the local archive.

## Conventions

Every tool in this directory follows the same contract.

1. **Name.** Lowercase kebab-case, `.py` or `.ps1`, verb-first where it reads
   better (`apk-inspect.py`, `repo-hygiene.py`).
2. **CLI.** Python: `argparse` with subcommands for multi-purpose tools, a
   module docstring that states purpose, usage and a `Requires:` line.
   PowerShell: a `param()` block with comment-based help and a `-Help` switch.
3. **Help.** `--help` (or `-Help`) must work and show usage, the dependency line
   and example invocations.
4. **No baked-in paths.** No drive letters, no absolute user-profile
   paths, no absolute paths in code.
   or the repository root. Defaults are derived, never hardcoded.
5. **Dependencies.** Declared in the docstring `Requires:` line and in the table
   above. Nothing else may be assumed installed. Missing optional dependencies
   produce a one-line install hint, not a traceback.
6. **Errors.** Failures are reported on stderr with a `error: ` prefix and a
   non-zero exit code (`1` runtime/findings, `2` bad input, `0` success).
   No unhandled traceback reaches the user.
7. **Read-only by default.** A tool that inspects never modifies its input. A
   tool that writes (`servant-pack.py extract`, `apk-probe` captures,
   `live2d-serve.py --check`) is idempotent: re-running produces no new writes
   or byte-identical output.
8. **Secrets.** No credentials, tokens, keystores or full encryption keys in any
   file. Keys are supplied at runtime (`--key` / `--key-env`). Do not paste a key
   into a shell you share; set an environment variable for the session instead.
9. **Language.** English only - code, comments, docstrings, messages, help text.
   Chinese appears only when quoting an in-app string or a file name, in
   backticks, with a gloss.
10. **Repo-relative behaviour.** Default roots are computed from `__file__`
    (for example `repo-hygiene.py` defaults to the repository root), so tools
    work from any working directory.

## Verification record

The table above records what was actually executed. To re-run everything:

```bash
python tools/analysis/apk-inspect.py all      <local>/baseline/archived.apk
python tools/analysis/dex-query.py endpoints  <local>/baseline/archived.apk --limit 20
python tools/analysis/smali-index.py census   archived/decoded
python tools/analysis/smali-index.py refcheck archived/decoded
python tools/analysis/code-index.py build archived/decoded -o <local>/index/mimikko-index.sqlite --force
python tools/analysis/code-index.py stats <local>/index/mimikko-index.sqlite --json
python tools/analysis/symbol-map.py merge -i data/mappings/symbols -o <local>/index/symbol-map-full.json \
    --seed <local>/index/symbol-inventory.json --seed <local>/index/symbol-derived.json
python tools/analysis/symbol-map.py coverage <local>/index/symbol-map-full.json \
    <local>/index/mimikko-index.sqlite --class-map data/mappings/class-name-map.json
MIMIKKO_MODEL_KEY=<key> python tools/analysis/servant-pack.py verify \
    <local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip
python tools/device/adb-probe.py devices
pwsh -File tools/device/device-smoke.ps1 -Package <application-id> -OutDir ./smoke
python tools/verification/repo-hygiene.py
python tools/verification/apk-diff.py <local>/baseline/archived.apk \
    <local>/baseline/archived-rebuilt.apk
python tools/verification/apk-surface.py compare <local>/baseline/archived.apk \
    <local>/baseline/archived-rebuilt.apk --surfaces manifest,api
python tools/assets/live2d-serve.py --check --model-dir <local-archive>/live2d-model
```

Anything that needs a browser or a physical device is marked `[unverified]`
above, with the reason. Do not promote such a row to `[verified]` without doing
the work on a machine that has the missing piece.

## Adding a tool

1. Decide whether an existing tool can grow a subcommand instead. Duplicates are
   how this directory got to 225 files.
2. Create the file in the right category: `analysis/` (read APK/DEX/smali
   offline), `device/` (needs adb), `verification/` (checks and comparisons that
   can gate acceptance), `assets/` (asset formats, the Live2D viewer).
3. Write the module docstring first: purpose, `Requires:`, usage examples, exit
   codes. Then the `argparse`/`param()` surface, then the logic.
4. Keep it dependency-light. Standard library first; a third-party package only
   when it genuinely replaces hundreds of lines (`androguard`, `cryptography`).
5. Smoke-test it: `--help`, one real input that exists in the workspace, and one
   failure path. Record the observed result here in the inventory table.
6. Add the row to the inventory table, including the verification status and the
   dependencies. A tool that is not in the table does not exist.

## Removed legacy scripts

All 228 superseded scripts were moved to `<local>/historical/tools/`, keeping
their original relative paths. They are retained because they document how the
research was actually performed; they are not maintained and several still
contain absolute paths. Do not restore one without a reason and a port.
The per-file triage decision (`KEEP-AS-TOOL` / `MERGE-INTO` /
`HISTORICAL-ONLY` / `OBSOLETE` / `GENERATED`) is recorded in
`<local>/_scratch/D/triage-map.md`.

## Sources

* `tools/*/*.py`, `tools/*/*.ps1` (this directory)
* `<local>/baseline/archived.apk`, `<local>/baseline/archived-rebuilt.apk`
* `<local>/assets/servants/` (encrypted servant pack, excluded from Git)
* `archived/decoded/**` (smali tree)
* `data/mappings/class-name-map.json`
