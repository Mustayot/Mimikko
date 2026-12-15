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

## Batch execution

Follow the [controlling product-first mode](../../AGENTS.md#product-first-batch-recovery--controlling-execution-mode). Keep the three workstreams executing across related journeys, using local targeted checks and pushed branch checkpoints. Do not stop for per-feature CI, review, micro-PRs or non-blocking defects. The integrator combines existing branches into one installable candidate and schedules combined review and full CI at broad milestones. A blocked dependency blocks only dependent work.

## Save and recover progress

Follow the [contributor checkpoint and merge rules](../../CONTRIBUTING.md#branches-and-reviews). These rules apply to the primary executor and every delegated agent; the integrator tracks ownership and checkpoint status. In each handoff, record the topic branch, full remote commit SHA, completed scope, checks actually run, remaining work and any blockers.

After an executor reset, reconnect or interruption, fetch the recorded GitHub topic branch first and compare its tip with the handoff SHA. Before switching or reconciling, inspect any surviving checkout for unpushed commits, staged or unstaged changes and untracked work. Preserve that work locally before resuming from the verified remote checkpoint. If the remote tip has moved, inspect the new commits and reconcile without overwriting them. If the remote is unavailable, keep local work intact and report the blocker.

## Integrated milestone closeout

Review the actual combined diff. Run the applicable [matrix](build-and-test.md). Report completed scope, commands and exits, skipped checks, evidence and remaining limitations. Update canonical documentation and open or update the coherent PR. Do not invent validation, reviewer involvement or device observations.

## Sources

- [Agent guidance](../../AGENTS.md), [contributing](../../CONTRIBUTING.md), [reconstruction route](../decisions/0012-source-recovery-first.md).
