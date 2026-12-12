# Documentation style

The standard for every Markdown file this project authors. It exists because the
repository's value is that its claims can be checked: a document that is not
evidenced, or that reads before it can be verified, is worse than no document.

This standard is normative for `docs/**`, the root policy files, `data/**/README.md`
and the comment blocks in `tools/` and `tests/`.

## 1. Language

English is authoritative for active engineering prose, issues, PRs, commits, code comments and handoffs. Direct maintainer communication may use their preferred language.

Two exceptions, both narrow:

1. An in-app UI string, a character voice line, or a Chinese file name cited as
   evidence. Put it in backticks and give an English gloss in the same sentence:
   ``the label `下载中` ("downloading") is bound…``
2. A quotation from a third-party artefact (a manifest value, a resource name) where
   translating it would make the claim unverifiable.

Never translate a program identifier. `launcher_info_assistent` is the shipped
package name even though it is misspelled; `fetaure_note` is the shipped module name.
Correcting either in prose makes the document wrong.

## 2. File and heading discipline

- File names are lowercase kebab-case: `build-guide.md`, `known-limitations.md`,
  `apk-diff.py`, `repo-hygiene.py`. Exceptions are the four fixed root names
  (`README.md`, `AGENTS.md`, `CONTRIBUTING.md`, `SECURITY.md`), `THIRD_PARTY_NOTICES.md`,
  and names that third-party tooling requires (`AndroidManifest.xml`, `apktool.yml`,
  `notices` files inside vendored code).
- One `#` H1 per file, and it is the title: a noun phrase, no trailing punctuation,
  no version number in it.
- Sections are `##`. Subsections are `###`. Never skip a level, and never use `####`
  in a repository document — if you need a fourth level, the document is doing too
  much.
- A section is either filled or absent. No `TBD`, no "coming soon", no empty heading,
  no bullet that says "to be documented".
- Do not number the H1. Numbered `##` sections (`## 3. Commands`) are used in the
  longer procedural documents because other documents cite them by number; use them
  only when something else links to a specific section.
- UTF-8, LF line endings, no BOM, one trailing newline.
- No emoji. No badges. No marketing adjectives. No first person.

## 3. Evidence tags

Material empirical or reconstructed technical claims carry an evidence grade at the claim, table column or clearly scoped evidence section. Normative instructions do not require evidence tags:

| Tag | Means | How you earn it |
|---|---|---|
| `[verified]` | Observed, by you or by a recorded run you can name | A reproducible command, or a `file:line` you re-read this pass |
| `[reported]` | Recorded in existing project material, not re-verified by you | Cite the material. Do not upgrade it later without doing the work |
| `[inferred]` | Reasoned from code structure or from the shape of the data | No direct observation. Say what the reasoning rests on |
| `[unverified]` | Asserted somewhere, but contradicted, untested or untestable here | Say what is missing |

Rules that are actually enforced in review:

- Facts, not sentences, carry the tag. A scoped grade must not hide mixed evidence strengths.
- A tag on a table column header covers every cell in that column.
- Never promote `[reported]` to `[verified]` without doing the work yourself.
- Two sources disagreeing: resolve it if you can prove which is right, otherwise
  present both and mark the conflict `[unverified]`. Never average them, never pick
  the friendlier one.
- Do not tag the obvious. "The file is a Markdown file" needs no tag; "the file has
  2,353 resource entries" does.

## 4. Every document ends with `## Sources`

`## Sources` is the last section, always, and it is never empty. It lists the
repository-relative or workspace-relative paths, with line ranges where they matter,
that the content came from — including the ones you used to check a claim and then
did not quote.

```markdown
## Sources

- `archived/decoded/apktool.yml` — `sdkInfo`, `versionInfo`, `usesFramework.ids`.
- `docs/architecture/overview.md` §1.2 — the scale table this document cites.
- `tools/build/rebuild.ps1` lines 233–303 — input staging and its refusal messages.
- `<local-archive>/_inventory/report-mimikko.txt` — the inventory this pass was
  measured from.
```

Rules:

- Cite what you read, not what you think exists. A source you did not open is a
  fabrication.
- Prefer paths that resolve inside this repository. Excluded material is cited with
  the `<local-archive>/` prefix, in backticks, and is never given as a link.
- Line ranges use `lines 12–40` in a list item and `file:12` inline (§5).

## 5. Citing a `file:line`

Inline, in backticks, path first, line last, no parentheses around the path:

```text
`archived/decoded/AndroidManifest.xml:45` declares `sharedUserId`.
`archived/decoded/smali_classes3/def/ath.smali:9` defines the key constant
(value withheld).
```

- A range is written `path:73-110` or, in a Sources list, `lines 73–110`.
- Cite the narrowest range that carries the claim. A whole-file citation means "I did
  not read it".
- Line numbers refer to the file as it is in the tree right now. If a file changed,
  re-check the number rather than trusting the previous citation.
- Never cite a path that does not resolve. The tracked generated view is `reference/source/`; the earlier `reference/decompiled/` and `reference/deobfuscated/` paths are historical. ADR 0009 controls current tracking.

## 6. Links

Relative paths only. No absolute URLs to this repository, no `file://`, no drive
letters, no links into the local archive.

```markdown
See `../research/version-lineage.md` §2.1 for the identity matrix.
See `../../tools/README.md` for the tool inventory.
```

- Link instead of restating. If a fact already lives in another document, cite it by
  link plus section number; do not copy the table.
- Link text is the path or a short noun phrase, never "click here".
- Check that the link resolves from the file you are writing, not from the repository
  root.
- A link to a document that does not exist yet is a defect. Write the document, or
  describe the topic in prose without a link.

## 7. Quoting in-app Chinese strings

- Backticks, then a gloss: ``the assistant card title `我的兽耳` ("my Mimikko")``.
- Keep the original characters. Do not transliterate, do not "clean up" spacing.
- If the string is load-bearing for a wire contract or a resource lookup, also give
  the resource id or the code path that resolves it.
- Never quote a string that carries personal data, a device identifier or a
  credential. Redact first (§8).

## 8. Redaction of key material

Any key, token or secret discussed in a document or referenced by a tool is reduced
to its first six characters followed by `…`, with the note `(full key withheld)`:

```text
Asset key (AES, ECB/PKCS5Padding, 16-byte ASCII): mikkou…  (full key withheld)
Source: `archived/decoded/smali/com/mimikko/common/utils/a.smali` field `bIS`.
```

- Keep the algorithm, mode, IV, padding, byte length and derivation path. Those are
  the research result; the literal is not.
- Name the file and line where the constant lives, so a reader can verify without the
  value being in the repository.
- Never write a full key literal in a `.md`, `.json`, `.py`, `.ps1` or test fixture,
  including in a "does my key match" test. A tool that needs a key reads it from an
  environment variable and fails clearly when it is absent.
- The one place a literal legitimately appears is inside the frozen smali, because it
  is the vendor's own compiled constant and deleting it would falsify the archived
  record. That is documented, not licensed for reuse.

Full policy, including what may never be committed at all:
`sensitive-data-policy.md`.

## 9. Paths and placeholders

- Use repository-relative paths in prose and commands: `tools/build/rebuild.ps1`.
- Absolute paths appear only as historical evidence, and only as placeholders:
  `<workspace>`, `<repo>`, `<local-archive>`, `<apk-dir>`, `<python>`, `<user-dir>`,
  `<device>`.
- A command that begins with a drive letter or a user-profile root is a defect. If a
  command must run somewhere else, pass the location as a variable the reader sets.
- Windows command examples use backslash paths; cross-platform examples use forward
  slashes inside a fenced `bash` block. Never mix the two in one block.

## 10. Code blocks

- Always fence with a language tag: `powershell`, `bash`, `python`, `json`, `text`,
  `markdown`.
- A block is executable or it is illustrative. If it is illustrative, say so in the
  sentence before it.
- Placeholders inside a block are angle-bracketed: `-JavaHome '<jdk-17-home>'`.
- Do not put a password, token or key in a block, not even a fake-looking one. Use
  `'<secret>'`.
- Comment a block when the command is not obvious, not when it is.

## 11. Tables

- One table answers one question. If you need a second question, write a second
  table with its own header.
- Always a header row, always aligned pipes, no trailing spaces.
- Put the identifying column first and the measured value second; put the evidence
  column last.
- Keep cells to a phrase. A cell that needs two sentences is a paragraph that has not
  been written yet.
- Use `—` for "not applicable" and `(none)` for "measured, and the answer is zero".
  Never leave a cell blank.
- Quote identifiers in backticks inside cells; do not quote prose.
- A table with one row is a sentence. Convert it.

## 12. Length and structure

- Lead with the answer. The first paragraph of a document says what the document
  establishes, not what it will discuss.
- One idea per section. If a section needs two H3 groups and a table, it is probably
  two documents.
- Cut restatement. The most common defect in this repository's history is a second
  document that paraphrases a first one and drifts out of date. Link.
- Put the honest limitation next to the claim it limits. A limitations section at the
  end of a document is a summary, not a place where caveats are parked.

## 13. Finished means all of these

- [ ] English only; quoted Chinese in backticks with a gloss.
- [ ] One H1; no skipped heading levels; no empty section.
- [ ] Every non-trivial claim tagged; no invented number, path, class, method,
      endpoint or version.
- [ ] Every `[verified]` tag backed by a command you ran or a `file:line` you re-read.
- [ ] Relative links only, and each one resolves.
- [ ] No absolute personal path; placeholders only.
- [ ] No key literal, token, keystore, device serial or personal name.
- [ ] `## Sources` present, non-empty, and listing material you actually opened.
- [ ] UTF-8, LF, no BOM, one trailing newline.

## Sources

- `<local-archive>/_coord/SPEC.md` §4 (language and format), §5 (evidence grading),
  §6 (truth discipline), §8 (secrets and placeholders), §10 (prohibitions).
- `docs/development/sensitive-data-policy.md` §4, §5 — the redaction rule and the
  placeholder table this document restates in §8 and §9.
- `docs/development/third-party-material.md` — the material that must be cited
  through the local archive rather than linked.
- `docs/architecture/overview.md` — the in-house precedent for evidence tags on table
  columns, section numbering and `## Sources` form.
- `docs/research/deobfuscation.md` §8 — the `aux` reserved-name case, the clearest
  example of why program identifiers must never be "corrected" in prose.
- `AGENTS.md` §6 — the grading obligation stated for agents.
- `CONTRIBUTING.md` — the contributor-facing summarised checklist that points here.
