# Contributing to Mimikko

Read [AGENTS.md](AGENTS.md) first. The [product vision](docs/product/vision.md) defines the intended product; engineering choices should serve it. Preserve the legacy baseline and respect [third-party notices](THIRD_PARTY_NOTICES.md).

## Branches and reviews

Start from current `main` on a short-lived topic branch such as `docs/engineering-foundation` or `fix/asset-loading`. Record the base revision and preserve unrelated work. Keep commits independently reviewable; documentation and tests may accompany implementation when necessary for a complete change.

Use one PR for a coherent outcome. Review the combined diff and applicable checks before merging. A draft is appropriate if verification is incomplete; merge only with maintainer authorization. Parallel contributors agree on ownership and validate the integrated tree.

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

The historical patch lineage remains frozen. New application versions are distinct from legacy provenance; do not reuse its signing identity or version labels as evidence of an upgrade. Record notable engineering changes in [CHANGELOG.md](CHANGELOG.md). Releases and distribution are separate maintainer decisions subject to the material policy; never upload vendor APKs or raw device evidence as CI artifacts.

## Sources

- [Agent guidance](AGENTS.md), [reconstruction route](docs/decisions/0012-source-recovery-first.md), [tracking decision](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- [Documentation policy](docs/development/documentation-style.md) and [legacy policy](docs/development/legacy-implementation-policy.md).
