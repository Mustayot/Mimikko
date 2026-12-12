# Development guide

For a user-visible change, find the [journey](../research/recovery-status.md#feature-coverage), identify the [reference version](../research/version-lineage.md) and review the corresponding evidence. An older study explains the client it examined. It does not set the product scope, indicate current service availability or establish support for a device.

| Topic | Document |
| --- | --- |
| Product goals and acceptance | [Product vision](../product/vision.md), [runtime evidence](build-and-test.md#product-runtime-evidence) |
| Identify a dependency | [Launcher](../research/launcher-upstream-identification.md), [character](../research/character-system-recovery.md), [data and services](../research/network-data-recovery.md) |
| Case history and prior findings | [Patch history](../research/patch-history-and-defects.md), [research review](../research/review-report.md), [evidence index](../research/evidence-index.md) |
| Starting, integrating and reporting work | [Agent workflow](agent-workflow.md), [contributing](../../CONTRIBUTING.md) |
| Validation by change type | [Build and test matrix](build-and-test.md) |
| Environment and legacy build | [Environment setup](environment-setup.md), [build guide](build-guide.md) |
| Existing test mechanics | [Testing and verification](testing-and-verification.md) |
| Source and tooling conventions | [Coding style](coding-style.md), [tool conventions](tool-conventions.md) |
| Documentation and evidence | [Documentation style](documentation-style.md) |
| Legacy preservation and external inputs | [Legacy policy](legacy-implementation-policy.md), [assets and dependencies](external-assets-and-dependencies.md) |
| Sensitive data and third-party material | [Sensitive data](sensitive-data-policy.md), [third-party material](third-party-material.md) |
| Open technical limitations | [Known limitations](known-limitations.md), [recovery status](../research/recovery-status.md) |
| Earlier governance snapshot | [Governance report](governance-report.md) (historical, not current policy) |

## Decisions

Read the [decision index](../decisions/README.md) for precedence. ADR 0007 defines the reconstruction layout, ADR 0008 the chosen route, and ADR 0009 the current tracking exceptions. ADR 0010 separates legacy reproduction from product validation. Later decisions supersede earlier decisions only within their stated scope.

## Sources

- [Agent guidance](../../AGENTS.md), [contributing](../../CONTRIBUTING.md), [reconstruction route](../decisions/0008-reconstruction-route.md).
