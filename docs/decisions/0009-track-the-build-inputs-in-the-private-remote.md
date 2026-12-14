# 0009. The build inputs and one reference Java tree are tracked in the working remote

- Status: Accepted
- Date: 2026-12-12
- Amendment: 2026-12-13 — maintainer authorizes the existing public repository and publicly obtainable reference inputs for restoration research; historical verification below is unchanged.
- Supersedes in part: `0003-generated-decompiled-trees-stay-out-of-git.md`,
  `0004-non-distributable-inputs-come-from-a-local-archive.md`,
  `0006-native-libraries-are-excluded-from-version-control.md`

## Context

Decisions 0003, 0004 and 0006 were written for a repository that had no remote and
exactly one reader: a process running on the machine that already held the local
archive. Under those conditions excluding the vendor payload was correct — the
archive was one directory away, the exclusions kept the tree diffable, and nothing
was lost.

That premise no longer holds. The repository is now the primary working copy for
remote readers: ChatGPT Chat, Codex and other agents that can read the GitHub
contents API and nothing else on this machine `[verified]` (the working copy has a
`main` branch and a private remote; see "Verification" below). For those readers the
old policy produced three concrete failures:

1. **Nothing builds.** `archived/decoded/assets/servants/*.zip` (49,705,224 B) and
   the ten native libraries (2,610,580 B) were outside Git, so a clone could not
   even start `rebuild.ps1`, let alone compare against a baseline.
2. **Nothing can be compared.** `verify-build.ps1` needs the reference baseline APK
   (77,954,996 B). Without it the acceptance gate that this project's entire
   "entry-equivalent, never file-identical" claim rests on cannot be run remotely.
3. **Reading the program as Java was impossible.** Both generated trees lived in the
   archive. A reader with smali only, 16,160 files of it, cannot get an overview of
   the business layer, and the de-obfuscation result is far more useful next to the
   code it describes than in a mapping file alone.

This ADR originally addressed private storage. The maintainer now authorizes the existing public remote and the use of publicly obtainable APKs and assets for research, comparison and lawful restoration. Public availability is not a third-party licence or a grant of redistribution rights. The tracking decision is separate from the right to distribute a component.

## Decision

1. **The character bundle is tracked** at
   `archived/decoded/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip`,
   SHA-256 `38c4f3a3…f60a80` `[verified]`.
2. **The ten native libraries are tracked** at `archived/decoded/lib/`, two ABIs,
   2,610,580 B total `[verified]`. They are unchanged bytes; the ELF32 assertions in
   `../../tests/build/Test-ArchivedDecoded.ps1` now check tracked files instead of
   staged ones.
3. **The reference baseline APK is tracked** at `baseline/archived.apk`,
   77,954,996 B, SHA-256 `a71335e7…756207` `[verified]`, with its provenance,
   hashes and use in `../../baseline/README.md`.
4. **The two official vendor samples are tracked** at `upstream/official-2.7.6.apk`
   and `upstream/official-launcher-1.0.1-962.apk`, because cross-version comparison
   and the negative control of the comparator depend on them and neither can be
   recomputed (`../../upstream/README.md`).
5. **The apktool framework cache is tracked** at `dependencies/framework/1.apk`
   (4,233,851 B), so that a host without the archive can decode and build offline
   (`../../dependencies/README.md`). It is regenerable from the baseline APK, which
   is now itself in the repository, so this is a convenience, not an input of
   record.
6. **One generated Java tree is tracked** at `reference/source/` — the re-named
   ("deobfuscated") tree, 7,639 files, 47,825,343 B — together with
   `reference/source-index.tsv`, which maps every file back to its smali class, and
   `reference/annotated/`, the 142-file curated subset that carries the semantic
   banner, the descriptor and the member symbols for the classes the project has
   actually studied (`../../reference/README.md`). The jadx tree is **not** tracked:
   it is the same 7,639 classes without recovered names, and the incremental value
   over the re-named tree is the obfuscated identifiers, which
   `../../data/mappings/class-name-map.json` already carries with its smali paths.
7. **Everything else stays excluded**, unchanged and for the original reasons:
   signing material, toolchain jars, the APKs of the v01–v18 patch lineage, the
   single-file rebuilt APK copy, build outputs, caches, device evidence, and the
   absolute personal paths that the archived trees used to carry.
8. **The following conditions are part of the decision, not commentary.** If any of
   them stops holding, this ADR must be reopened before the next push:

   - The existing public remote is an authorized project configuration; its visibility is not a reason to stop restoration work or reject a PR.
   - Publicly obtainable original inputs may be examined, compared and used for lawful local recovery and validation without repeated maintainer approval. Prefer exact original material over substitutes. Keep missing rights or unavailable inputs scoped to the affected integration or distribution, not unrelated implementation.
   - Preserve third-party notices, provenance and applicable terms. Public availability alone does not authorize new redistribution of vendor material. Use lawful source retrieval or local inputs where needed; independently distributable artifacts are not prohibited merely because the project is a reconstruction.
   - Protect actual credentials, signing secrets and private operator evidence. Keep duplicate payload exclusions and frozen-reference integrity intact.

## Consequences

- **The remote reader can do everything the local machine can**, except sign and
  run on hardware: read the program as Java, rebuild, compare against the baseline,
  run every structural test, and continue source recovery. That was the goal.
- **The repository grows from 139.86 MiB to about 253 MiB of tracked payload**
  `[verified]` by `git ls-files` after the change, and the loose objects in `.git`
  grow with it. This is accepted: the alternative was a repository that cannot
  answer a question about its own program without a machine nobody else has.
- **`repo-hygiene.py` grows a `tracked-by-design` severity.** The seven findings
  that used to be errors (four forbidden types, three oversized files) are now
  reported with the reason and do not gate. Nothing else about the check weakens:
  a new `.apk` outside `baseline/`, `upstream/`, `dependencies/framework/` and the
  servants bundle is still an error, and files inside `reference/` are reported as
  `vendored` like the frozen smali tree, because both carry the vendor's own
  literals.
- **`reference/source/` is not source code and must never be mistaken for it.**
  It is jadx output with recovered names: not buildable, not compilable, resource
  ids hard-coded, control flow unstructured
  (`../research/modernization-feasibility.md` §3). `reference/README.md` says so in
  the first paragraph, and the generated files carry the vendor's own constants,
  including its asset key literals — the same single documented circumstance as the
  smali, redacted nowhere and quoted nowhere.
- **The `.gitignore` now ends with negations.** Git resolves ignore rules
  last-match-wins, so section 8 is at the end of the file and must stay there.
- **The `aux` trap reappears in a fourth place.** `reference/source/def/aux_.java`
  is the tracked spelling of the re-named tree's `def/aux.java`; the underscore is a
  filename compatibility measure only, the class is still `def/aux` and the mapping
  is in `source-index.tsv` and `class-name-map.json` (`../../AGENTS.md` §11).
- **The local archive remains the input of record for anything that will ever need
  to be regenerated**, and the documented recovery commands stay valid; they are now
  a redundancy check rather than the only path.

## Alternatives considered

- **Keep the exclusions and document an out-of-band archive URL.** Rejected: there
  is no such URL, the material is not redistributable, and a private repository plus
  a private file host is the same exposure with one more secret to lose.
- **Track the baseline APK only, derive `lib/` and the bundle from it at build
  time.** Rejected for `lib/`: the extraction is exact and cheap, but it makes the
  build depend on a Python one-liner and turns a 2.5 MB directory into a step that
  can silently produce a nine-file tree. Accepted in principle for the framework
  cache, which is why that one is described as a convenience above.
- **Track both Java trees.** Rejected: 7,639 files of incremental value — the
  obfuscated identifiers — for another ~45 MB, and it would make every future
  tooling change produce two 7,639-file diffs instead of one.
- **Track the curated 142-file annotated subset only.** Rejected: it covers 143
  classes out of 7,639 and the task a remote reader is given is precisely to read
  the ones nobody has studied yet.
- **Store the APKs and the bundle in Git LFS.** Rejected for the archives: a pointer
  file is not readable by the GitHub contents API, so it would fail the only
  requirement that matters here. The APKs are 74 MB and 76 MB, under the 100 MB
  per-file limit, so no LFS is needed for them either.
- **Move the payload to a private Release and link it from the README.** Rejected:
  releases are a distribution channel and this material is not distributed; a
  release asset is also invisible to a reader that only has the repository
  contents.

## Verification

- Every size and hash in this ADR was measured on this host on 2026-12-12 with
  `Get-FileHash` and `Get-Item`, and every one matches the value pinned in
  `../development/external-assets-and-dependencies.md` §3 `[verified]`.
- `python tools/verification/repo-hygiene.py` → exit 0, 0 errors, 0 warnings,
  906 vendored, 7 tracked-by-design, 26,599 files scanned `[verified]`.
- `powershell -File tests/build/run-all.ps1` → exit 0, both suites PASS, with the
  bundle and the libraries now present in the tree rather than staged `[verified]`.
- The remote is private and holds this tree: the repository state is recorded in
  `../../README.md` §"State of the build and verification" `[verified]`.

## Sources

- `0003-generated-decompiled-trees-stay-out-of-git.md`,
  `0004-non-distributable-inputs-come-from-a-local-archive.md`,
  `0006-native-libraries-are-excluded-from-version-control.md` — the decisions this
  one reverses in part, and the arguments that still hold for everything else.
- `../development/external-assets-and-dependencies.md` §3, §5, §6 — the payload
  table with sizes and SHA-256 values, the archive layout, and the restore
  procedures.
- `../development/third-party-material.md` §5 — the per-class verdicts and the
  count that the new tracking policy changes.
- `../../archived/README.md` — what the frozen tree is, its lineage and its
  invariants.
- `../../reference/README.md`, `../../baseline/README.md`, `../../upstream/README.md`,
  `../../dependencies/README.md` — what each newly tracked directory is for.
- `../../.gitignore` section 8 — the negations that implement this decision.
- `../../tools/verification/repo-hygiene.py` — `TRACKED_BY_DESIGN` and
  `VENDORED_PREFIXES`, the two non-gating severity classes.
- `../../tests/build/Test-ArchivedDecoded.ps1` — the assertions that now see the
  bundle and the libraries as tracked files.
