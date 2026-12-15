# Third-party material

## 1. Public reference access and material rights

[ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) governs what the existing public remote may contain. [Third-party notices](../../THIRD_PARTY_NOTICES.md) identify components and unresolved rights. Keep those questions separate: a tracked file is not automatically available for a new application or public release.

**Local restoration first.** The maintainer authorizes autonomous local recovery, integration, compilation and runtime testing using existing repository inputs. Public distribution and release packaging are outside the current project scope; do not make their requirements prerequisites for local work.

The standing scope includes examination, ordinary unpacking of accessible archives, source recovery, resource integration, local builds and playback of existing inputs, and compatibility experiments with available runtimes. Do not require new exports, a separate project approval, a publication-ready license dossier, or complete catalog qualification as a preliminary step for every local experiment. Record provenance and investigate concrete local-use restrictions when relevant; project authorization does not create third-party rights or authorize bypassing access controls. Use a recoverable local workspace and suitable Android test environments. Preserve incomplete checkpoints; continue independent work when an input is genuinely unavailable.

## 2. Tracking decisions

| Material | Disposition |
| --- | --- |
| Frozen decode, including the archived bundle and native libraries | Preserve in place. No normalization, extracted duplicates or convenience copies |
| Reference APK, official samples and framework | Keep only the [baseline](../../baseline/README.md), [two samples](../../upstream/README.md) and [framework input](../../dependencies/README.md) specified in ADR 0009 |
| Generated Java | Preserve [the renamed view, index and annotated subset](../../reference/README.md) as reading aids, not application source |
| Raw decompiler trees, historical patches, rebuilt APKs, caches and toolchain archives | Keep outside Git. Do not publish as CI artifacts |
| Standalone models, textures, voice clips, extracted bundles and viewer dependencies | Prefer original inputs for lawful restoration; avoid redundant tracked copies and document provenance |
| Device evidence, signing material and credentials | Follow the [sensitive data policy](sensitive-data-policy.md). Public certificate entries already in the decode are not private keys |
| New upstream source or dependencies | Check origin, version, applicable terms and notices before introduction; document changes and obligations with the contribution |

## 3. Before reuse

Record independently authored behavior separately from bundled implementation and content. Retain upstream notices and provenance; do not require a distribution assessment before starting local engineering. The [Launcher3 study](../research/launcher-upstream-identification.md) §8.2 explains the limits of its header evidence.

## 4. Why the inputs remain together

The original exclusion plan made a complete comparison depend on a second workspace. ADR 0009 narrowed that exception to a reproducible legacy reference. The frozen resource tree includes artwork, fonts, database files, public certificates and vendor code. Removing selected files for tidiness changes the comparison input. Keeping them in place is not a precedent for copying them into maintained source.

## 5. Historical inventory

The [initial governance report](governance-report.md) describes the earlier local archive. The pre-change inventory and post-change counts refer to different trees. The [tracking decision](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) §Verification and [input inventory](external-assets-and-dependencies.md) §§3, 6 record the later evidence. Do not use a historical file count to accept a new payload.

The original portability audit [reported] checked case-folded paths, reserved device names, illegal characters and path lengths. The [reference index](../../reference/README.md) explains the reserved-name adaptation; use descriptors to identify classes.

## 6. Review changes

Check the actual outgoing paths and content, including additions under already tracked directories. [Ignore rules](../../.gitignore) and [scanner exceptions](../../tools/verification/repo-hygiene.py) are broader than a grant to add files. Run the [applicable checks](build-and-test.md). Investigate unexpected changes instead of refreshing locks or suppressing findings.

Public releases and redistribution are not current deliverables. Defer release-specific licensing, packaging and audience decisions until a separate release project is authorized. Continue local recovery regardless of unresolved distribution questions. Remote engineering checkpoints remain subject to ADR 0009 and the sensitive-data policy; keep local-only payloads out of outgoing commits. Do not block unrelated source or documentation checkpoints on the eligibility of a local APK or asset bundle.

## Sources

- [ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) decision items 1–8, [legacy policy](legacy-implementation-policy.md) and [third-party notices](../../THIRD_PARTY_NOTICES.md).
- [Governance snapshot](governance-report.md), historical inventory in this file at `db4587d` §§3–5, [reference layout](../../reference/README.md) and [.gitignore](../../.gitignore) §8.
- [Input locks](../../tools/verification/ci.py), lines 27–35 and 127–137; [scanner](../../tools/verification/repo-hygiene.py), lines 100–125.
