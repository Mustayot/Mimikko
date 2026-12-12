# Development documents

Engineering standards and procedures for this repository. Every document here
describes the repository as it is. Where a document and a script disagree about
behaviour, the script is right and the document is a defect.

## Index

| Document | One line |
|---|---|
| `environment-setup.md` | The exact toolchain — JDK, apktool, signer, platform-tools, Python, PowerShell — where each piece comes from, how to verify it, and which environment variables the tooling reads. |
| `build-guide.md` | The full build procedure: provision, stage the excluded inputs, rebuild, sign, verify; expected outputs, real sizes, and the recovery action for each failing precondition. |
| `testing-and-verification.md` | Every executable check that exists, what each one proves, and the acceptance sequence to run before a commit — plus the explicit list of what none of them proves. |
| `documentation-style.md` | The documentation standard: language, headings, evidence tags, the `## Sources` requirement, linking, citations, quoting in-app Chinese strings, redaction, table conventions. |
| `tool-conventions.md` | The contract every tool under `tools/` follows: CLI surface, path handling, dependency declaration, exit codes, idempotency, verification record, retirement. |
| `legacy-implementation-policy.md` | What `archived/` is, why it is frozen, what may change inside it, the rebuild-and-compare obligation, and why no further patched versions will be produced. |
| `known-limitations.md` | The open-issues table: what has not been proven, what it costs, and what would be needed to close each item. |
| `sensitive-data-policy.md` | The one secrets rule, the classes of material that may never enter Git, key redaction, path placeholders, the scrubbing procedure, the commit checklist. |
| `third-party-material.md` | Class-by-class verdicts on what belongs to somebody else, the reasoning behind each, and the measured result of the tracking policy. |
| `external-assets-and-dependencies.md` | The two kinds of external input — provisioned toolchain versus archive payload — with versions, hashes, sizes and the local-archive layout the tooling expects. |

## Decision records

Lasting choices are recorded in `docs/decisions/`, not in these documents. Read them
before you change repository structure, tracking policy or terminology.

| Record | Subject |
|---|---|
| `0001-record-architecture-decisions.md` | The decision-record process itself, and the template. |
| `0002-archived-is-the-frozen-legacy-baseline.md` | `archived` is the formal identifier; the "v19" name survives only as provenance; no further versions. |
| `0003-generated-decompiled-trees-stay-out-of-git.md` | The two 7,639-file Java trees are excluded; the map, the rules and a working generator are retained instead. |
| `0004-non-distributable-inputs-come-from-a-local-archive.md` | The character bundle, native libraries, framework file, APKs and toolchain jars come from an out-of-Git archive; the build fails loudly instead of producing a non-equivalent APK. |
| `0005-documentation-naming-and-evidence-standard.md` | English-only formal documentation, kebab-case owned names, frozen program identifiers, four evidence grades, the sources requirement. |
| `0006-native-libraries-are-excluded-from-version-control.md` | The ten `.so` files are third-party blobs, exactly recoverable from the baseline APK, therefore untracked. |

## Where to start

- New host, nothing installed: `environment-setup.md`, then `build-guide.md`.
- About to change something: `testing-and-verification.md` §5 for the acceptance
  sequence, and `../decisions/` for the constraint you might be breaking.
- About to write a document: `documentation-style.md`.
- About to write a tool: `tool-conventions.md`, then `../../tools/README.md` to check
  the tool does not already exist.
- About to touch `archived/decoded/`: `legacy-implementation-policy.md` §3 first.
- About to claim something works: `known-limitations.md`.

## Sources

- The ten documents listed above (this directory).
- `../decisions/` — the six decision records listed above.
- `../../tools/README.md` — tool inventory and the verification record referenced by
  `tool-conventions.md`.
- `../../tests/build/README.md` — test inventory and the counts quoted by
  `testing-and-verification.md`.
- `../../archived/README.md` — the frozen-tree facts `legacy-implementation-policy.md`
  is built on.
