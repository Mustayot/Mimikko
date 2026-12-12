# 0005. Documentation naming and evidence standard

- Status: Accepted
- Clarification (2026-12-13): preserve historical citations, not live secret prefixes. See the [sensitive data policy](../development/sensitive-data-policy.md).
- Date: 2026-12-12

## Context

The material this repository was built from is bilingual and heterogeneous: Chinese
planning notes, Chinese diagnostics, English tool output, pre-rewrite status reports in
both, and a large body of exploratory scripts whose comments switch language mid-file.
Conclusions were stated at wildly different strengths — a code-path argument and a
measured result appeared in the same sentence with no distinction — and several claims
were later found to be wrong or unreproducible (for example the two certificate
fingerprints quoted by the prior status report, which match no certificate in the
workspace `[verified]`; `../research/version-lineage.md` §3.3 and
`../../archived/README.md` "Verification procedure and current result").

There is no compiler, no test oracle and no running instance here to catch a false
statement. A wrong claim about this program survives indefinitely, and the only defence
is a rule that makes the strength of every claim visible at the point where it is made.

## Decision

1. **Formal documentation is English only.** Applies to `docs/**`, the root policy
   files, `data/**/README.md`, tool docstrings and comments, test output and every
   commit-visible string. The only permitted Chinese is a quoted in-app string, a
   character voice line or a cited Chinese file name, inside backticks, with an English
   gloss in the same sentence.
2. **Owned file names are lowercase kebab-case** (`.md`, `.py`, `.ps1`, `.json`). The
   fixed root names are the exceptions: `README.md`, `AGENTS.md`, `CONTRIBUTING.md`,
   `SECURITY.md`, `THIRD_PARTY_NOTICES.md`, `CHANGELOG.md`. Third-party required names
   (`AndroidManifest.xml`, `apktool.yml`, dex directory names) are never renamed.
3. **Program identifiers are frozen.** Obfuscated class and package names, Java package
   names, API field names, resource identifiers and in-app strings are program
   semantics. `launcher_info_assistent`, `fetaure_note`, `NicekNames` and `nicekName`
   are shipped spellings that code and server both depend on; correcting them in prose,
   code or data breaks the thing being described.
4. **Every non-trivial factual claim carries exactly one of four inline evidence
   grades:**

   | Grade | Meaning |
   |---|---|
   | `[verified]` | Observed this pass, with a reproducible command or a re-read `file:line` |
   | `[reported]` | Present in earlier project material, not re-verified |
   | `[inferred]` | Reasoned from code structure; no direct observation |
   | `[unverified]` | Asserted but contradicted, untested or untestable here |

   `[reported]` is never promoted to `[verified]` without doing the work. Disagreeing
   sources are resolved if provable, otherwise both are shown and the conflict is marked
   `[unverified]`. Nothing untested is described as working.
5. **Every document ends with a non-empty `## Sources`** listing the
   repository-relative or workspace-relative paths, with line ranges, that the content
   came from — including material that is excluded from Git, cited as
   `<local-archive>/…`.
6. **One H1 per file, no skipped heading levels, relative links for repository files**, tables for
   tabular data, direct citations for runs or external sources, fenced code blocks with a language tag, UTF-8, LF, no BOM, one trailing
   newline. No emoji, no badges, no marketing tone.
7. **No placeholders.** No unfinished labels, no "coming soon", no empty section, no aspirational
   feature described as existing. If a section cannot be filled with real content, it is
   removed.
8. **Omit secret values.** Historical archive citations used a six-character prefix
   and a withholding note. Do not copy live credential fragments. Absolute paths appear only as evidence, and only as placeholders (`<workspace>`,
   `<apk-dir>`, `<user-dir>`, `<device>`).

The operational detail — citation form, table conventions, code block rules, the
scrubbing procedure — is `../development/documentation-style.md`; the secrets rules are
`../development/sensitive-data-policy.md`.

## Consequences

- A reader can tell, without trusting the author, whether a statement was measured,
  inherited, reasoned or doubted. That single property is what makes the rest of the
  documentation usable.
- Wrong inherited claims stay visible as wrong instead of being laundered into the new
  material. The prior certificate fingerprints remain in the record marked `[unverified]`
  with the measured values beside them, rather than being deleted.
- Cost accepted: writing is slower, because a tag has to be earned. A sentence that
  would have been confident prose becomes a claim plus a citation or a downgrade.
- Cost accepted: the repository is English-only even though most of the source material
  is Chinese. Material that only exists in Chinese is cited, summarised and linked
  through the local archive rather than translated wholesale.
- Cross-references get cheaper: relative links plus `path:line` citations replace
  restatement, so a fact lives in one place and drifts in one place.

## Alternatives considered

- **Bilingual documents.** Rejected: two copies of every claim, drifting independently,
  with no rule for which one is authoritative. The Chinese source material is preserved
  in the local archive; the formal record is English.
- **No evidence tags, on the grounds that prose with citations is enough.** Rejected:
  the failure mode observed in the prior material is precisely a citation that does not
  support the claim it is attached to. An explicit grade forces the author to decide
  what was actually established.
- **Tags only in research documents, not in architecture or development.** Rejected:
  architecture documents carry the most numeric claims in the repository (file counts,
  class counts, version fields) and are exactly where an untagged figure goes unnoticed.
- **Allow `[verified]` for "the harness told me so".** Rejected: a tool's own output is
  evidence only when the tool was exercised on a real input; `--help` succeeding is not
  verification.
- **Translate the Chinese planning notes into `docs/`.** Rejected: they are superseded as
  conclusions, contain unredacted keys and personal paths, and their status (verified,
  guessed, overtaken) is not recoverable. Their conclusions were decided one at a time
  and are recorded where they belong.

## Sources

- `<local-archive>/_coord/SPEC.md` §4 (language and format), §5 (evidence grading), §6
  (truth discipline), §8 (secrets and placeholders) — the governance rules this record
  formalises.
- `../development/documentation-style.md` — the operational standard: citation form,
  headings, tables, code blocks, redaction.
- `../development/sensitive-data-policy.md` §4, §5 — key redaction and path placeholders.
- `../../AGENTS.md` §6, §7 — the grading and secrets obligations as stated to an agent.
- `../../archived/README.md` — the note that two certificate fingerprints quoted by the
  prior status report could not be reproduced and must not be reused.
- `../research/version-lineage.md` §2.1, §3.3, §7 — the identity matrix, what does not
  exist anywhere, and the record of superseded conclusions.
- `../../data/mappings/deobfuscation-rules.md`, `../../data/contracts/servant-beans.md` —
  the program identifiers this standard forbids renaming.
- `<local-archive>/_coord/SPEC.md` §10 — the prohibition on placeholder documents and on
  describing third-party material as original work.
