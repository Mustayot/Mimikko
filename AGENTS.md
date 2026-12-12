# AGENTS.md — working in this repository

Instructions for an AI agent. Read this file completely before your first edit.
Everything here describes the repository as it is, not as it is planned to be.

## 1. What this project is

Three sentences. This repository is a reverse-engineering research record of a 2020
Android home-screen replacement with an embedded Live2D character companion,
`com.mimikko.mimikkoui`, whose `archived/decoded/` tree is the frozen apktool
project of the last patched build of the official 2.7.6 desktop release. There is
no original source code anywhere in scope: the program exists only as
16,160 obfuscated smali files, extracted resources and ten third-party native
libraries, plus documentation that reconstructs what the code does. The deliverable
of the project is understanding plus a reproducible rebuild — not a new app, not a
patched release, not a fork.

## 2. Hard constraints — do not negotiate with these

| Constraint | What it means for you |
|---|---|
| **No original source exists.** | Do not look for `.java`/`.kt` sources, a Gradle project, a `build.gradle`, an NDK tree or a `R.java`. One *generated* Java tree is tracked, at `reference/source/`: 7,639 files of jadx output with recovered class names, not source and not compilable — resource ids are hard-coded integers, control flow is unstructured, bodies are placeholders (`reference/README.md`, `docs/research/modernization-feasibility.md` §3). The jadx tree without recovered names stays outside Git (`docs/research/deobfuscation.md`). |
| **Identifiers are obfuscated and are program semantics.** | `def/` holds the first-party code after ProGuard. `def/aux` is really `FileUtils`, `def/ath` is `Keys`. Use `data/mappings/class-name-map.json` to translate. Never rename a smali class, package, field, method, resource id or in-app string, and never "fix" the shipped typos: `launcher_info_assistent`, `fetaure_note`, `NicekNames`, `nicekName` are all load-bearing (`docs/architecture/network-and-protocols.md` §5, `data/contracts/servant-beans.md`). |
| **The signing key is lost.** | The baseline was signed with a locally generated debug key whose private key is not in any workspace. A rebuild is always a *different application identity*: it cannot update an installed copy in place. Do not promise in-place upgrades, and do not hunt for the key. |
| **The backend is dead.** | Every remote call went to `mimikko.cn` services that no longer exist. Login, VIP, store, check-in, voice packages and the assistant pages fail by design, not by regression. Offline substitution is an unproven design argument, not a capability (`docs/research/offline-feasibility.md` §9). |
| **Native code is 32-bit only.** | Five libraries in two ABIs, `armeabi-v7a` and `x86`, all ELF32. No `arm64-v8a` exists anywhere. A 64-bit-only device cannot install the package and nothing in this project can change that. The Live2D engine is pure Java and is *not* one of these libraries (`docs/architecture/rendering-live2d.md` §7). |
| **Nothing has been tested on a device.** | No build from the current pass ran on hardware. Any claim about runtime behaviour is `[inferred]`. Do not describe anything as working on a device. |

## 3. Which directory is authoritative for what

| Question | Authoritative source |
|---|---|
| What does the program actually do? | `archived/decoded/**` — the smali. Everything else is derived. |
| What is this obfuscated class? | `data/mappings/class-name-map.json` (machine) and `class-name-index.md` (human). If a class is not in the map, read its `.source` line directly. |
| How does the launcher / lifecycle / rendering / network / asset model work? | `docs/architecture/*.md`. Do not re-derive it from smali unless you are correcting a documented error. |
| What has been proven, and how? | `docs/research/*.md` plus `docs/research/evidence-index.md` for where the raw evidence sits. |
| What are the exact wire fields? | `data/contracts/retrofit-endpoints.json`, `servant-beans.md`, `status-constants.md`, `asset-formats.md`. |
| How do I build, sign and compare? | `docs/development/build-guide.md`; the scripts in `tools/build/` are the executable truth. |
| Why is the repository shaped this way? | `docs/decisions/0001`–`0009`. `0007` defines where reconstruction work lives; `0008` records the chosen rebuild route; `0009` tracks the build inputs and one Java tree in the private remote, and supersedes `0003`, `0004` and `0006` in part. |
| What is still broken or unproven? | `docs/development/known-limitations.md`. Read it before you claim anything works. |
| Which facts about the frozen tree are pinned? | `archived/README.md` and `tests/build/Test-ArchivedDecoded.ps1`. If the two disagree, the test is right and the document is stale. |
| What is this Java file, and which smali class is it? | `reference/README.md` for the reading rules, `reference/source-index.tsv` for the per-file mapping, `reference/annotated/` for the 141 classes that carry a semantic banner. Below all of them sits `archived/decoded/**`. |
| What is the reference build, and what are the official samples? | `baseline/README.md` (the acceptance-gate reference), `upstream/README.md` (2.7.6 and the 1.0.1 launcher), `dependencies/README.md` (the apktool framework cache). Every file is identified by the SHA-256 in its README. |
| Why is vendor payload in the repository at all? | `docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md`. It reverses `0003`, `0004` and `0006` for a private remote and states the conditions that keep it legitimate. |
| What is the machine-readable structure of the whole tree? | The code index at `<local>/index/mimikko-index.sqlite`, built by `tools/analysis/code-index.py build`; its contents and measured numbers are in `docs/research/code-index.md`. Regenerate it, never commit it. |
| What does an obfuscated symbol mean, and how sure is that? | `data/mappings/symbols/<module>.json` for the authored claims, merged into `data/mappings/symbol-map.json`; schema and status vocabulary in `data/mappings/symbols/README.md`. |
| Which classes are third-party and which are business code? | `data/contracts/dependencies.json` (per-class verdicts, tool-generated) with `docs/research/business-code-scope.md` for the reasoning and the scope numbers. |
| What does the rebuild look like so far, and what failed? | `experiments/<name>/README.md` for each experiment, and `docs/research/source-recovery-pipeline.md` for the compile results and blockers. `app/` holds the formal source once a route is chosen, and does not exist before that. |

`archived/decoded/` is the only tree that builds into the shipped application.
`docs/`, `data/`, `tools/` and `tests/` are authored material; `experiments/` holds
builds that answer a question rather than produce a release, and `app/` holds the
formal source once a route is chosen.

## 4. `archived/decoded` is frozen

Treat `archived/decoded/` as a read-only artefact. It is the regression baseline:
every claim about the rebuild is measured against it, and `tests/build/` pins its
counts, its manifest values, its ABI set and its cleanliness.

The character bundle and the ten native libraries under `archived/decoded/` are
tracked (`docs/decisions/0009`). They are still frozen artefact, not editable
content: the bundle is identified by size and hash, the libraries by per-file
SHA-256, and `tests/build/Test-ArchivedDecoded.ps1` asserts both.

A change inside `archived/decoded/` is allowed only when all four conditions hold:

1. There is a stated reason in the commit message, referring to the defect or the
   research question it serves.
2. The reason cannot be satisfied outside the tree. Documentation, tooling and
   analysis all live elsewhere; a change here has to be a change to the program.
3. You run the full loop: rebuild, compare against the baseline, and report the
   difference in entries. A payload difference that you did not intend is a
   failure, not a detail.
4. If the change alters any pinned number, `tests/build/Test-ArchivedDecoded.ps1`
   and `archived/README.md` are updated in the same change, and the new number is
   justified.

Do not reformat smali, do not re-sort resources, do not upgrade `apktool.yml`, do
not delete a file because it looks unused, and never regenerate the tree with a
different apktool version.

## 5. The build / verify / sign loop

Run this from the repository root in Windows PowerShell. `JAVA_HOME` must point at
a JDK 17; nothing else is read from the environment except
`MIMIKKO_LOCAL_ARCHIVE` and the signing variables.

```powershell
# 0. Preconditions: JDK 17, the local archive, the pinned toolchain.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\provision-toolchain.ps1 -Check

# 1. Build. The character bundle, the native libraries and the framework cache are
#    tracked, so no staging step is needed; -StageAssets still exists for an older
#    checkout that lacks them.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\rebuild.ps1

# 2. Compare with the reference baseline. -ReferenceApk defaults to the tracked
#    baseline/archived.apk. This is the acceptance gate: 2,393 = 2,393 entries,
#    0 unique either side, 0 payload mismatches, only META-INF/ signature entries
#    differing. Add -SignaturePolicy Strict to make a signature difference fatal.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\verify-build.ps1 `
  -CandidateApk tools\build\.cache\out\v19-unsigned.apk

# 3. Sign, only if you actually need an installable package. The keystore must live
#    outside the repository, and the script refuses one that resolves inside it.
$env:MIMIKKO_KEYSTORE            = '<keystore-path-outside-repo>'
$env:MIMIKKO_KEYSTORE_ALIAS      = '<alias>'
$env:MIMIKKO_KEYSTORE_PASS       = '<secret>'
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\sign-apk.ps1 `
  -Apk tools\build\.cache\out\v19-unsigned.apk

# 4. Structural tests. Offline, no JDK, no device.
powershell -NoProfile -ExecutionPolicy Bypass -File tests\build\run-all.ps1

# 5. Policy scan before you stage anything.
python tools\verification\repo-hygiene.py
```

Order matters: signing is deliberately separate from building so that the payload
can be compared with the baseline before any signature is applied, and so that the
build never needs a credential. Expected outputs, sizes and the recovery action for
each failing precondition are in `docs/development/build-guide.md`.

A correct rebuild is **entry-equivalent, never file-identical**. Zip timestamps and
the signature block are not deterministic, so the whole-file SHA-256 changes on
every run. Compare entry by entry, with `verify-build.ps1` or
`tools/verification/apk-diff.py`.

## 6. Evidence grading is obligatory

Every non-trivial factual claim in a document, a comment or a report carries one of
four tags inline:

| Tag | Means |
|---|---|
| `[verified]` | You, or a recorded run you can point at, observed it with a reproducible command or a cited `file:line` that you re-checked this pass. |
| `[reported]` | Recorded in existing project material and not re-verified by you. |
| `[inferred]` | Reasoned from code structure. No direct observation. |
| `[unverified]` | Asserted somewhere, but contradicted, untested, or impossible to check here. |

Rules: never promote `[reported]` to `[verified]` without doing the work. Never call
an untested build, patch or behaviour working. When two sources disagree, resolve
it if you can prove which is right; otherwise present both and mark the conflict
`[unverified]`. Every document ends with a `## Sources` section listing the
repository-relative or workspace-relative paths, with line ranges, that the content
came from. The full standard is `docs/development/documentation-style.md`.

## 7. Secrets

Never write into the repository: private keys, keystores, keystore passwords,
tokens, API credentials, device serial numbers, real device model strings, personal
Windows account names, or absolute personal paths used as instructions.

The application's embedded AES key literals exist inside the frozen smali because
they are the vendor's own compiled constants; that is a documented, single
circumstance, not a licence. In any file this project authors, redact to the first
six characters plus `…` and add `(full key withheld)`, keeping the algorithm, mode,
IV, padding and derivation path — those are the research result. Pass a key at
runtime through an environment variable; never bake a default into a script. Full
policy: `docs/development/sensitive-data-policy.md`.

## 8. What must never be committed

Payload that **is** tracked, and only through the negations at the end of
`.gitignore` (`docs/decisions/0009`): the character bundle at
`archived/decoded/assets/servants/*.zip`, the ten libraries under
`archived/decoded/lib/`, `baseline/archived.apk`, the two `upstream/*.apk`
samples, `dependencies/framework/1.apk`, and the generated tree at
`reference/source/` with `reference/annotated/`. Anything outside those paths in
the same classes is still a violation.

Never:

- Any other APK, AAB, jar, `.dex`, `.so`, keystore, `.p12`, `.pfx` or private key.
- The v01–v18 patched APKs, `archived-rebuilt.apk`, or the intermediate mother build.
- Live2D models and textures (`.moc`, `.moc3`, `.model3.json`, `.motion3.json`,
  `.physics3.json`) and voice audio (`.ogg`, `.mkai`, `.mko`) outside the frozen
  character bundle — for example the extracted model and voice directories in the
  local archive.
- The jadx tree without recovered names, or a second copy of the tracked one.
- Screenshots, logcat dumps, UI hierarchy dumps, `adb devices` output.
- Any file containing a device identifier, a real person's name, or an absolute
  personal path. The one generated tree that is tracked had the absolute dex path
  removed from every `/* loaded from: */` comment for this reason.
- Build outputs and caches: `archived/decoded/build/`, `tools/build/.cache/`,
  `dist/`, `out/`, `__pycache__/`, `.venv/`, `node_modules/`, and the SQLite code
  index under `<local>/index/`.

`.gitignore` blocks most of this by path, which is a safety net and not a guarantee.
A secret with an unexpected extension still gets through; run
`tools/verification/repo-hygiene.py` and read the diff before staging.

## 9. Do not

- Do not create a v20, a v21, or any further patched APK version. The patch lineage
  ends at the frozen build (`docs/decisions/0002`).
- Do not make the remote public, mirror it, fork it publicly, or add a second
  remote. `origin` is a private repository and the tracked vendor payload is only
  defensible while that stays true
  (`docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md`). Creating
  a release, package, archive download or CI artefact from this tree is the same
  violation by another route.
- Do not read or write the original historical workspace at its absolute path. It is
  read-only, one byte must not change, and it is not needed: everything required was
  migrated. Nothing in a document may instruct a reader to work inside it.
- Do not rewrite obfuscated identifiers, rename packages, or normalise the shipped
  typos and misspellings.
- Do not delete a file that is the only copy of a fact. If a conclusion is
  superseded, record it as superseded with its reason.
- Do not write a placeholder document. No `TBD`, no "coming soon", no empty section,
  no aspirational feature described as existing. If a section cannot be filled with
  real content, remove it.
- Do not state a number you did not read from a file or measure. Invented counts and
  invented version numbers are the most common defect in this repository's history.
- Do not promote a signature difference into a payload difference, or the reverse.
  Signing identity and payload equivalence are separate questions.

## 10. Adding things

**A document.** Pick the directory by audience, not by topic: `docs/architecture/`
for how the program works, `docs/research/` for what was investigated and proven,
`docs/development/` for how to do engineering work here, `docs/decisions/` for a
decision with consequences. Lowercase kebab-case file name, English, one `#` H1,
`##` sections without skipped levels, evidence tags, and a final `## Sources`.
Link with relative paths (`../research/version-lineage.md`), never restate a
document that already exists. If your topic has a decision behind it, write the ADR
too and link both ways.

**A tool.** First check `tools/README.md`: if an existing tool can grow a
subcommand, do that instead — the directory already absorbed 228 one-shot scripts
and duplicates are how that happened. Otherwise put it in the right category
(`analysis/` reads APK/DEX/smali offline, `device/` needs adb, `verification/`
gates acceptance, `assets/` handles asset formats and the viewer, `build/` is the
build chain), follow the contract in `docs/development/tool-conventions.md`, and add
its row to the `tools/README.md` inventory with its dependencies and its
verification status. A tool that is not in the table does not exist.

**A data file.** `data/mappings/` holds de-obfuscation knowledge, `data/contracts/`
holds interface and data contracts. JSON plus a Markdown companion that explains
provenance and schema, both regenerable by a retained tool where possible, both
documented in the directory README. Never hand-edit a file that a tool generates —
change the tool and regenerate (`tools/analysis/deobfuscation-map.py`).

## 11. Traps this project has actually hit

| Symptom | Cause | What to do |
|---|---|---|
| A path that exists reports "does not exist" | `aux` is a reserved DOS device name. Win32 path APIs (`Test-Path`, `Get-Item`, `Get-FileHash`) are inconsistent on it, and a recursive walk can die silently on such a file. | Use .NET IO (`[System.IO.File]`) or Python `open()`. Two tracked spellings exist: `archived/decoded/smali_classes3/def/aux#.smali` (apktool appended `#`) and `reference/source/def/aux_.java` (an underscore was appended because the file has to be written to disk). Both are the class `def/aux`, descriptor `Ldef/aux;`. Always join inner classes on the `.class` descriptor, never on the file stem (rules G3/F7 in `data/mappings/deobfuscation-rules.md`). |
| 2,340 unexpected files appear inside the frozen tree, including a 21.8 MB `resources.zip` | `apktool b` 2.9.x writes its intermediates into `<project>/build/`. | Do not delete them by hand in a way that hides the cause: `rebuild.ps1` records whether `build/` pre-existed and removes it when the run created it (`intermediate_dir=REMOVED-AFTER-BUILD`). A pre-existing `build/` is never touched, so remove your own debris and re-run. Never commit anything under `archived/decoded/build/`. |
| The wire JSON has fields that look misspelled and the app fails silently | They are misspelled in the shipped code and the server matched: `nickNames` is `NicekNames`, `nickName` is `nicekName`. The response envelope also swallows failures, so a name mismatch produces a silent no-op instead of an error. | Keep the shipped spelling byte-for-byte. See `docs/architecture/network-and-protocols.md` §5 and `data/contracts/servant-beans.md`. Any substitution you write must emit `NicekNames`/`nicekName`. |
| You edit a `.java` file under `reference/source/` and the next regeneration wipes it | `reference/source/` is generated output, not source. Which tree is tracked, and why only one, is `reference/README.md`; the regeneration commands are in `docs/research/deobfuscation.md` §5 and `docs/development/external-assets-and-dependencies.md` §3. | Edit `archived/decoded/` or the retained tooling, never the generated tree. A `.java` change that must survive belongs in `archived/decoded/` (smali) or in a document. |
| `pwsh : The term 'pwsh' is not recognized` | PowerShell 7 is not installed. Every script here was verified on Windows PowerShell 5.1 only. | Use `powershell -NoProfile -ExecutionPolicy Bypass -File <script>`; that is the proven edition. If you do have 7, `pwsh -File` is supported but untested in this project. Never conclude a script is broken because `pwsh` is missing. |
| The build refuses to start with a long error about a missing bundle or library | The bundle or `lib/` is gone from the tree — both are tracked, so this means a deletion, a partial clone or a checkout that predates `docs/decisions/0009`. | Re-extract the libraries from `baseline/archived.apk` (`docs/development/external-assets-and-dependencies.md` §6.3), restore the bundle from a copy whose SHA-256 is `38c4f3a3…f60a80`, or re-run with `-StageAssets` against a local archive and read the `local_archive=` line the script prints first. |
| A rebuild "passes" but the installed app differs | A different keystore means a different application identity. | Expected. Report the signer certificate fingerprints separately from the payload comparison; never present a re-signed build as an update. |

## 12. Reporting a result

State the command, the exit code and the numbers. "Verified" without a command is
not verification. When something is partially done, say which part and which
evidence is missing. When you could not run something — no device, no network, no
`pwsh`, no keystore — say so in the same sentence as the claim it affects, and add
the item to `docs/development/known-limitations.md` if it is not already there.

## Sources

- `<local-archive>/_coord/SPEC.md` §5 (evidence grading), §6 (truth discipline), §8
  (secrets), §10 (prohibitions) — the governance rules this file operationalises.
- `archived/README.md` — frozen-tree facts, build and verification results, what
  cannot be reproduced, retired scripts.
- `docs/architecture/overview.md` §1–§5 — identity, scale, layers, embedded
  dependencies, native libraries.
- `docs/architecture/network-and-protocols.md` §5 — the misspelled wire names;
  §4.1 — the silent-failure envelope.
- `docs/architecture/rendering-live2d.md` §7 — the 32-bit constraint and the
  absence of a Live2D native library.
- `docs/research/version-lineage.md` §2 — the five lineups.
- `docs/research/deobfuscation.md` §1, §5, §8 — generated trees, regeneration, the
  `aux` reserved-name constraint.
- `docs/research/modernization-feasibility.md` §3 — why the decompiled tree cannot
  compile.
- `docs/research/offline-feasibility.md` §9 — what was never proven offline.
- `docs/development/build-guide.md`, `testing-and-verification.md`,
  `documentation-style.md`, `tool-conventions.md`, `known-limitations.md`,
  `sensitive-data-policy.md`, `third-party-material.md` — the standards this file
  points at.
- `tools/build/rebuild.ps1` lines 1–79, `tools/build/provision-toolchain.ps1`
  lines 1–74, `tools/build/sign-apk.ps1` lines 1–76, `tools/build/verify-build.ps1`
  lines 1–66 — CLI surface, preconditions, exit codes, refusal conditions.
- `tools/README.md` — tool inventory, contract summary, verification record.
- `tests/build/README.md`, `tests/build/Test-ArchivedDecoded.ps1` — the pinned
  invariants of the frozen tree.
- `data/mappings/deobfuscation-rules.md` — rules G1/G2/G3 and the file-stem trap.
- `data/contracts/servant-beans.md` — the `NicekNames` / `nicekName` misspellings.
- `.gitignore` — the commit-exclusion classes named in section 8, and section 8
  there for the negations that track the build inputs.
- `reference/README.md`, `baseline/README.md`, `upstream/README.md`,
  `dependencies/README.md` — the tracked payload directories.
- `docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md` — the
  decision, its conditions and its verification.
