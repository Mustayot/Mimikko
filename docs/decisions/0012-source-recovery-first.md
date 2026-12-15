# 0012: Recover original first-party implementation before rewriting

- Status: Accepted in [PR #42](https://github.com/Mustayot/Mimikko/pull/42) under [#7](https://github.com/Mustayot/Mimikko/issues/7)
- Date: 2026-12-13
- Workflow clarification: 2026-12-15, under #7
- Supersedes: [ADR 0008](0008-reconstruction-route.md) for first-party implementation strategy (decisions 1–4); retains its historical measurements and resource-identity requirements as refined by [ADR 0011](0011-source-resource-boundary.md).
- Related: #7, #31, #40, #41, #32.

## Context

Official classic 2.7.6 user-visible fidelity is the minimum deliverable. The upstream Launcher3 base is useful, but the original first-party layer must not be replaced by independently designed behavior by default. ADR 0008 measured substantial decompiler defects and dependency-closure errors. Its 252/355 sample result is not a complete source build; neither it nor the successful hybrid packaging probe compares the total effort or fidelity of source recovery versus independent implementation. Existing name maps and the indexed v19 Java/Smali offer a starting point, not proof of parity. Official code and resource differences remain to be checked under #31.

## Decision

The controlling [local-first workflow](../development/third-party-material.md#1-public-reference-access-and-material-rights) applies to every decision below. Publication readiness, per-module permission requests and complete preliminary qualification are not local engineering gates. Agents may choose the scale and order of reversible recovery experiments, including whole-tree builds and direct integration in local working copies. Final 1:1 acceptance remains evidence-based.

1. Keep the maintained Launcher3 base and functioning infrastructure where useful. Recover first-party code from the original implementation by default. Reuse permitted original source bodies after repairing decompiler defects and dependencies, using the Smali/DEX control flow as the authority when Java is missing or wrong. Preserve behavior, including failure paths, defaults, ordering, side effects and persistence. Restore permitted original XML and resources rather than designing substitutes.
2. Prefer exact identified upstream dependencies where compatible and permitted. Replace incompatible dependencies or service/platform boundaries with narrowly scoped adaptations; preserve original user-visible semantics and the non-commercial, independent-operation requirements. Locally unavailable server logic is not recoverable merely from a client stub.
3. Maintain reusable, versioned symbol mappings keyed by DEX descriptors and member signatures. Distinguish confirmed original names, inferred semantic aliases and unknowns. Use existing mapping tools, cross-version matching, reference metadata and deterministic remapping; AI may propose aliases or repairs, but mappings and semantic changes must be reviewed and tested. Check overloads, overrides, reflection, JNI, serialization and resource identity before applying renames.
4. Use broader connected module batches or whole-tree source recovery, symbol mapping, automated repair and compilation experiments in isolated scratch workspaces where they accelerate product recovery. Keep recoverable WIP checkpoints even when a batch cannot yet compile. Do not make exhaustive deobfuscation or a complete legacy-tree build a prerequisite for delivering a journey. Do not commit another generated vendor tree. Integrate connected recovered code into the local app during experiments without waiting for individual reviews. Review maintainability, behavior and the actual outgoing changes before merging; raw generated reference remains reference. If direct recovery is demonstrably impractical, port the original control flow from Smali and resources; independently reimplement only the necessary remainder with evidence and tests.
5. Use a narrow mixed-source/bytecode or runtime bridge when evidence supports it, subject to ADR 0011 resource reconciliation and applicable material permissions. A larger architectural change is permitted if measured compatibility, fidelity or maintenance benefits justify it. Preserve the baseline and existing useful work; no automatic rollback or parallel competing launcher.
6. Deliver coherent working product batches following the priorities and dependencies in #7. Independent unblocked work need not wait for #40 or any other open acceptance row. Use L1 official observations/static inputs first; use v19 static leads provisionally with explicit version and retest records. Missing device/reference evidence blocks the affected final acceptance, not supported reversible implementation. Use the [standing local-use rule](../development/third-party-material.md#1-public-reference-access-and-material-rights). Scope any unavailable input or actual rights restriction to the work that depends on it.

## Product-first execution clarification (2026-12-15)

The [controlling batch mode](../../AGENTS.md#product-first-batch-recovery--controlling-execution-mode) supersedes per-slice review and full-validation cadence. Recover and integrate large connected groups first; maintain branch checkpoints and targeted local checks; use full CI, independent review and paired device validation at broad integrated milestones. Evidence and final 1:1 acceptance remain unchanged.

## Verification and promotion

For #40, recover at least one original class or method where feasible and restore one missing/decompiler-failed behavior from its bytecode where the evidence supports it. Record the descriptor/signature, original version, relevant branch/resource references, repair method, build/test result and unresolved differences. Use this actual product slice to evaluate recovery cost and fidelity; do not stop at a route report. Compare original and candidate runtime when available. Compile and test broad integrations, including negative branches, and preserve the #31 ledger and #18 final acceptance gates. A successful build, fixture or mapping count is not parity.

## Boundaries

No change to the frozen baseline, tracking exceptions, applicable license/authorization requirements, confidentiality, signing or release policy. No protected extraction, access-control circumvention or unauthorized third-party redistribution. Follow the amended ADR 0009 for reference access and tracking. The source-only resource boundary remains intact until a justified integration decision changes it. Do not misrepresent inferred symbols as original names or untested behavior as an observed match.

## Sources

- [ADR 0008](0008-reconstruction-route.md), [ADR 0011](0011-source-resource-boundary.md), [ADR 0009](0009-track-the-build-inputs-in-the-private-remote.md).
- [Source recovery pipeline](../research/source-recovery-pipeline.md), [semantic map coverage](../research/semantic-map-coverage.md), [reference ledger](../research/classic-reference.md).
- [Product vision](../product/vision.md), [agent workflow](../development/agent-workflow.md).
