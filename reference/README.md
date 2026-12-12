# `reference/` — Java readings of the archived build

This directory holds **generated readings of third-party code, not source code**.
Nothing here compiles, nothing here was written by this project, and nothing here is
licensed to you. Its purpose is narrow and stated: let a reader who has this
repository and no other machine follow the business logic of the archived build in
Java instead of in 16,160 smali files.

Three things follow from that sentence and they are not negotiable:

1. **It is not buildable.** Resource identifiers are hard-coded integers, control
   flow is unstructured, bodies are placeholders. There is no Gradle project, no
   `R.java` that resolves, and no way to compile this tree
   (`../docs/research/modernization-feasibility.md` §3). The buildable artefact is
   `../archived/decoded/`, an apktool project, and it is the only one.
2. **It is a derived artefact.** jadx 1.5.1 produced the tree from
   `../baseline/archived.apk`; a rename pass then replaced obfuscated `def/` class
   names with the names recovered from the `.source` attributes ProGuard left
   behind. Both steps are mechanical.
3. **It carries the vendor's own literals**, including the embedded asset key in the
   classes that use it. This is the same single, documented circumstance as the
   frozen smali tree (`../docs/development/sensitive-data-policy.md`). Do not quote
   one of those literals into a file this project authors.

## Contents

| Path | What it is | Files | Bytes |
|---|---|---|---|
| `source/` | The re-named Java tree: full package structure, recovered `def/` class names, original member names untouched | 7,639 | 47,825,343 |
| `source-index.tsv` | Every file in `source/` mapped to the smali class it came from, with the resolution method | 1 row per file | 835,822 |
| `annotated/` | The curated subset: 141 files whose banner states the obfuscated descriptor, the recovered name, the smali path and the mapped member symbols, plus `INDEX.json` | 142 | 1,217,853 |

Measured on 2026-12-12 `[verified]`.

### Why only one Java tree

Two exist in the local archive: the jadx tree (`decompiled/`) and the re-named tree
(`deobfuscated/`). They are the same 7,639 classes; the difference is the recovered
class names. Tracking both would double a 47 MB artefact to buy the obfuscated
identifiers, which `../data/mappings/class-name-map.json` already carries — each
with its dex, its smali path, its descriptor and its provenance. Tracking neither
would leave a remote reader with smali only.

The re-named tree wins because it is the readable one and because its member names
were never rewritten: method and field identifiers inside the bodies are exactly the
vendor's compiled identifiers, so the tree stays traceable back to the bytecode even
where the class name has been recovered. Reasoning and rejected alternatives:
`../docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md`.

## How to use it

**Start with `annotated/`** if your question is about the launcher, the Live2D view,
the network layer or the character system. Those 141 files are the classes this
project has actually studied, and each banner carries the evidence: obfuscated
descriptor, recovered name, confidence, and the member symbols with their status.

```text
/* obfuscated class : Lcom/mimikko/live2d/view/Live2dView;
 * recovered name   : Live2dView
 * status           : no-rename / confidence high
 * recovery source  : archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali:1-1510
 */
```

**Then use `source/`** for everything else. To find the smali class behind a Java
file, look it up in `source-index.tsv`:

```text
java_path                          smali_path                                              resolution
def/RecyclerViewHolder.java        archived/decoded/smali_classes3/def/bxq.smali           class-name-map
com/mimikko/servant/bean/Order.java archived/decoded/smali_classes2/com/mimikko/servant/bean/Order.smali  path-identical
```

`resolution` is one of:

| Value | Meaning | Rows |
|---|---|---|
| `path-identical` | The class was not obfuscated; the smali path is the Java path with `.smali`. | 5,252 |
| `class-name-map` | The recovered class name resolved to exactly one obfuscated `def/` class. | 2,112 |
| `obfuscated-stem (no recovered name)` | No name was recovered; the file kept its obfuscated stem and resolves through it. | 223 |
| `ambiguous:N` | N `def/` classes share that recovered name — several `R`, `FileUtils`, `BuildConfig` and similar. All candidates are listed, `;`-separated. Pick by size and by the smali `.source` line ranges. | 36 |
| `not-found` | jadx synthesised a `$$Lambda$…` class that has no smali file of its own. Read the enclosing class. | 10 |
| `unmapped` | A `def/` class with neither a recovered name nor a matching smali stem. | 6 |

**For anything about behaviour**, the authority is still the documentation, not this
tree: `../docs/architecture/` describes the program, `../docs/research/` records what
was proven, and both cite smali line ranges. When this tree and a document disagree,
the smali under `../archived/decoded/` decides.

## Supported reader workflow

```powershell
# Which smali class is behind a Java file?
Select-String -Path reference\source-index.tsv -Pattern 'servant/bean'

# What name does the de-obfuscation map give an obfuscated class?
python tools\analysis\deobfuscation-map.py lookup def\aux

# Which classes carry a studied symbol?
python tools\analysis\symbol-map.py query --module character
```

Both tools read `../data/mappings/`, not this directory; they work in a bare clone
and they are the machine-readable side of the same knowledge.

## Reading limitations you will hit

These are properties of the decompilation, not defects introduced here. Recorded so
that a reader does not mistake one for a discovery:

- **Placeholder bodies.** jadx emits `// TODO`-style stubs where control flow could
  not be recovered; several methods in the network layer throw rather than return.
- **Anonymous and synthetic classes** appear as `X$1`, `X$$Lambda$…`; some have no
  smali counterpart at all (the 10 `not-found` rows above).
- **Resource references are integers.** `2131230865` is a resource id, and the name
  behind it is in `../archived/decoded/res/values/public.xml`.
- **Strings are the vendor's**, including the shipped typos `NicekNames` and
  `nicekName` and the misspelled package-visible identifiers. They are load-bearing
  and are never corrected here (`../docs/architecture/network-and-protocols.md` §5).
- **Two classes are missing entirely.** The rename pass wrote 141 files for 143
  classes: two anonymous inner classes have no standalone source and appear only as
  inline members.

## What was changed relative to the archive copy

Only what a repository imposes `[verified]`:

- **One filename.** `def/aux.java` is tracked as `def/aux_.java`. `aux` is a
  reserved DOS device name and Win32 path APIs cannot open it reliably. The
  underscore is a filename compatibility measure: the class is still `def/aux`,
  its descriptor is `Ldef/aux;`, and both `source-index.tsv` and
  `class-name-map.json` record the mapping (`../AGENTS.md` §11).
- **One comment in every file.** jadx writes the dex path it read, which on the
  machine that produced the tree was an absolute path inside a personal directory.
  Each `/* loaded from: … */` line now names the dex file alone (`classes.dex`,
  `classes2.dex`, …). No code was touched.
- **Nothing else.** No identifier was renamed, no body edited, no order changed.
  The tree is regenerable: `jadx -d <out> baseline/archived.apk` with jadx 1.5.1,
  then the rename pass. It is not reproducible bit for bit, because jadx output
  depends on the jadx version (`../docs/development/external-assets-and-dependencies.md`
  §9).

## Sources

- `../baseline/README.md` — the APK this tree was decompiled from, with its hashes.
- `../archived/decoded/` — the frozen apktool project; the only buildable artefact
  and the authority for every claim about the program.
- `../data/mappings/class-name-map.json`, `../data/mappings/class-name-index.md` —
  3,645 recovered class names with dex, smali path, descriptor and confidence.
- `../data/mappings/symbol-map.json`, `../data/mappings/symbols/README.md` — the 290
  studied symbols that the `annotated/` banners quote.
- `../docs/research/deobfuscation.md` §1, §2, §5 — how the two trees are produced and
  why the re-named one is the readable one.
- `../docs/research/modernization-feasibility.md` §3 — why this tree cannot compile.
- `../docs/development/sensitive-data-policy.md` — the asset-key literals and their
  redaction rule.
- `../docs/decisions/0003-generated-decompiled-trees-stay-out-of-git.md`,
  `0009-track-the-build-inputs-in-the-private-remote.md` — the older exclusion and
  the decision that replaced it for this one tree.
- `../AGENTS.md` §11 — the `aux` reserved-name trap.
