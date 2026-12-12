# 0003. Generated decompiled trees stay out of Git

- Status: Accepted; superseded in part by `0009-track-the-build-inputs-in-the-private-remote.md` (one of the two trees is now tracked at `reference/source/`; the jadx tree still stays out)
- Date: 2026-12-12

## Context

Two parallel Java renderings of the archived APK exist, and both are generated
artefacts rather than source code `[verified]` (`../research/deobfuscation.md` §1, §2):

| Tree | Content | Files | Bytes |
|---|---|---|---|
| jadx output | `def/**` plus the untouched third-party packages | 7,639 | 47,068,995 |
| "shadow" tree | the same tree with `def/` class names recovered, each `def/` file carrying a banner | 7,639 | 48,823,135 |

Neither is compilable. Resource identifiers are hard-coded integers, control flow is
unstructured, bodies are placeholders, and there is no build metadata
(`../research/modernization-feasibility.md` §3). Neither was written by a human, and
neither is in version control history.

They are nevertheless the most useful reading surface the project has, and dropping
them without a replacement would have thrown away the de-obfuscation result. That
result is not the tree: it is the **name mapping**, recovered from the `.source`
attributes ProGuard left behind — 4,219 obfuscated classes, 3,645 names recovered
(86.39 %) `[verified]`.

Three independent reasons make committing the trees wrong: 12 % of the workspace for
zero hand-written content; every future tooling change would produce a 7,639-file diff
that destroys reviewability of the files that *are* hand-written; and they are a
mechanical transformation of a proprietary third-party application into a form much
closer to its original source than smali is.

## Decision

1. **Both Java trees are excluded from version control.** They live in the local
   archive under `decompiled/` and `deobfuscated/`, and `.gitignore` keeps them out if a
   copy wanders into the tree.
2. **What is retained instead:**
   - `../../data/mappings/class-name-map.json` — 3,645 recovered names, each with dex,
     smali path, descriptor and provenance, every one resolving to a file that stays in
     the repository;
   - `../../data/mappings/class-name-index.md` — the same data as tables, plus the 574
     unrecovered classes and why each failed;
   - `../../data/mappings/keyword-index.md` — in-app text to string resource to id to
     code file, plus endpoint fragments and preference keys per class;
   - `../../data/mappings/deobfuscation-rules.md` — rules G1/G2/G3 and the two
     text-rewrite rules, so the tree is reproducible rather than merely described;
   - a **working generator**, `../../tools/analysis/deobfuscation-map.py`, with `map`,
     `verify` and `shadow` subcommands.
3. **The map is the deliverable and must stay reproducible.** `map` regenerates
   `class-name-map.json` exactly; `verify` re-reads every `.source` in the tree and
   reports PASS with 0 problems. Both were run in this pass `[verified]`.
4. **The shadow tree is regenerable on demand and disposable.** Anyone who needs
   readable Java rebuilds it locally, uses it, and throws it away.

## How to regenerate

```bash
# 1. jadx over the frozen tree. Pin jadx 1.5.1; the output depends on the version.
#    Do NOT use --deobf: it hangs on this APK.
jadx --output-dir <local-archive>/decompiled archived/decoded

# 2. Regenerate and re-verify the class-name artefacts from the frozen tree.
python tools/analysis/deobfuscation-map.py map \
    --decoded archived/decoded \
    --out-json data/mappings/class-name-map.json
python tools/analysis/deobfuscation-map.py verify \
    --decoded archived/decoded --map data/mappings/class-name-map.json

# 3. Optional: rebuild the shadow tree from a jadx tree. It is complete (7,639 files)
#    but its plain-name tie-break differs from the legacy tree for about 75 classes;
#    see docs/development/known-limitations.md item 6.
python tools/analysis/deobfuscation-map.py shadow \
    --decompiled <local-archive>/decompiled \
    --map data/mappings/class-name-map.json \
    --out <local-archive>/deobfuscated-new
```

Two traps on that path. The jadx tree contains `def/aux.java`, and `aux` is a reserved
DOS device name, so Win32 path APIs report "does not exist" for a file that is present;
use .NET IO or Python. And any join between a class and its file must go through the
`.class` descriptor, never the file stem — the tracked tree stores that class as
`aux#.smali` (`../research/deobfuscation.md` §8).

## Consequences

- The repository stays reviewable and roughly 90 MB smaller than it would otherwise be.
- Every checkable fact survives: the name mapping, its provenance and the rules that
  produce it are all in text, and the map is verifiable against the tree in one command.
- Cost accepted: cross-reference *readability* is lost. Reading `ThemeType$a` in a
  signature requires the lookup or a local regeneration, where the shadow tree would
  have shown it directly. That is the price, and it is paid only by readers who need it.
- Cost accepted: regeneration is version-dependent. A tree produced by a different jadx
  version is not bit-identical, so a diff against an old copy proves nothing about the
  code — it proves something about jadx.
- The generator has to keep working. A change to the mapping rules without regenerating
  and re-verifying the stored map breaks the one artefact that replaced the trees.

## Alternatives considered

- **Commit the shadow tree only.** Rejected: 46.6 MB, 7,639 generated files, and the
  same three objections — size, diff noise, distribution surface — apply to it alone.
- **Commit a compressed archive of both trees.** Rejected: `.zip` is barred by the
  binary policy, and the content is still generated third-party code; compressing it
  changes nothing about the objections.
- **Keep only the map, drop the rules and the generator.** Rejected: the map would then
  be an unreproducible assertion. The rules are what make it verifiable, and `verify`
  is what proves it still describes the tree.
- **Keep only the trees, drop the map.** Rejected: it retains the largest artefact and
  loses the cheapest one, and every name lookup becomes a full-tree grep.
- **Ask jadx to deobfuscate directly (`--deobf`).** Rejected twice over: it hangs on
  this APK, and the names it would produce are guesses, whereas `.source` is a fact the
  compiler wrote and the obfuscator did not touch.

## Sources

- `../research/deobfuscation.md` §1, §2, §3, §4, §5, §6, §8, §9 — the two trees, their
  relation, the three reasons for exclusion, what is retained, regeneration, the
  recovery rate, and the `aux` constraint.
- `../research/modernization-feasibility.md` §3 — why neither tree compiles.
- `../../data/mappings/README.md`, `class-name-index.md`, `keyword-index.md`,
  `deobfuscation-rules.md` — the retained artefacts and their schema.
- `../../tools/analysis/deobfuscation-map.py` lines 1–46, and the `map`/`verify`/`shadow`
  argument surfaces — the generator and its contract.
- `../../tools/verification/repo-hygiene.py` — the reserved-name and forbidden-type
  checks that catch a reintroduced tree.
- `.gitignore` lines 50–54, 151, 163–173 — the exclusion rules for the trees, archives
  and Live2D artefacts.
- `../development/known-limitations.md` item 6 — the two shadow-tree edge cases and the
  ~75-class tie-break divergence.
- `<local-archive>/_coord/SPEC.md` §3, §10 — where the generated trees belong, and the
  prohibition on copying decompiled Java into the repository.
