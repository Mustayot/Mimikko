# The two decompiled Java trees

The workspace contains two parallel Java renderings of the same APK - a jadx output
tree and a "shadow" tree with class names put back - and both are excluded from this
repository. This document records what they are, why they cannot be kept, what is
retained in their place, and how to rebuild them.

Related material: `data/mappings/` (the retained maps and rules),
`data/mappings/deobfuscation-rules.md` (the derivation logic).

## 1. What the two trees are

| Tree | Content | Files | Bytes |
| --- | --- | --- | --- |
| `<local>/decompiled/` | jadx output of the v19 build: `def/**` plus the untouched `com/**`, `android/**`, `kotlin/**`, `retrofit2/**` packages | 7,639 | 47,068,995 |
| `<local>/deobfuscated/` | the same tree with class names recovered, each `def/` file carrying a banner and renamed where a name could be recovered | 7,639 | 48,823,135 |

`[verified]` - file counts and byte totals measured on both trees this pass.

Both trees are **generated artifacts of the archived APK**, not source code:

- `<local>/decompiled/` is `jadx` output over `archived/decoded` (which is itself
  an apktool decode of the same APK). Every file starts with a
  `/* loaded from: ... */` comment naming the dex it came from.
- `<local>/deobfuscated/` is derived from that jadx output by a scripted renamer.

Neither tree was written by a human, and neither is in version control history.

## 2. How they relate, and whether they are still in sync

The relationship is one-directional: `decompiled` -> `deobfuscated`. Nothing is ever
written back. `[verified]`

Measured structure:

| Measure | Value |
| --- | --- |
| Files under `def/` in each tree | 2,377 |
| Files outside `def/` in each tree | 5,262 |
| Paths identical in both trees | 5,491 |
| Paths that exist only in one tree (renames) | 2,148 per side |
| Same-path files whose size differs | 229 |
| `def/` files carrying the deobfuscation banner | 2,377 (all of them) |
| `def/` files whose class declaration equals the file stem | 2,240 |

`[verified]`

Reading those numbers:

- **2,148 renames**: `def/a.java` becomes `def/AC3SpecificBox.java` and so on. The
  count matches the number of `def/` classes for which a name was recovered (2,148
  top-level classes have a shadow-tree file; the other 1,492 recovered names belong
  to inner classes that jadx inlines into their outer file).
- **229 size deltas on unchanged paths**: those are the `def/` classes with no
  recoverable name. Their body is unchanged; a ~453-458 byte banner was prepended.
  `[verified]` - for `def/bui.java`, `def/ccp.java`, `def/bvi.java` the shadow file
  ends with the decompiled file byte for byte.
- **137 files whose declaration could not be machine-matched** to the file stem:
  synthetic lambda classes and annotation types, where the first `class`/`interface`
  token in the file is not the top-level type. Not investigated further;
  `[unverified]` whether any of them is a real rename error.

So the trees are in sync in the sense that matters: same file set modulo renames,
same bodies modulo the banner and the two safe text-rewrite rules, and no file has
drifted out of correspondence. They are not byte-comparable, and they should not be:
the point of the shadow tree is that its bodies differ.

### 2.1 Damage check

The renamer's first two rule sets corrupted package paths
(`android.app.Activity` became `android.EntityField.Activity`, because the obfuscated
class `def/app` maps to `EntityField`). That was fixed by restricting rewriting to
two anchored positions; the details are in
`data/mappings/deobfuscation-rules.md` section 5.

Current state, measured on `def/` in both trees: 113 occurrences of
`android|java|javax|kotlin|kotlinx|androidx` followed by a capital letter, spread
over 56 files - **the same 113 in 56 in the decompiled tree**. The renamer therefore
introduces no fake package paths today. `[verified]`

## 3. Why they cannot both live in Git

Three independent reasons, each sufficient:

1. **Size.** 44.9 MB and 46.6 MB of generated Java. Together they are 12% of the
   739 MB workspace and roughly 92,000 files' worth of diff noise for zero
   hand-written content.
2. **Generated nature.** Both trees are reproducible from `archived/decoded` plus
   jadx plus one small script. Committing them means every future tooling change
   produces a diff across 7,639 files, which destroys reviewability of the files
   that *are* hand-written. It also makes the repository lie about what is source
   and what is output.
3. **Legal risk.** The trees are a mechanical transformation of a proprietary
   third-party application. They contain the decompiled body of the whole app -
   including third-party SDK code (AMap, Bugly, Alipay, Weibo, QQ, WeChat,
   Retrofit, OkHttp, Kotlin, AndroidX) - in a form that is much closer to the
   original source than smali is. The smali tree in `archived/decoded` is kept
   because the build depends on it; a second, more readable copy is not needed for
   anything and adds distribution surface for no benefit.

## 4. What is retained instead

| Retained | Where | Why it is enough |
| --- | --- | --- |
| The class-name map | `data/mappings/class-name-map.json` | 3,645 recovered names with dex, smali path, descriptor and provenance; every one resolves to a file that stays in the repository |
| The human index | `data/mappings/class-name-index.md` | same data as tables, plus the full list of the 574 unrecovered classes and why each failed |
| The keyword index | `data/mappings/keyword-index.md` | Chinese UI text -> string resource -> id -> code file; plus endpoint fragments and preference keys per class |
| The rules | `data/mappings/deobfuscation-rules.md` | G1/G2/G3 plus the two text-rewrite rules, so the shadow tree is reproducible rather than merely described |
| The smali | `archived/decoded/**` | the ground truth: `.source` is right there in each class file |

A reader who needs the readable Java can rebuild it locally in minutes (section 5)
and then throw it away. A reader who needs to know *what a class is* does not need
the tree at all: the map answers that from one lookup.

## 5. Regenerating the shadow tree

Prerequisites: a JDK, `jadx`, and `archived/decoded` (which is in the repository).

```bash
jadx --output-dir build/jadx-out archived/decoded          # step 1: jadx over decoded
python tools/analysis/deobfuscation-map.py map    --decoded archived/decoded             # step 2: .source -> name map
python tools/analysis/deobfuscation-map.py verify --decoded archived/decoded             # step 3: map still matches the tree
python tools/analysis/deobfuscation-map.py shadow --decompiled <local>/decompiled \
       --out <local>/deobfuscated-regenerated                                             # step 4: rewrite the shadow tree

The predecessor scripts these replace (`build_map.py`, `shadow3.py`, `status.py`)
hardcoded the old workspace path and now live in
`<local>/historical/tools/deobfuscation/`. They were superseded by the retained
generator, whose output has been checked against the shipped map (section 5 above).
```

Notes that cost time if rediscovered:

- `jadx --deobf` hangs on this APK. Do not use it; the class names are recovered
  from `.source`, not from jadx's own deobfuscation.
- `<local>/historical/tools/deobfuscation/*.py` in the historical workspace carry absolute paths to
  the old workspace root. They are reference implementations of the rules, not
  runnable-from-here scripts; the rules are what matters and they are written out
  in `data/mappings/deobfuscation-rules.md`.
- Step 3 must run in `dry` mode first. Its own guard is a fake-package-path counter;
  if that number rises above the jadx baseline, the rule set has regressed.
- The shadow tree's `def/` output is 2,377 files, not 7,639 - jadx emits one file
  per top-level class, and inner classes live inside their outer file.

`[reported]` for the jadx hang and the script paths (from
`<local>/historical/research/deobfuscation/反混淆交付自检报告.md` and `<local>/historical/tools/deobfuscation/shadow3.py`);
`[verified]` for the 2,377 figure.

## 6. Measured recovery rate

| Measure | Value |
| --- | --- |
| `def/` classes in the archived build | 4,219 |
| Recovered original name | 3,645 (86.39%) |
| - from the class's own `.source` | 2,150 |
| - from the outer class's `.source` plus the outer's suffix | 1,495 |
| Not recoverable | 574 |

`[verified]` - 4,219 files under `archived/decoded/*/def/` (`smali` 787,
`smali_classes3` 3,431, `smali_classes4` 1; `smali_classes2` has no `def/`), each
one re-read.

The prior claim was "4,219 obfuscated classes, 86.3% recovered (3,642/4,219)". The
class count is right and the baseline pipeline does produce 3,642 / 4,219 = 86.32%.
The 3-entry difference in the current number comes from joining inner classes on the
class descriptor instead of the on-disk file name (rule G3), which recovers
`FileUtils$1..$3`. Their outer class `def/aux` is stored on disk as `aux#.smali`, so
the older join silently dropped them.

Breakdown of the 574 unrecovered: 264 Kotlin file names (`*.kt` - a file name does
not determine a class name), 237 synthetic lambdas (`.source "lambda"`), 63 with no
`.source` at all, 10 `package-info.java`.

## 7. Failure modes of the current rules

| # | Failure | Effect | Verified |
| --- | --- | --- | --- |
| F1 | Inner-class suffixes stay obfuscated | 856 recovered names end in `$a`..`$zz`, 518 in `$1`..`$n`; the outer segment is the only real information | yes |
| F2 | Names are not unique | 3,645 names over 3,253 distinct strings; `R` is claimed by 40 classes, `BuildConfig` by 36 | yes |
| F3 | A class's own `.source` can name a different file than its outer's | using the inner file's own `.source` would produce wrong names; the rule uses the outer's | yes |
| F4 | Same-package short references are not rewritten | the shadow tree reads correctly at type-declaration and import level only; `private d bFA;` stays opaque | yes |
| F5 | Method and field names are unrecoverable | no amount of class-name work fixes this; it is why the class map is a navigation aid, not a source reconstruction | yes |
| F6 | Kotlin classes are named after their file | 264 classes stay unresolved; Kotlin's file-class naming means nothing can be inferred | yes |
| F7 | File names in an apktool tree are not identifiers | `aux#.smali` holds class `def/aux`; any join on file stems breaks | yes |

## 8. The `aux` reserved-name constraint

`aux` is a reserved DOS device name, and this APK has a class called `def.aux`.
That single class produces two separate traps:

| Tree | On-disk name | Behaviour |
| --- | --- | --- |
| `archived/decoded` (retained) | `smali_classes3/def/aux#.smali` | apktool appended `#`; the file opens normally, and its `.class` line still says `Ldef/aux;` |
| `<local>/historical/reference/decompiled`, `<local>/historical/reference/deobfuscated` (excluded) | `def/aux.java` | jadx did not sanitise. Win32 path APIs (`Test-Path`, `Get-Item`, `Get-FileHash`) behave inconsistently on it; .NET `File` APIs and Python `open()` work |

`[verified]` - `archived/decoded/smali_classes3/def/aux#.smali` exists with
descriptor `Ldef/aux;` and `.source "FileUtils.java"`, and is the only file in the
whole `decoded` tree whose stem ends in `#`.

Consequences that are enforced by design:

- The class map stores `obfuscated: "def/aux#"`, `descriptor: "Ldef/aux;"`,
  `original: "FileUtils"`, and an `smali_path` inside `archived/decoded`. The true
  class name is therefore available to any consumer without touching a reserved
  path, and without the excluded tree.
- No file in `data/mappings/`, `data/contracts/`, or this document depends on
  `<local>/historical/reference/*/def/aux.java`. Verified by construction: every path stored in the
  map is under `archived/decoded`, and the only reserved stem there is `aux#`, which
  is not reserved.
- Anything that walks the two excluded trees with Win32 path APIs will silently
  under-count. If those trees are ever re-created locally, use .NET IO or Python.

## 9. Why the map, not the tree, is the deliverable

The recovered class name is the only part of the deobfuscation that is *fact*: it
comes from an attribute the compiler wrote and the obfuscator did not touch. The
shadow tree adds readability on top of that fact, at the cost of 46 MB, a
regeneration dependency, and a body-rewriting step whose blast radius has already
been demonstrated once. Keeping the fact and the rules, and dropping the 46 MB
rendering, keeps every checkable claim and loses only convenience.

The one thing the tree gave that the map does not is *cross-reference readability* -
seeing `ThemeType$a` in a signature instead of `bfb$a`. That is a real loss and it is
the price. Anyone who needs it can rebuild the tree locally; anyone reviewing a
change does not need it, because the change is in smali, where `.source` is already
present.

## Sources

- `archived/decoded/smali*/def/*.smali`, in particular
  `archived/decoded/smali_classes3/def/aux#.smali`
- `<local>/decompiled/**`, `<local>/deobfuscated/**` (read only; excluded)
- `<local>/historical/research/deobfuscation/name_map.json`, `<local>/historical/research/deobfuscation/name_map.tsv`
- `<local>/historical/research/deobfuscation/反混淆交付自检报告.md`
- `<local>/historical/tools/deobfuscation/build_map.py`, `<local>/historical/tools/deobfuscation/shadow3.py`,
  `<local>/historical/tools/deobfuscation/status.py`, `<local>/historical/tools/deobfuscation/gen_docs.py`
- `data/mappings/class-name-map.json`, `data/mappings/class-name-index.md`,
  `data/mappings/deobfuscation-rules.md`
- `<local>/historical/docs-planning/工程现状报告_给高级模型.md` sections 1.2, 2 (C1/C4), 5.2, 6.2, 6.5
