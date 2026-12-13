# Security policy

## 1. Scope

Report risks in the reconstruction, its tools, documentation and build process. Examples include a leaked credential or device record, a dependency that bypasses verification, an unexpected network request, private data sent to an optional service or misleading material provenance.

The original vendor application is a reference. Report independent upstream defects to their owners; report any exposure created by this project's use of that software here. Do not test against other people's devices, accounts or live services.

## 2. Reporting a vulnerability privately

Use the host's private reporting feature if available or an established private channel to the maintainer. Do not open a public issue or paste sensitive values into a message, issue, PR or log.

Give the affected path or revision, the kind of exposure, its likely impact and whether it reached history or an artifact. For a live credential, have its owner revoke or rotate it immediately. Follow the [incident procedure](docs/development/sensitive-data-policy.md#6-incident-response). Removing a file in a later commit leaves its history intact.

The acknowledgment target is seven days. There is no paid bounty or guaranteed fix window.

## 3. How secrets are handled

Follow the [sensitive data policy](docs/development/sensitive-data-policy.md) for credentials, redaction, test evidence and review. Keep keys and keystores outside the repository. Repository access controls and ignore rules do not protect secrets included in a commit.

## 4. Testing safely

- Use a disposable test environment for the archived build. Isolate it from personal data and live services. Keep screenshots, notifications, device logs and signing output private.
- Prefer unsigned [legacy comparison](docs/development/build-and-test.md#legacy-reproduction). When installation is necessary, read the [signing limitations](docs/development/build-guide.md#7-why-signing-is-a-separate-step) first.
- Test the maintained launcher without original services. Exercise optional integrations with controlled inputs and check denial, loss of connectivity and disabled states. Do not use real personal conversations or account data as fixtures.

## 5. Project boundaries

[ADR 0009](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md) permits specified legacy inputs and generated references on the existing public remote. Publicly obtainable reference APKs and assets are authorized project research inputs, not inherently confidential. Apply third-party distribution rights separately; protect credentials and private evidence. Preserve [third-party notices](THIRD_PARTY_NOTICES.md).

Use permitted content with direct free access or clearly identified local simulations under the [product vision](docs/product/vision.md). No live payment, vendor entitlement manipulation, access-control bypass or instructions to defeat protections.

## 6. Supported versions

A legacy reproduction recipe is not a support promise. Consult [recovery status](docs/research/recovery-status.md) for application evidence and [known limitations](docs/development/known-limitations.md) for open constraints.

## Sources

- [Tracking decision](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md), [material policy](docs/development/third-party-material.md) and [sensitive data policy](docs/development/sensitive-data-policy.md).
- [Product vision](docs/product/vision.md) and [validation matrix](docs/development/build-and-test.md).
