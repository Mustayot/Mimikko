# Third-party material

## 1. Public reference access and material rights

[ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) governs what the existing public remote may contain. [Third-party notices](../../THIRD_PARTY_NOTICES.md) identify components and unresolved rights. Keep those questions separate: a tracked file is not automatically available for a new application or public release.

**Local restoration and validation are the current project scope. Public distribution is not a deliverable.** The maintainer authorizes agents to start local recovery and integration directly from existing accessible repository inputs, including source, layouts, original resources, character data and runtime components, without further project-level approval. Full inventories, provenance reports, release review and final qualification may be developed alongside experiments rather than imposed as blanket prerequisites. Use ordinary accessible inputs and respect actual access controls and applicable third-party rights.

The standing local scope includes existing lawful source, layouts, styles, original assets and pinned official references, as well as supported dependencies and runtimes under their applicable terms. Use them in direct recovery and broad isolated build or native compatibility experiments. An isolated checkpoint can remain incomplete or uncompiled. Normally install and run verified reference APKs on a supported isolated Android target using the [existing protocol](build-and-test.md#isolated-reference-passes). Use no protected access, circumvention, personal data or real credentials. A blocked component does not block independent recovery.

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

Separate independently authored behavior from bundled implementation and content. Check an upstream component's own notices rather than inferring rights from an adjacent library or a package name. The [Launcher3 study](../research/launcher-upstream-identification.md) §8.2 explains the limits of its header evidence.

## 4. Why the inputs remain together

The original exclusion plan made a complete comparison depend on a second workspace. ADR 0009 narrowed that exception to a reproducible legacy reference. The frozen resource tree includes artwork, fonts, database files, public certificates and vendor code. Removing selected files for tidiness changes the comparison input. Keeping them in place is not a precedent for copying them into maintained source.

## 5. Historical inventory

The [initial governance report](governance-report.md) describes the earlier local archive. The pre-change inventory and post-change counts refer to different trees. The [tracking decision](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) §Verification and [input inventory](external-assets-and-dependencies.md) §§3, 6 record the later evidence. Do not use a historical file count to accept a new payload.

The original portability audit [reported] checked case-folded paths, reserved device names, illegal characters and path lengths. The [reference index](../../reference/README.md) explains the reserved-name adaptation; use descriptors to identify classes.

## 6. Review changes

Check the actual outgoing paths and content, including additions under already tracked directories. [Ignore rules](../../.gitignore) and [scanner exceptions](../../tools/verification/repo-hygiene.py) are broader than a grant to add files. Run the [applicable checks](build-and-test.md). Investigate unexpected changes instead of refreshing locks or suppressing findings.

No public release or redistribution is planned. Do not spend development time preparing release permissions or packaging for an external audience. For engineering checkpoints, inspect only the actual outgoing content against ADR 0009 and the sensitive-data policy. Local-only materials, unresolved payloads and private evidence stay in the local workspace; push shareable implementation and reproducible progress independently. Local development must continue even when a particular artifact cannot be shared. Any future public release is a separate decision, not a current acceptance gate.

## Sources

- [ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) decision items 1–8, [legacy policy](legacy-implementation-policy.md) and [third-party notices](../../THIRD_PARTY_NOTICES.md).
- [Governance snapshot](governance-report.md), historical inventory in this file at `db4587d` §§3–5, [reference layout](../../reference/README.md) and [.gitignore](../../.gitignore) §8.
- [Input locks](../../tools/verification/ci.py), lines 27–35 and 127–137; [scanner](../../tools/verification/repo-hygiene.py), lines 100–125.
