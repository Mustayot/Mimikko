# Contributing to Mimikko

Read [AGENTS.md](AGENTS.md) first. The [product vision](docs/product/vision.md) defines the intended product; engineering choices should serve it. Preserve the legacy baseline and respect [third-party notices](THIRD_PARTY_NOTICES.md).

## Branches and reviews

Start from current `main` or the agreed integration checkpoint on your own workstream branch, such as `docs/engineering-foundation` or `fix/asset-loading`. Record the base revision and preserve unrelated work. Do not force-push or overwrite another contributor's branch.

Commit and push each coherent implementation phase promptly without waiting for all tests or review. During long tasks, push regular checkpoints as clearly labeled work-in-progress commits (normally at least every 30 minutes during active work, subject to the remote tracking and sensitive-data rules below). Record what was checked, what remains and whether independent review is pending. A recovery checkpoint may be incomplete or uncompiled; label it accordingly. Keep any local-only inputs or generated output in the scratch workspace, not in a remote WIP checkpoint. A checkpoint is not approval to merge.

Before committing or pushing a checkpoint, inspect the staged changes and all outgoing commits, and confirm the authorized destination under the [sensitive data policy](docs/development/sensitive-data-policy.md). Never commit or push credentials, private configuration, material outside the authorized tracking boundary in [AGENTS.md](AGENTS.md#8-tracking-boundary), or other sensitive data. Apply the [remote tracking rules](docs/development/third-party-material.md#6-review-changes). Public distribution is outside the current project scope and is not a gate for local implementation or eligible engineering checkpoints. Keep questionable outgoing material local without stopping unrelated development.

During product-first recovery, use one PR for a broad integrated milestone or consolidated repair batch, not individual features. Push checkpoint commits to workstream branches without opening micro-PRs; the integrator may combine WIP on a dedicated integration branch. Full CI and independent review apply at the combined milestone, not each checkpoint. Existing PRs are reusable inputs, not prerequisites to continuing work. Before requesting independent review, verify that the exact commit is on GitHub and record its full SHA in the PR or handoff. If the candidate SHA changes, record the replacement and independently review the new candidate; do not carry forward an approval for a different tree. Do not merge untested or unreviewed work into `main`. Merge only with maintainer authorization, independent review of the final candidate and all required CI checks passing for it. Parallel contributors agree on ownership and validate the integrated tree at milestone closeout. Non-blocking defects are queued for consolidated repair.

## Commits

Use English [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/): `type(scope): imperative description`. Scope is optional.

| Type | Purpose |
| --- | --- |
| feat, fix | New behavior or correction |
| refactor, perf | Structure or performance |
| docs, test | Documentation or verification |
| build, ci, chore | Build, automation or maintenance |
| style, revert | Formatting without behavior change, or reversal |

Explain material decisions and compatibility effects in the body; use the standard breaking-change marker when appropriate. Do not rewrite published history just to improve formatting.

## Verification

Use the [build and test matrix](docs/development/build-and-test.md), not a blanket requirement to run device or legacy packaging checks for every prose edit. Preserve test coverage and evidence. Review the staged or PR diff for unintended vendor changes and secrets. A missing prerequisite must be reported as NOT_RUN or SKIP, not PASS.

## Pull requests

Use an English Conventional Commit title and the [PR template](.github/pull_request_template.md). Explain the outcome, issue, actual commands and results, compatibility impact and remaining gaps. Use `Closes #N` only when the PR satisfies the issue. For a product change, identify the [affected journey](docs/research/recovery-status.md#feature-coverage) and [tested configurations](docs/development/build-and-test.md#product-runtime-evidence). Distinguish a match to the original from a patch, replacement or intentional improvement. Do not claim runtime parity from a build or static comparison.

## Versions and artifacts

The historical patch lineage remains frozen. New application versions are distinct from legacy provenance; do not reuse its signing identity or version labels as evidence of an upgrade. Record notable engineering changes in [CHANGELOG.md](CHANGELOG.md). Releases and distribution are separate maintainer decisions subject to the material policy; never upload vendor APKs or raw device evidence as CI artifacts. If a local recovery output cannot be pushed, retain it locally and checkpoint the shareable code, test harness, progress and exact reproduction steps instead.

## Sources

- [Agent guidance](AGENTS.md), [reconstruction route](docs/decisions/0012-source-recovery-first.md), [tracking decision](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- [Documentation policy](docs/development/documentation-style.md) and [legacy policy](docs/development/legacy-implementation-policy.md).
