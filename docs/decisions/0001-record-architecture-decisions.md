# 0001. Record architecture decisions

- Status: Accepted
- Date: 2026-12-12

## Context

This repository is the product of a research pass that made a number of choices which
will constrain every later change: what stays in version control, where excluded input
comes from, what a directory means, what a document must prove. Those choices were
previously argued in conversation, in commit messages and in the pre-rewrite planning
notes, which means a new contributor meets the conclusion without the reasoning, and
the next agent re-litigates it.

The project also has an unusual failure mode for a code repository: a wrong claim is
cheap to write and expensive to detect, because there is no compiler and no runtime
here to contradict it. That makes the reasoning behind a structural choice part of the
deliverable rather than a comment.

## Decision

Lasting choices are recorded as numbered decision records under `docs/decisions/`, one
file per decision, named `NNNN-kebab-case-title.md` with a zero-padded, monotonically
increasing number. Each record has six sections in this order: Status, Context,
Decision, Consequences, Alternatives considered, Sources.

Rules:

1. **Scope.** A record is for a choice that constrains future work. It is not for a
   task, a bug fix or a description of how something works — those belong in
   `docs/development/` or `docs/architecture/`.
2. **Alternatives are mandatory.** A record listing one option is an announcement.
   Record the option that lost and why, so the next reader does not propose it again
   in good faith.
3. **Consequences include the cost.** Every decision here has one. A record that
   claims only benefits is unfinished.
4. **Status** is one of `Accepted`, `Superseded by NNNN`, `Deprecated` or `Proposed`.
   A superseded record is never deleted: it is amended with its status and the reason,
   because a superseded decision is still the explanation for the state it produced.
5. **Amendment, not duplication.** If a new choice touches an existing subject, amend
   that record with a dated note and a new status, or supersede it explicitly. Two
   records arguing the same question is the outcome this process is meant to prevent.
6. **Two-way linking.** The documents and code affected by a decision link to it, and
   the record lists them in its Sources. A record nobody links to is dead text.
7. **Decisions are facts about the repository.** The record describes what was decided
   and why; measurements it relies on carry the usual evidence tags (see
   `0005-documentation-naming-and-evidence-standard.md`).
8. **Records are English**, kebab-case, and follow `docs/development/documentation-style.md`
   like every other document.

## Consequences

- A contributor can read six short records and understand why the repository is shaped
  the way it is, without archaeology in commit history.
- Structural changes get more expensive to make casually, which is the point: the two
  most costly mistakes available here — committing third-party binaries, or editing the
  frozen tree without a comparison — now require contradicting a written record.
- A record can go stale. The mitigation is the status field plus the rule that a change
  which contradicts a record amends it in the same commit. Reviewers are expected to
  check for that.
- The set is small and will stay small. The current six cover repository shape and
  evidential standards; feature-level questions belong in the technical documents.

## Alternatives considered

- **Keep decisions in commit messages only.** Rejected: commit history is not
  discoverable from the tree, and this repository's initial commit is a single
  governance sweep whose message cannot carry six arguments.
- **One living `DECISIONS.md`.** Rejected: it grows without bound, cannot be linked per
  subject, and every edit touches the whole file, so review of one decision re-reads
  all of them.
- **A wiki or an external issue tracker.** Rejected: the material must travel with the
  clone (there was no remote when this was decided, and the private one that exists
  now is not a place for a second copy of the record); external documents are the
  first thing to rot.
- **No records at all, on the grounds that the repository is a research archive.**
  Rejected: the tracking and exclusion policy is exactly the kind of choice a future
  reader will otherwise reverse by accident.

## Template

Copy this into the new file and fill every section.

```markdown
# NNNN. Imperative title, no trailing period

- Status: Accepted
- Date: YYYY-MM-DD

## Context

What forced a decision. The constraints, the measured facts, the prior state. Cite
`file:line` and tag non-trivial claims.

## Decision

What was decided, as instructions. Numbered rules if there is more than one.

## Consequences

What follows, including the cost accepted and what becomes harder. Say what a
contributor must now do differently.

## Alternatives considered

Each option that lost, with the reason it lost. At least one.

## Sources

- `path/to/file` — what it contributed.
```

## Sources

- `../../AGENTS.md` §3, §9 — the directory authority map and the prohibition list that
  the records formalise.
- `../../CONTRIBUTING.md` "Proposing a decision record" — the contributor-facing
  procedure that points here.
- `docs/development/README.md` "Decision records" — the index of the current set.
- `docs/development/documentation-style.md` — the rules a record follows like any other
  document.
- `0002` … `0006` in this directory — the records written under this process.
- `<local-archive>/_coord/SPEC.md` §5, §6, §9 — evidence grading, truth discipline and
  the write scopes that the governance pass worked within.
