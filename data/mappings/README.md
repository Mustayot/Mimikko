# `data/mappings` - deobfuscation knowledge

Machine-readable and human-readable recovery of the original class names of the
v19 build, plus the search indexes that make the obfuscated code navigable.

## Files

| File | What it is | Size |
| --- | --- | --- |
| `class-name-map.json` | every recovered `def/` class name, one record per class | ~1.2 MB |
| `class-name-index.md` | the same data as tables, sorted by original name, plus the full list of unrecovered classes | ~420 KB |
| `keyword-index.md` | Chinese UI text to string resource to code, and endpoint / preference-key constants per class | ~80 KB |
| `symbol-map.json` | the merged semantic name map: 290 symbols across the character, launcher and network modules, with evidence, confidence and status | ~250 KB |
| `reference-src-summary.json` | what the generated semantic reference tree contains: 143 classes touched, 141 files written, 2 anonymous inner classes with no standalone source. The tree itself is derived vendor code and stays outside Git | <1 KB |
| `symbols/` | one file per analysis module, plus the schema and status vocabulary in `symbols/README.md`; only `tools/analysis/symbol-map.py` writes the merged file | ~250 KB |
| `deobfuscation-rules.md` | the derivation rules, the rejected rules, the failure modes | - |
| `README.md` | this file | - |

`class-name-map.json` and `symbol-map.json` answer different questions and are not
interchangeable: the first recovers a *name* from the `.source` attribute the
compiler left behind, the second records what a symbol *does*, with a confidence
level and evidence. Neither is a behaviour contract; for behaviour read
`../architecture/` and `../research/`.

## Provenance

All of these except `symbol-map.json` and `symbols/` are generated from the archived
build that stays in the repository:
`archived/decoded/**`. Nothing here depends on `<local>/decompiled/**` or
`<local>/deobfuscated/**`; both of those trees are excluded from the repository,
and every path stored in these files points into `archived/decoded` only.

The prior material that this replaces:

| Prior file | Disposition |
| --- | --- |
| `<local>/historical/research/deobfuscation/name_map.json` | superseded; same underlying fact, but keyed by bare class name only and including one empty-string key |
| `<local>/historical/research/deobfuscation/name_map.tsv` | superseded; re-derived here with the descriptor join and per-record provenance |
| `<local>/historical/research/deobfuscation/01_类名索引_全量.md` | superseded by `class-name-index.md` (counts re-measured, no `✅` glyphs, paths point at retained files) |
| `<local>/historical/research/deobfuscation/02_关键词定位表.md` | superseded by `keyword-index.md`. Its premise ("search the Chinese UI strings in the code") does not hold: the build contains exactly one Chinese string constant. See below. |
| `<local>/historical/research/deobfuscation/02_日志TAG反查表.md` | dropped: never delivered - `<local>/historical/tools/deobfuscation/gen_docs.py:108` writes it but the file is not in `<local>/historical/research/deobfuscation/`, and its method (guess a class from log-tag strings) produces candidates, not a contract |
| `<local>/historical/research/deobfuscation/03_恒返回常量_可疑改动点.md` | out of scope for this directory (it is a patch-site survey, not a name map) |
| `<local>/historical/research/deobfuscation/shadow_pairs.json` | dropped: a 1,135-entry intermediate of the shadow-tree rewriter, subsumed by `class-name-map.json` |
| `<local>/historical/research/deobfuscation/{classes_hit,methods_hit,strings_hit,lock_usage}.txt` | out of scope (survey outputs, not contracts) |

## Schema of `class-name-map.json`

Top level:

| Key | Type | Meaning |
| --- | --- | --- |
| `schema_version` | int | `1` |
| `generated` | string | date of the run that produced the file |
| `generator` | string | one-line description of the derivation |
| `obfuscated_package` | string | `def` - the only obfuscated package in the build |
| `counts` | object | the measured totals, repeated so a consumer does not have to recount |
| `entries` | array | one record per recovered class |

Each entry:

| Field | Type | Meaning |
| --- | --- | --- |
| `obfuscated` | string | fully qualified obfuscated name, e.g. `def/aaw` |
| `original` | string | recovered original class name, e.g. `DoNotParseDetail` |
| `source` | string | how the name was derived, see the legend |
| `confidence` | string | `high`, `medium` or `low`, see the legend |
| `dex` | string | `smali`, `smali_classes2`, `smali_classes3` or `smali_classes4` |
| `smali_path` | string | repository-relative path of the class file, always under `archived/decoded` |
| `source_file` | string or null | the raw `.source` value as found, e.g. `DoNotParseDetail.java` |
| `descriptor` | string | the `.class` descriptor, e.g. `Ldef/aaw;` |
| `size` | int | size of the smali file in bytes |

The four fields `obfuscated`, `original`, `source`, `confidence` are the stable
contract. The rest are provenance so that a record can be checked without a second
lookup.

`counts` keys: `def_classes_total`, `with_original`, `without_original`,
`recovery_rate_percent`, `confidence_high`, `confidence_medium`,
`distinct_original_names`, `names_shared_by_multiple_classes`,
`recovered_only_by_descriptor_join`, `reserved_name_sanitized_entries`,
`baseline_pipeline_recovery`.

## Confidence legend

| `source` | `confidence` | Meaning |
| --- | --- | --- |
| `source-file-attribute` | `high` | the class's own `.source` carried the name; the name is the file the class was compiled from, so it is the original name to the letter |
| `outer-source-file-attribute` | `medium` | the outer class's `.source` plus the class's own obfuscated suffix; the outer segment is certain, the suffix is not a recovered name |
| `enclosing-class-descriptor` | `medium` | reserved for the descriptor-join repair path; currently unused because those three classes are already covered by the rule above |
| `none` | `none` | not stored - unrecovered classes are listed in `class-name-index.md` instead of being carried as empty records |

There is no `low` tier in the data today; the label is reserved in the schema.

## Numbers, measured

| Measure | Value |
| --- | --- |
| `def/` classes | 4,219 |
| Recovered | 3,645 (86.39%) |
| Not recoverable | 574 |
| Confidence `high` | 2,150 |
| Confidence `medium` | 1,495 |
| Distinct recovered names | 3,253 |
| Names claimed by more than one class | 65 |
| Baseline pipeline result (`<local>/historical/research/deobfuscation/name_map.json` reproduced) | 3,642 (86.32%) |

The prior claim was "4,219 obfuscated classes with 86.3% recovered (3,642/4,219)".
The class count and the rate were right. The 3-entry difference is rule G3 in
`deobfuscation-rules.md`.

## Format conventions

- UTF-8, LF, one trailing newline, no BOM.
- JSON is pretty-printed with one-space indent so `git diff` stays readable on
  1.2 MB of records.
- Class names in JSON are fully qualified (`def/aaw`). In the Markdown indexes they
  are wrapped in backticks and also fully qualified.
- Obfuscated identifiers, package names and in-app strings are reproduced exactly,
  including the upstream misspellings (`NicekNames`, `nicekName`, `STATUS_NOMARL`)
  and the apktool artifact `aux#`.
- Chinese strings appear only as quoted data.

## Validation

Two checks, both cheap:

```bash
python -c "import json;d=json.load(open('data/mappings/class-name-map.json',encoding='utf-8'));print(len(d['entries']));assert len(d['entries'])==d['counts']['with_original'];print('ok')"
```

The second check re-reads every stored smali path and confirms it still carries the
recorded descriptor:

```bash
python - <<'PY'
import json
d = json.load(open('data/mappings/class-name-map.json', encoding='utf-8'))
bad = []
for e in d['entries']:
    t = open(e['smali_path'], encoding='utf-8', errors='replace').read(3000)
    if e['descriptor'] not in t:
        bad.append(e['obfuscated'])
print('descriptor mismatches:', len(bad), bad[:5])
PY
```

A full re-derivation is described in `deobfuscation-rules.md` section 9.

## The `aux` reserved-name constraint

`def/aux` is a real class in the build. Two different on-disk artifacts exist for it
and neither is safe to handle with Win32 path APIs in every language:

| Artifact | Name on disk | Why |
| --- | --- | --- |
| apktool tree | `aux#.smali` | apktool appends `#` because `aux` is a reserved DOS device name |
| jadx trees (excluded) | `aux.java` | jadx did not sanitise, so the file exists under a reserved name |

Nothing in this directory depends on the jadx artifact. The record for that class
stores `smali_path = "archived/decoded/smali_classes3/def/aux#.smali"` and
`descriptor = "Ldef/aux;"`, so the true class name is available without ever
touching a reserved path. `[verified]`

## Sources

- `archived/decoded/smali*/def/*.smali`
- `archived/decoded/res/values*/strings.xml`, `archived/decoded/res/values/public.xml`
- `<local>/historical/research/deobfuscation/name_map.json`, `<local>/historical/research/deobfuscation/name_map.tsv`,
  `<local>/historical/research/deobfuscation/01_类名索引_全量.md`,
  `<local>/historical/research/deobfuscation/02_关键词定位表.md`,
  `<local>/historical/research/deobfuscation/shadow_pairs.json`,
  `<local>/historical/research/deobfuscation/反混淆交付自检报告.md`
- `<local>/historical/tools/deobfuscation/build_map.py`, `<local>/historical/tools/deobfuscation/gen_docs.py`,
  `<local>/historical/tools/deobfuscation/gen_kw.py`, `<local>/historical/tools/deobfuscation/shadow3.py`
