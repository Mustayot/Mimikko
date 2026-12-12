# Legacy implementation policy

`archived/` is the project's frozen legacy implementation. This document says what it
is, why it does not move, exactly what may change inside it, and what you owe the
project after you change it.

## 1. What `archived/` is

`archived/decoded/` is an apktool project: 16,160 smali files across four dex roots,
2,353 resource files, `AndroidManifest.xml`, `apktool.yml`, `META-INF/`, `original/`,
`unknown/`, `kotlin/`, and — restored from the local archive rather than tracked — the
character bundle and ten native libraries. It is 18,663 files / 187.12 MB on a full
local tree, of which 18,652 files / 137.23 MB is what version control actually holds
`[verified]`.

It contains no Java or Kotlin sources, no Gradle project and no native source. It is
the decode of a real APK: the last patched build of the official 2.7.6 desktop release,
carrying local version strings `versionName 4.0.1` / `versionCode 114514` and
`minSdk 19` / `targetSdk 28`, decoded with apktool 2.9.3 `[verified]`.

`archived/` is the formal identifier for that artefact. The older name "v19" survives
only as a provenance marker — the patch generation number in the build's history — and
must not be used to name directories, files, tools or documents
(`../decisions/0002-archived-is-the-frozen-legacy-baseline.md`).

## 2. Why it is frozen

Four reasons, each sufficient on its own.

1. **It is the only executable artefact of the research.** Every architectural claim
   in `../architecture/` and every contract in `../../data/` was derived from this
   tree. If it drifts, the documentation stops being a description of anything.
2. **It is the regression baseline.** The rebuild claim — "apktool reproduces the
   archived payload entry for entry" — is measured against it. A tree that changes
   without a recorded comparison makes the claim unverifiable.
3. **Its invariants are pinned by tests.** `../../tests/build/Test-ArchivedDecoded.ps1`
   asserts the file counts, the manifest values, the ABI set, the ELF32-ness of every
   `.so` and the absence of build residue. A silent edit shows up as a red suite, not
   as a review comment.
4. **It is third-party material.** Nothing in it was written by this project, and the
   licence position is recorded in `third-party-material.md`. Editing it for tidiness
   adds distribution surface for no research benefit.

## 3. What may change inside it

A change to `archived/decoded/` is allowed only when **all four** conditions hold:

1. **A stated reason.** The commit message names the defect or research question the
   change serves. "Cleanup", "formatting" and "consistency" are not reasons.
2. **No alternative outside the tree.** Documentation, tooling, analysis and contracts
   all live elsewhere. A change here has to be a change to the program's behaviour or
   its packaged content, because that is the only thing this tree can express.
3. **A rebuild and a comparison.** `rebuild.ps1 -StageAssets` then `verify-build.ps1`
   against the reference baseline, with the result in the commit message. A payload
   difference you did not intend is a failure, not a detail; an intended one is
   described entry by entry.
4. **Pinned numbers updated in the same change.** If a count, a version string, an SDK
   level or the ABI set moves, `Test-ArchivedDecoded.ps1` and `../../archived/README.md`
   are corrected together, and the new value is justified.

A change is *prohibited* regardless of reason when it:

- reformats or re-sorts smali, resources or `apktool.yml`;
- renames an obfuscated class, package, field, method, resource id or in-app string;
- corrects a shipped typo (`launcher_info_assistent`, `fetaure_note`, `NicekNames`,
  `nicekName`) — these are load-bearing;
- deletes a file because it looks unused (the two RenderScript `.so` files have no
  reachable Java caller and must stay: dropping them changes the entry set);
- re-decodes the tree with a different apktool version;
- adds a build output, cache directory or editor leftover.

## 4. The rebuild-and-compare obligation

Never report a change to the frozen tree without these three numbers:

| Number | Where it comes from | What it must be |
|---|---|---|
| Entry count, both sides | `verify-build.ps1` | 2,393 on the reference; the candidate's count, and any difference explained |
| Entries unique to either side | `verify-build.ps1` | 0 for an intended no-op change; enumerated for an intended content change |
| Payload entries with different content | `verify-build.ps1` | Only the entries you meant to change |

Signature entries are excluded from that judgement by design: an unsigned apktool
build has none, and a re-signed build always differs. Report signer certificate
fingerprints separately, never as payload differences.

A whole-file SHA-256 is not a valid acceptance criterion here — zip timestamps and the
signature block are not deterministic, and two rebuilds of identical input produced
different file hashes while their payloads were identical `[verified]`.

The procedure and the failure-recovery table are in `build-guide.md`; the acceptance
sequence is in `testing-and-verification.md` §5.

## 5. Recording a deviation

When the frozen tree must differ from the baseline — a genuine repair, or a research
change — record it as a deviation, in three places:

1. **The commit message.** What changed, why, and the comparison result.
2. **`../../archived/README.md`.** A row in the measured-facts tables if a pinned number
   moved, and a sentence naming the deviation and its reason. That file is where the
   tree's facts are documented; a deviation recorded only in a commit message is lost
   as soon as the commit is buried.
3. **A decision record**, if the deviation sets a precedent that future changes will
   follow. `../decisions/0001-record-architecture-decisions.md` has the template.

Do not delete the superseded value. Record it as superseded with its reason; this
project's rule is that nothing which is the only copy of a fact gets removed
(SPEC §6). A prior claim that was overturned stays in the record as
`[unverified]` or "superseded", not silently dropped — `../research/version-lineage.md`
§7 is the model.

## 6. Why no further patched versions exist

The patch lineage ends at the frozen build. This is a decision, not an oversight:

- **The signing key is gone.** The baseline was signed with a locally generated debug
  key whose private key is not in any workspace. Any rebuilt package is a different
  application identity and cannot update an installed copy in place. A "next version"
  would therefore be an uninstall-and-reinstall, not an upgrade.
- **The backend is dead.** The patch lineage existed to make a networked companion app
  behave; its services no longer answer. New patches would have nothing to talk to.
- **The platform window has closed.** `minSdk 19` / `targetSdk 28` with 32-bit-only
  native libraries means the package is already uninstallable on a 64-bit-only
  userspace, and its target SDK is far outside current platform requirements.
- **The project's purpose is understanding, not distribution.** Producing new APKs
  would add third-party distribution surface without adding a research result.

The prohibition is explicit in the governance rules (SPEC §10) and is restated in
`AGENTS.md` §9 and `CONTRIBUTING.md`. Building the archived tree to prove it still
reproduces is permitted and encouraged; producing a new numbered version is not.

## 7. The excluded companion material

`archived/decoded/lib/` and `archived/decoded/assets/servants/*.zip` are part of the
tree conceptually and absent from version control by policy. They are restored by
`rebuild.ps1 -StageAssets` from `<local-archive>/dependencies/lib/` and
`<local-archive>/assets/servants/`:

- the ten `.so` files are third-party binaries, exactly recoverable from the baseline
  APK with per-file hashes verified
  (`../decisions/0006-native-libraries-are-excluded-from-version-control.md`);
- the 49,705,224-byte character bundle is first-party product content and is not
  recomputable at all.

Consequence, stated plainly: a fresh clone cannot build byte-faithfully. The build
refuses loudly rather than producing a plausible-looking APK that is silently
different. Both are recorded decisions
(`../decisions/0004-non-distributable-inputs-come-from-a-local-archive.md`).

## Sources

- `../../archived/README.md` — what the directory contains and its file counts, the
  three-stage lineage, the measured tree facts, the retired scripts and why each was
  retired, the "what cannot be reproduced" table.
- `../../archived/decoded/AndroidManifest.xml`, `../../archived/decoded/apktool.yml` —
  package, SDK levels, version strings, apktool version, `usesFramework.ids`.
- `../../tests/build/Test-ArchivedDecoded.ps1` — the pinned invariants this policy
  protects.
- `../../tests/build/README.md` — what to do when an assertion fails, and the rule that
  `archived/README.md` is updated in the same change.
- `../../tools/build/rebuild.ps1` lines 1–26, 233–303 — the excluded inputs and the
  staging behaviour.
- `../../tools/build/verify-build.ps1` lines 1–45 — the comparison that the
  rebuild-and-compare obligation is discharged with.
- `docs/development/build-guide.md` §4, §7 — expected outputs and why signing is
  separate.
- `docs/development/known-limitations.md` — the consequences of the exclusion policy.
- `docs/development/third-party-material.md` — the licence position of the frozen
  material.
- `docs/decisions/0002-archived-is-the-frozen-legacy-baseline.md`,
  `0004-non-distributable-inputs-come-from-a-local-archive.md`,
  `0006-native-libraries-are-excluded-from-version-control.md` — the decisions this
  policy enforces.
- `docs/research/version-lineage.md` §2, §5, §7 — the five lineups, the DEX
  re-verification, and the superseded-conclusions record.
- `<local-archive>/_coord/SPEC.md` §6 (truth discipline), §10 (prohibitions).
