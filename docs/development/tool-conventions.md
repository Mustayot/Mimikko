# Tool conventions

The contract every executable entry point under `tools/` and `tests/` follows. It is
what makes the toolset usable by someone who has never read the source: a documented
surface, no hidden state, no baked-in paths, and a verification record you can check.

Sixteen entry points survive this contract today, in five categories under `tools/`;
the three scripts under `tests/build/` follow the same contract and add the test-runner
conventions in `../../tests/build/README.md`. Counting both sets, the repository retains
nineteen entry points. The 228 one-shot scripts that accumulated during the
reverse-engineering phase were triaged and relocated out of the repository.
`../../tools/README.md` is the authoritative inventory; this document is the rulebook.

## 1. Placement and naming

| Category | Directory | Qualifies because |
|---|---|---|
| Build chain | `tools/build/` | Produces or signs an APK |
| Analysis | `tools/analysis/` | Reads APK, DEX or smali offline; no device, no network |
| Device | `tools/device/` | Needs `adb` and a connected device |
| Assets | `tools/assets/` | Handles an asset format, the encrypted pack, or the Live2D viewer |
| Verification | `tools/verification/` | Compares, scans or gates acceptance |
| Tests | `tests/build/` | Guards the tree or a verification script |

- File names are lowercase kebab-case with `.py` or `.ps1`: `apk-diff.py`,
  `repo-hygiene.py`. Verb-first where it reads better.
- One tool, one job, one file. If a second job is genuinely needed, add a subcommand.
- Before writing a new file, check the inventory. If an existing tool can grow a
  subcommand, do that. Duplicates are how the directory reached 229 files once.

## 2. CLI surface

**Python.** `argparse`, with subcommands when the tool has more than one purpose.
A module docstring at the top that states, in this order: purpose, the subcommands (if
any), usage examples, a `Requires:` line naming the dependency and versions, and the
exit codes. `--help` must work and must show all of it.

```python
#!/usr/bin/env python3
"""One-line purpose.

What it does, and what question it answers.

Usage:
    python apk-diff.py a.apk b.apk
    python apk-diff.py a.apk b.apk --json

Requires: Python 3.9+ (standard library only).

Exit codes: 0 equivalent, 1 differences found, 2 bad input.
"""
```

**PowerShell.** A `param()` block with `[CmdletBinding()]`, comment-based help
(`.SYNOPSIS`, `.DESCRIPTION`, `.PARAMETER`, `.OUTPUTS`, `.EXAMPLE`), and a `-Help`
path that works. `Set-StrictMode -Version Latest` and
`$ErrorActionPreference = 'Stop'` at the top. Mandatory parameters are marked
`Mandatory = $true`; everything else has a derived default.

Both editions: every switch and parameter is documented, and no parameter exists only
for internal use.

## 3. Paths

- **Paths come from arguments or from a root derived at runtime.** Never hardcoded.
- **No drive letters. No absolute user-profile paths. No personal account names.**
  Not in code, not in a default value, not in a comment, not in an example.
- Repository-relative roots are derived from the script's own location
  (`Path(__file__).resolve().parents[1]` in Python, `$PSScriptRoot` in PowerShell), so
  a tool works from any working directory.
- External roots are an explicit argument with an environment-variable fallback, in
  this order: argument, environment variable, documented default. The one used for
  archive material is `MIMIKKO_LOCAL_ARCHIVE`, defaulting to the sibling directory
  `Mimikko-local`.
- A tool that reads the local archive prints the resolved path in its summary, so a
  stale default is visible rather than mysterious.
- Output paths are arguments too, and a defaulted output path is inside a git-ignored
  location (`tools/build/.cache/`, or a caller-supplied directory). A tool never
  writes into the frozen tree.

## 4. Dependencies

- Standard library first. A third-party package is accepted only when it replaces
  hundreds of lines — `androguard` for DEX structure, `cryptography` for decryption.
- Dependencies are declared in three places, and all three must agree: the
  `Requires:` line in the docstring, the dependency column of the
  `../../tools/README.md` inventory row, and the actual import.
- Nothing else may be assumed installed. A missing optional dependency produces a
  one-line message with an install hint and a non-zero exit, never a traceback.
- No tool downloads anything at run time. Fetching is the provisioner's job.

## 5. Errors and exit codes

The codes are uniform across the toolset:

| Code | Meaning |
|---|---|
| `0` | Success. For a comparison tool, "the inputs are equivalent"; for a scanner, "no error-level finding" |
| `1` | Runtime failure, or findings that should stop a pipeline (differences found, policy violation, a test assertion failed) |
| `2` | Bad input: wrong arguments, a missing or unreadable file, an unusable tree |

- A failure message goes to stderr, starts with `error: `, states what was expected
  and what was found, and names the next action. It does not print a stack trace.
- Partial success is reported as failure. A tool that processed 9 of 10 inputs exits
  non-zero and says which one it lost.
- Tools that emit a summary emit `key=value` lines (PowerShell) or a single JSON
  object with `--json` (either language), because other scripts and documents quote
  those keys.
- No tool prompts interactively. Anything interactive is a parameter.

## 6. Idempotency and side effects

- **Read-only by default.** A tool that inspects never modifies its input, and never
  writes into the frozen tree.
- **A writing tool is idempotent.** Re-running produces no new writes or byte-identical
  output. `servant-pack.py extract` wrote 731 files and then 0 on the re-run; that is
  the standard, not an accident.
- Destructive or replacing operations require an explicit `--force` (or a documented
  switch), and the tool reports what it replaced.
- No tool leaves temporary files behind. Scratch output goes to a derived temp path or
  a caller-supplied output directory, and is cleaned up on failure as well as on
  success.

## 7. Language and comments

- English only: code, comments, docstrings, help text, messages, commit-visible
  strings. Chinese appears only when quoting an in-app string or a Chinese file name,
  in backticks, with an English gloss.
- Comments explain *why*, not *what*. A comment that restates the next line is
  deleted. A comment that records a trap — why `--force-all` is mandatory, why a
  native-tool stderr stream has to be redirected in Windows PowerShell — is required.
- No commented-out code. Delete it; the diff is the history.
- Identifiers in code keep the shipped spelling when they refer to program
  identifiers (`NicekNames`, `launcher_info_assistent`). Our own variables are normal
  English.

## 8. Secrets

- No credential, token, keystore, key or password in any file under `tools/` or
  `tests/`, including test fixtures and "example" values.
- A tool that needs a secret reads it from an environment variable or an argument,
  and fails with a clear message when it is absent. It never ships a default.
- A tool that handles a password redacts it in every message, in the machine-readable
  summary and in any echoed command line.
- Key material discussed in a docstring follows the redaction rule in
  `documentation-style.md` §8.

## 9. Recording verification status

The inventory row in `../../tools/README.md` carries a **Verification** column, and
that column is the only place a tool's status is recorded. It is not kept here,
because two copies drift.

Each cell states what was actually executed and against which input, for example
`[verified] on archived.apk: 2393 entries`, or `[unverified] against a real device —
none attached`. The allowed grades are the four from `documentation-style.md` §3.

Rules:

- A tool is `[unverified]` until a smoke test has run. `--help` alone does not count
  as verification; one real input and one failure path do.
- Mixed status is normal and must be stated, not averaged: `adb-probe.py` is
  `[verified]` against a stub `adb` and `[unverified]` against a device.
- Promoting a row to `[verified]` requires recording the command and the observed
  result in the same commit.
- When a tool's behaviour changes, its recorded result is re-measured, not carried
  over. A verification note that has outlived a behaviour change is false.
- A tool that is not in the inventory does not exist, whatever directory it is in.

## 10. Adding a tool

1. Confirm no existing tool can absorb the job.
2. Create the file in the right category, write the docstring first (purpose,
   `Requires:`, usage, exit codes), then the argument surface, then the logic.
3. Smoke-test three paths: `--help`, one real input that exists in this workspace, and
   one failure path.
4. Add the inventory row with its category, purpose, dependencies and verification
   result.
5. If the tool produces a stored artefact under `data/`, the tool must be able to
   regenerate it byte-identically, and the document that describes the artefact must
   say so. `deobfuscation-map.py map` reproduces
   `data/mappings/class-name-map.json` exactly, and `verify` re-checks it; that is the
   pattern.

## 11. Retiring a tool

Nothing is ever deleted. A tool that is superseded is relocated to the local archive
and its reason is recorded.

1. Decide the disposition, using the same vocabulary the last triage used:
   `KEEP-AS-TOOL`, `MERGE-INTO` (name the target tool), `HISTORICAL-ONLY`,
   `OBSOLETE`, `GENERATED`.
2. For anything other than `KEEP-AS-TOOL`, move the file to
   `<local-archive>/historical/tools/`. It stays a complete fallback copy; the
   repository loses a file, the project loses nothing.
3. Remove its row from `../../tools/README.md` and, if it was cited by a document,
   replace the citation with a statement that the script is archive material plus the
   reason it was retired. Do not leave a link to a path that no longer exists.
4. If the tool encoded knowledge worth keeping, that knowledge is rewritten into the
   retained tool or into a document before the file moves. Example: the retired
   `build1.py` hardcoded an absolute workspace root, but its one permanent lesson —
   `--force-all` is mandatory, because stale dex reuse produced `VerifyError` builds —
   is now the default in `rebuild.ps1`.
5. Record the retirement in the commit message with the disposition and the reason.
   The triage table for the 228 relocated scripts lives in the governance record under
   `<local-archive>/_coord/`, not in the repository.

## Sources

- `tools/README.md` — the inventory, the ten-point conventions this document expands,
  the verification record, the "adding a tool" procedure, and the triage vocabulary
  for removed scripts.
- `tools/verification/repo-hygiene.py` lines 1–30 — the docstring form and exit codes
  used as the reference example in §2 and §5.
- `tools/verification/apk-diff.py` lines 1–30 — `--ignore`, `--json`, exit-code
  convention.
- `tools/analysis/deobfuscation-map.py` lines 1–40 and its `map`/`verify`/`shadow`
  subcommand surface — the multi-purpose-tool pattern in §2 and the regeneration
  contract in §10.
- `tools/build/rebuild.ps1` lines 1–91 — the PowerShell comment-based help form, and
  the `key=value` output convention.
- `tools/build/sign-apk.ps1` lines 1–27 — credential handling rules in §8.
- `tools/build/provision-toolchain.ps1` lines 40–74 — argument-plus-environment
  resolution order in §3.
- `archived/README.md` "Retired scripts" — the disposition vocabulary and the worked
  example of knowledge that was carried forward before a script was retired.
- `.gitignore` lines 211–218, 94–97 — the ignored output and cache locations a
  defaulted output path may use.
- `<local-archive>/_coord/SPEC.md` §7 — the code style and verification requirements
  this document implements.
