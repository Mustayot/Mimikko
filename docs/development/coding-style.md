# Coding style

Apply this guide to authored and modified code, not the historical or generated trees. Follow the existing EditorConfig and use idiomatic language conventions.

## Organization and naming

Name modules for their responsibilities, not delivery milestones. Use ordinary Java package and class naming for new Java, snake_case for Python functions and variables, and approved PowerShell verb-noun names for reusable commands. Keep shipped resource IDs, descriptors, wire fields and external CLI options stable unless their consumers have been identified and migration is intentional.

Keep launcher, character rendering, persistence and assistant features behind meaningful subsystem boundaries. Prefer direct implementations until a repeated need justifies an abstraction. Avoid copying vendor source into new locations merely to make it convenient to edit.

## Design and failure handling

Use explicit dependencies and ownership. Validate boundary inputs, surface actionable errors and avoid silent success. Keep network and device operations out of ordinary deterministic tests. Keep generated data reproducible and raw evidence separate from fixtures. Do not silently substitute a new resource ID or assume an unavailable vendor service exists.

## Tests and integration

Test externally meaningful behavior and failure paths. Match tests to the actual implementation and preserve applicable regression coverage. Compilation is necessary, not sufficient. Validate hybrid linkage and resource identifiers where relevant; verify runtime parity separately. Record intentional behavior changes and compatibility implications.

## Sources

- [Reconstruction route](../decisions/0012-source-recovery-first.md), [legacy policy](legacy-implementation-policy.md), [tool conventions](tool-conventions.md), [build matrix](build-and-test.md).
