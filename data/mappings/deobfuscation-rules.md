# Deobfuscation rules

How every name in `class-name-map.json` was derived, why some names cannot be
derived, and how to regenerate the whole set from the archived build.

## 1. The one fact everything rests on

ProGuard was configured to keep the `SourceFile` attribute. That attribute is not
an identifier, so renaming does not touch it, and javac had already written the
original file name into it. `[verified]` - every `def/*.smali` in
`archived/decoded` carries a `.source "..."` line except 63 of them.

Everything else about the class - fields, methods, signatures - is gone. This is
why the map recovers class names and nothing else.

## 2. Rule G1 - top-level class name

```
.input   .source "<NAME>.java"   where NAME matches ^[A-Za-z_][A-Za-z0-9_]*$
.output  original = NAME
```

Applied to classes whose name contains no `$`. Result: 2,150 classes,
`source = "source-file-attribute"`, `confidence = "high"`.

`[verified]` - for all 2,150, the stored original equals the class's own `.source`
with the `.java` suffix removed, compared one by one.

## 3. Rule G2 - inner and synthetic classes

```
.input   obfuscated name <OUTER>$<SUFFIX>
         G1 result for <OUTER>
.output  original = <G1 result> + "$" + <SUFFIX>
```

Result: 1,495 classes, `source = "outer-source-file-attribute"`,
`confidence = "medium"`.

Two things must be said plainly about these:

1. Only the outer segment is a recovered name. The suffix stays whatever the
   obfuscator produced: 856 of them are one to three lower-case letters
   (`$a`, `$zz`), 518 are numeric anonymous-class indices (`$1`), the rest are
   nested (`$a$1`). So `ThemeType$a` means "an inner class of `ThemeType`",
   not "a class called `a`". `[verified]` - counted on the archived tree.
2. An inner class's own `.source` is unreliable: it often names a *different*
   file from the outer. For example `def/apl$b` has `.source "BaseNetManager.java"`
   while its outer `def/apl` has `.source "LogProcessor.java"`. The rule
   deliberately uses the outer value.

## 4. Rule G3 - join on the class descriptor, not on the file name

`aux` is a reserved DOS device name. apktool cannot create a file called
`aux.smali`, so it writes the class `def/aux` to `aux#.smali` and keeps the real
descriptor inside:

```
.class public Ldef/aux;      <- inside aux#.smali
```

Any join that uses the on-disk file stem therefore fails for this class and for its
inner classes, because `def/aux$1` splits to head `aux` while the outer's file stem
is `aux#`.

```
.rule    resolve the head of "<HEAD>$<SUFFIX>" through the .class descriptor
         (L<HEAD>;) rather than through the file name
.result  def/aux$1..$3 recovered as FileUtils$1..$3
```

3 classes are recovered only because of this rule. `[verified]`

The general lesson, and the reason this is written down: **the file name on disk is
not a reliable identifier in an apktool tree.** Read `.class` for the truth.

## 5. Rules that were tried and rejected

| Rule | Effect | Why rejected |
| --- | --- | --- |
| Bare identifier followed by `.` becomes the recovered name | `android.app.Activity` became `android.EntityField.Activity` because the obfuscated class `def/app` maps to `EntityField` | 115 corrupted package paths across 95 files |
| Replace every occurrence of the obfuscated token anywhere | Same class of damage, plus corruption of comments and string literals | Unbounded blast radius |

Both are historical: the current text rewriting (section 6) avoids them, and the
deobfuscated tree in `<local>/historical/reference/deobfuscated` carries no more fake package paths
than the decompiler output it was derived from. `[verified]` - scanning `def/` for
`android|java|javax|kotlin|kotlinx|androidx` followed by a capital letter finds
113 hits in 56 files in **each** tree, identical counts, so the rewriting
introduced none.

## 6. Text rewriting rules (shadow tree only)

These affect only the shadow tree, which is excluded from the repository. They are
recorded so the tree can be rebuilt if someone needs it.

| Rule | Pattern | Replacement |
| --- | --- | --- |
| S1 | `def.<obf>` (preceded by a non-word character) | `def.<original>` |
| S2 | one of `class interface enum extends implements new instanceof throws catch import` followed by `<obf>` | the keyword followed by `<original>` |
| - | everything inside `//`, `/* */`, `"` and `'` | masked out before matching, never rewritten |

Consequences of S1/S2 being deliberately conservative:

- Same-package short references (`private d bFA;`) are **not** rewritten. The tree
  is readable at the level of type declarations and imports, not at the level of
  every field type.
- The `def.` package prefix is kept on rewritten names, so a rewritten reference is
  visibly still a `def`-package class and cannot be mistaken for a real package.
- 229 top-level classes keep their obfuscated name in the shadow tree (they are the
  ones with no recoverable name) and get a banner saying so instead.

### 6.1 File naming and de-collision (rule S3)

The map is not injective, so two classes can claim the same recovered name. The
regenerated tree resolves this deterministically:

```
.rule    resolve classes in (dex, obfuscated-name) order
         the first claimant of a recovered name keeps "<original>.java"
         every later claimant becomes "<original>$<obfuscated-stem>.java"
         if a stem appears in more than one dex, only one file exists in the
         jadx tree; the tree therefore has one file per jadx file, not per map row
```

In addition, `aux` must be looked up under both spellings: apktool writes the
sanitised stem `aux#`, while a jadx tree keeps `aux.java`.

### 6.2 Regeneration and its verification status

`tools/analysis/deobfuscation-map.py` implements G1/G2/G3 (subcommand `map`),
S1/S2/S3 (subcommand `shadow`) and a consistency check (subcommand `verify`).

| Step | Command | Result |
| --- | --- | --- |
| map | `deobfuscation-map.py map --decoded archived/decoded` | reproduces `class-name-map.json` exactly, including every count `[verified]` |
| verify | `deobfuscation-map.py verify --decoded archived/decoded --map data/mappings/class-name-map.json` | `PASS (0 problems)`, 3,645 stored entries matched against a fresh scan `[verified]` |
| shadow | `deobfuscation-map.py shadow --decompiled <jadx tree> --out <dir>` | 7,639 of 7,639 files written, 2,149 renamed, 5,798 text-rewritten, 17 s `[verified]` |

The regenerated shadow tree is complete but is **not byte-identical** to the
shadow tree produced by the predecessor script: for about 75 classes the two
differ only in which member of a duplicate-name group keeps the plain name, and
two classes have no plain-name file at all (one has a Java-keyword file stem, the
other shares a stem across two dex directories). The map itself is unaffected by
this and matches exactly. `[verified]`

## 7. What cannot be recovered at all

| Loss | Count | Evidence |
| --- | --- | --- |
| Classes with no usable `SourceFile` | 574 | see `class-name-index.md` section 2 |
| ... of which Kotlin file names (`*.kt`) | 264 | the `.source` names a file, and Kotlin file names do not determine class names |
| ... of which synthetic lambdas (`.source "lambda"`) | 237 | no source name exists |
| ... of which no `.source` attribute | 63 | attribute stripped |
| ... of which `package-info.java` | 10 | template class |
| Method names | all | never in the class file |
| Field names | all | never in the class file |
| Parameter names | all | stripped unless a debug attribute survived |

## 8. The map is not injective

3,645 recovered names cover 3,253 distinct strings: 65 names are claimed by more
than one class. `R` alone is claimed by 40 classes, `BuildConfig` by 36,
`R$a` by 24. `[verified]`

So a recovered name is a **search hint, not a key**. Never resolve a class from its
recovered name without also checking the dex and the smali path, which is why both
are stored in every record.

## 9. Regeneration

The generated files in this directory are produced by two steps over
`archived/decoded`:

1. Walk `archived/decoded/{smali,smali_classes2,smali_classes3,smali_classes4}/def/*.smali`,
   read `.class` and `.source`, apply G1/G2/G3, emit `class-name-map.json` and
   `class-name-index.md`.
2. Walk `archived/decoded/res/values*/strings.xml` and `res/values/public.xml` for
   the Chinese-string half of `keyword-index.md`, and
   `archived/decoded/*/{com/mimikko,def}/**/*.smali` `const-string` for the
   endpoint/key half.

Verification that the map is internally consistent, and that it still matches the
bytecode, is a full re-read of every `.source` - the numbers in
`class-name-index.md` are the result of exactly that, not of trusting the previous
run.

Rebuilding the shadow tree additionally needs a jadx output tree, which is not
distributed with this repository; see
`docs/development/external-assets-and-dependencies.md`. The whole procedure is a
single command once that tree exists — see section 6.2.

## Sources

- `archived/decoded/smali/def/*.smali`, `archived/decoded/smali_classes3/def/*.smali`,
  `archived/decoded/smali_classes4/def/*.smali`
- `archived/decoded/smali_classes3/def/aux#.smali` (class `def/aux`)
- `archived/decoded/smali_classes3/def/apl.smali`, `archived/decoded/smali_classes3/def/apl$b.smali`
- `<local>/historical/research/deobfuscation/name_map.json`, `<local>/historical/research/deobfuscation/name_map.tsv`
- `<local>/historical/research/deobfuscation/反混淆交付自检报告.md`
- `<local>/historical/tools/deobfuscation/build_map.py`, `<local>/historical/tools/deobfuscation/shadow3.py`
