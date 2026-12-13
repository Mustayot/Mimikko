# Agent workflow

This is a lightweight routing guide. [AGENTS.md](../../AGENTS.md) and [CONTRIBUTING.md](../../CONTRIBUTING.md) are authoritative.

## Start

Read the issue, comments, existing PR and relevant decisions. Establish the revision and worktree state with `git status --short --branch`, `git rev-parse HEAD` and `git diff --stat`, or pin the remote revision for remote-only work. Inspect relevant implementation and evidence before changing it.

## Choose the route

| Situation | Action |
| --- | --- |
| Clear outcome | Recover the original implementation where permitted; implement and verify the complete coherent change |
| Decompiler defect or missing body | Repair against Smali/DEX and test the original branches; use a narrow port if needed |
| Repeated symbol or dependency obstacle | Reuse or improve mappings and tooling; run bounded batch recovery where beneficial without delaying product slices |
| Missing technical fact | Inspect source, run a targeted probe and continue |
| Unresolved architectural choice | Compare alternatives and record the decision with evidence |
| Missing prerequisite or authorization | Report the blocked dependent check and continue independent work |
| Existing implementation or PR | Reuse it; do not duplicate work |

Agents have technical autonomy within the issue and repository invariants. Delegation is optional; do not create ceremony for routine work. Preserve unrelated changes and use a single integrator for overlapping work.

## Closeout

Review the actual combined diff. Run the applicable [matrix](build-and-test.md). Report completed scope, commands and exits, skipped checks, evidence and remaining limitations. Update canonical documentation and open or update the coherent PR. Do not invent validation, reviewer involvement or device observations.

## Sources

- [Agent guidance](../../AGENTS.md), [contributing](../../CONTRIBUTING.md), [reconstruction route](../decisions/0012-source-recovery-first.md).
