# AGENTS.md

Maintenance guide for humans and agents working in Mimikko. The objective is the non-commercial, faithful and independently usable reconstruction defined in the [product vision](docs/product/vision.md). Optional AI is an extension, not a prerequisite. The frozen legacy tree is a reference; permitted, repaired original implementations may become maintained application source.

## 1. Start here

Read the [product vision](docs/product/vision.md), issue, relevant comments, existing PR and actual checkout. Record the starting commit and worktree state. Use [CONTRIBUTING.md](CONTRIBUTING.md) for Git and review, [build and test matrix](docs/development/build-and-test.md) for validation, [coding style](docs/development/coding-style.md) for implementation, and [agent workflow](docs/development/agent-workflow.md) for work routing. For remote-only work, pin the remote revision.

## 2. Engineering direction

**Local restoration first.** The maintainer authorizes autonomous local recovery, integration, compilation and runtime testing using existing repository inputs. Public distribution and release packaging are outside the current project scope; do not make their requirements prerequisites for local work.

This rule controls the engineering workflow over older issue wording, recovery notes and approval procedures. No per-item or per-module maintainer approval, fixed batch-size limit, mandatory preliminary feasibility report, or completed reference comparison is required before beginning reversible local implementation. Use original source, resources, character content and compatible runtime inputs directly in local working copies; try full-tree recovery, combined modules, source/bytecode bridges and alternative Android environments as needed. Keep experiments moving, record actual technical blockers and continue independent work. Preserve the final fidelity and evidence requirements. See the [material policy](docs/development/third-party-material.md#1-public-reference-access-and-material-rights).

Follow [ADR 0012](docs/decisions/0012-source-recovery-first.md) and the [recovery status](docs/research/recovery-status.md). Retain useful Launcher3 infrastructure; recover permitted original first-party implementations as the default. Repair Java against Smali/DEX, reuse suitable dependencies and original resources, and port missing control flow before considering independent reimplementation. Maintain reusable semantic mappings and use connected module batches and broad isolated recovery experiments without making them a prerequisite for product slices. Apply [ADR 0011](docs/decisions/0011-source-resource-boundary.md) to identity consumers. Change architecture when evidence warrants it; record a superseding decision rather than silently contradicting an ADR.

Require 1:1 user-visible restoration of official classic 2.7.6. Use the [reference ledger](docs/research/classic-reference.md) before defining behavior. Keep v19, fixtures and implementation choices separate. Missing official observations block acceptance, not implementation. Use authorized static evidence for reversible PROVISIONAL work, record the source and unresolved cases, test the behavior and replace provisional choices when paired observations arrive. Do not expand substitute content as product work, infer defaults from the candidate, or pass a gap without a scoped maintainer decision. Evaluate changes against the product vision; avoid narrowing the feature scope to fit the current implementation. Preserve core operation without original services or AI. For a changed journey, update [feature coverage](docs/research/recovery-status.md#feature-coverage) with its ledger keys, owner, reference defaults, gaps and [runtime evidence](docs/development/build-and-test.md#product-runtime-evidence). Do not copy v19 workarounds or require a vendor service merely because the archive contains them.

## Product-first batch recovery — controlling execution mode

The current milestone is one installable, everyday-usable application substantially indistinguishable from official classic 2.7.6, not a collection of independently polished slices. Final 1:1 acceptance remains unchanged. A fixture-only launcher, absent original companion or disconnected screens is not this milestone.

- Maintain three continuing workstreams: first-run/navigation/settings and remaining journeys; original character/runtime/assets/motion/voice; desktop/drawer/widgets/gestures. Coordinate overlapping changes through one integrator. Reuse existing branches, original code and resources; pursue large connected recovery batches.
- Use workstream branch commits for recoverable checkpoints, not a new PR for each control, screen, fix or commit. Do not require full CI, independent review or maintainer approval at each checkpoint. Continue independent work while existing PRs, reference observations or validation are pending. Use targeted local build and smoke checks at meaningful integration points.
- Consolidate existing work into a broad integration candidate; track non-blocking defects for batch repair rather than halting development. Prioritize real original companion, complete user journeys and an installable APK over isolated polish. Fix crashes, data loss and core journey blockers promptly; do not stop unrelated work.
- Request one combined review and run full applicable CI at the broad integrated milestone, then repeat for consolidated repair batches. Merge to main only after applicable checks, combined review and maintainer authorization; the integration branch may contain explicitly marked WIP. Final device and paired-reference acceptance remains under #18/#7. Report missing evidence as NOT_RUN, not PASS. Do not weaken tests or misstate fidelity.

This mode supersedes conflicting per-slice sequencing rules and older issue work-order language. It does not alter baseline protection, sensitive-data or tracking boundaries, or final product scope.

## 3. Repository ownership

- `archived/decoded/`, `baseline/`, `upstream/` and `dependencies/framework/`: preserved legacy reference and inputs.
- `reference/`: generated Java reading aid and recovery input; never build it as maintained source unchanged.
- `app/`: formal application source, including reviewed and permitted recovered implementations; do not create empty modules.
- `experiments/`: bounded experiments with question, reproducible commands, result and disposition.
- `docs/`, `data/`, `tools/`, `tests/`: documentation, derived contracts, maintained tools and regression coverage respectively.

See [ADR 0007](docs/decisions/0007-reconstruction-work-layout.md) and [ADR 0009](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).

## 4. Invariants

1. Preserve the historical baseline, shipped identifiers, reference APKs and generated evidence. Do not normalize vendor trees or modify the historical external workspace. Reconstruction must not mutate the baseline; exceptions require a separate documented decision and the [legacy verification procedure](docs/development/legacy-implementation-policy.md).
2. Distinguish legacy behavior, experimental findings and implemented application behavior. Never describe raw decompiled Java as buildable application source; verify repaired source before promotion.
3. Preserve resource identifiers and compatibility contracts where the hybrid route depends on them. Validate changed integration edges and intentional differences against the reference.
4. Keep signing identity, payload equivalence, static surface parity and runtime parity separate.
5. Do not delete or weaken applicable tests to manufacture a pass. Replace obsolete coverage only with justified, equivalent or better evidence.

## 5. Build and verification

Use the [build and test matrix](docs/development/build-and-test.md). Prefer targeted checks backed by a combined-tree review. Run the baseline comparison when changing build inputs or packaging. For new source, compile and test the affected behavior, and record whether device testing occurred. A skipped or unavailable check is not a pass.

At the integrated milestone, for every changed interaction, identify which [classic replay](docs/development/classic-replay.md) checkpoints cover it and list uncovered states in the PR. Keep observed expectations tied to the pinned official sample. Never regenerate them from the current implementation. Preserve existing assertions and add negative controls when changing the comparator. A first-run smoke run cannot qualify other journeys.

## 6. Evidence and documentation

Write active engineering work, code comments, issues, PRs and handoffs in English. Direct maintainer communication may use their preferred language. Follow the [documentation policy](docs/development/documentation-style.md); retain evidence grades for material technical claims and the scope of historical measurements. Do not invent numbers or promote static inference to runtime observation.

## 7. Confidentiality

Do not commit credentials, signing material, raw device identifiers, personal paths or private operator evidence. Keep development model identities, agent names and execution budgets out of engineering metadata unless explicitly authorized. Preserve required upstream attribution. Follow [sensitive data policy](docs/development/sensitive-data-policy.md).

## 8. Tracking boundary

Follow [ADR 0009](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md) and existing narrow tracking exceptions. Do not add new copies of vendor payload, build outputs or generated trees. Apply the [publication safeguards](docs/development/third-party-material.md#6-review-changes) to the actual outgoing diff.

All agents, including delegated agents, must checkpoint coherent phases promptly on their own topic branches under the [contributor rules](CONTRIBUTING.md#branches-and-reviews). Use the [agent workflow](docs/development/agent-workflow.md#save-and-recover-progress) to hand off the exact remote commit and resume after interruption.

## 9. Maintenance rules

Prefer the smallest sufficient change, not the smallest diff. Fix root causes and necessary refactoring without unrelated churn. Do not preserve an obsolete abstraction merely because it exists. Keep active names semantic; preserve compatibility identifiers until their consumers are understood. Use the existing tools before introducing another entry point.

## 10. Adding work

Place code with its owning subsystem. Use the existing [tool conventions](docs/development/tool-conventions.md) and [tool inventory](tools/README.md). Update the canonical document, affected tests and relevant decision together. Regenerate derived data with its generator; never edit generated reference files to simulate a source fix.

## 11. Project-specific traps

The reference contains Windows reserved-name adaptations; resolve class identity using descriptors, not filenames. Preserve archived resource IDs and wire spelling at compatibility boundaries; new local features need not implement unused legacy protocols. A separately signed APK cannot be assumed to update an installed legacy copy. See [architecture overview](docs/architecture/overview.md), [deobfuscation](docs/research/deobfuscation.md) and [known limitations](docs/development/known-limitations.md).

## 12. Reporting

Report actual commands, exits, meaningful results, skipped checks and unresolved blockers. Preserve historical evidence without presenting it as fresh. Open or update a broad milestone PR for combined review, not a checkpoint PR; do not merge without maintainer authorization.

## Sources

- [Reconstruction layout](docs/decisions/0007-reconstruction-work-layout.md), [route](docs/decisions/0012-source-recovery-first.md), [tracking policy](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- [Legacy policy](docs/development/legacy-implementation-policy.md), [recovery status](docs/research/recovery-status.md), [tool inventory](tools/README.md).
