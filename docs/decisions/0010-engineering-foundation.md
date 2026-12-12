# 0010. Engineering foundation for application reconstruction

- Status: Accepted
- Date: 2026-12-13
- Related: 0002, 0005, 0007, 0008, 0009
- Scope: current engineering policy; no new application architecture or legacy payload modification

## Context

Issue #1 asks for a maintainable Android reconstruction foundation. Earlier policy was written for a frozen research archive, while ADR 0008 already selects a source reconstruction route. ADR 0009 changes which reference inputs a clone contains. Current guides must not treat either obsolete premise as a permanent engineering restriction.

## Decision

Maintain a clear distinction between immutable reference, transitional experiments and maintained application source. Use English Conventional Commits, coherent issue-linked PRs, change-specific verification and explicit evidence boundaries. Do not require legacy APK identity for intentional product changes: compare the relevant surface and behavior and account for deliberate differences. Keep byte-preserving baseline reproduction as its own gate.

The tracking exceptions of ADR 0009 remain narrow. No distribution authorization is implied. Existing evidence and decision records remain historical; current procedures take precedence where their scope overlaps. Adopt reusable engineering practices from RealWorld without inheriting its Rust-specific tooling, research protocols or unrelated constraints.

## Consequences

New source can be developed without reopening the historical patch lineage. The formal app does not exist until source is actually introduced. Historical compile and packaging evidence is not a product runtime claim. Review remains proportionate to the affected behavior.

## Sources

- [Issue #1](https://github.com/Mustayot/Mimikko/issues/1).
- [ADR 0007](0007-reconstruction-work-layout.md), [ADR 0008](0008-reconstruction-route.md), [ADR 0009](0009-track-the-build-inputs-in-the-private-remote.md).
- [RealWorld contribution conventions](https://github.com/Mustayot/RealWorld/blob/main/CONTRIBUTING.md) and [agent guidance](https://github.com/Mustayot/RealWorld/blob/main/AGENTS.md).
