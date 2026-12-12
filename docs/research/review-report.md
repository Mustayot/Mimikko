# Independent review of the reconstruction pass

This is a dated review, not the live defect list. Reproduce a finding at the revision under review before relying on its status. For current acceptance use [feature coverage](recovery-status.md) and the [build matrix](../development/build-and-test.md).

An adversarial review of the artefacts the five module agents produced in the
2026-12-12 reconstruction pass: the code index, the symbol map, the dependency
attribution, the three module studies, the network contracts and the Gradle
recovery experiment. The review re-ran the repository's own tools instead of
reading the documents, and the result is 4 open errors, 6 warnings and 4 notes -
plus one error that was fixed by another agent while the review was running, and
which is recorded here with its before and after measurements because the
diagnosis is what keeps it from coming back.

Nothing here is a restatement of the documents under review. Each finding names the
object, the measured evidence, the command that produced it, and the fix. Nothing
in this pass modified an artefact under review; the only files this pass created
are this report and the two regression tests it proposes (`tests/symbols/Test-SymbolMap.ps1`,
`tests/index/Test-CodeIndex.ps1`).

## 1. How this review was run

The tree was under active edit while it was reviewed. The symbol modules changed
twice during the session: `data/mappings/symbols/character.json` at 20:30:20 and
`launcher.json` at 20:29:23, against `symbol-map.json` at 20:06:52 `[verified]`
(`Get-ChildItem data\mappings\symbols\* | Select-Object LastWriteTime`). All
symbol-level checks below were therefore run against a frozen copy taken at
20:31:03, and the verdicts describe that copy `[verified]`.

What was executed, in full:

| Step | Command |
|---|---|
| Index census and table counts | `python tools\analysis\code-index.py stats <local-archive>\index\mimikko-index.sqlite` |
| Ad-hoc SQL over the index | `python tools\analysis\code-index.py sql <db> "<query>"` |
| Symbol schema validation | `python tools\analysis\symbol-map.py validate data\mappings\symbols\<module>.json` |
| Coverage against the index | `python tools\analysis\symbol-map.py coverage data\mappings\symbol-map.json <db>` |
| Merge reproducibility | `python tools\analysis\symbol-map.py merge -i data\mappings\symbols -o <temp>\symbol-map.json` |
| Dependency attribution | `python tools\analysis\dependency-id.py report`, `classes --category first-party --limit 5000 --json` |
| Semantics spot-checks | `python tools\analysis\code-index.py class|method|callers|refs <db> <symbol>` |
| Policy scan | `python tools\verification\repo-hygiene.py` |
| Failure paths | a missing database, a non-`SELECT` `sql` statement, a missing symbol, a missing module file, a merge conflict, a name that restates the obfuscated name |

The index was never rebuilt: `build` is excluded by the brief, and the database at
`<local-archive>\index\mimikko-index.sqlite` (136,400,896 bytes, last written
2026-12-12 19:47:55) is the artefact every measurement below is against `[verified]`.

## Findings

### E1. The committed merged symbol map was stale and could not be reproduced - fixed at 20:32:35 during this review

- **Object.** `data/mappings/symbol-map.json`.
- **Problem.** At 20:06:52 the committed map held 208 symbols and knew two modules,
  while running its own generator over the module files it claims to merge produced
  290 symbols and three modules.
- **Evidence, as measured.** Committed file at 20:06:52:
  `counts.by_module = {character: 132, network: 76}`, `counts.symbols = 208`,
  `counts.by_status.confirmed = 155`, `sources = ["character.json","network.json"]`
  `[verified]` (head of the file). Regenerated into a scratch path at 20:31:14:
  `by_module = {character: 133, launcher: 81, network: 76}`, `symbols = 290`,
  `confirmed = 193`, `sources = character.json, launcher.json, network.json`
  `[verified]` (`python tools\analysis\symbol-map.py merge -i data\mappings\symbols
  -o <temp>\symbol-map.json`, exit 0). The whole `launcher` module - 81 symbols, 36
  of them `confirmed` - was absent, and `coverage` against the stale file reported
  0.38 % class coverage and 2 unknown ids.
- **State now.** The file was rewritten at 20:32:35 (202,984 bytes) and now holds
  290 symbols, `by_module {character: 133, launcher: 81, network: 76}`, `confirmed
  193` `[verified]`. `coverage` against it exits 0 with `unknown_ids: 0` and class
  coverage 0.56 % `[verified]`. `tests/symbols/Test-SymbolMap.ps1` asserts exactly
  this reproduction and passes (48 checks, exit 0).
- **Why it is still in the report.** The artefact lagged its inputs for 26 minutes
  and every number measured from it in that window was wrong by at least the
  launcher module. The guard did not exist; it does now, in the shipped test.
- **Blocking.** It was; it is not any more. Any coverage figure quoted from a
  `symbol-map.json` older than its newest module file is void.

### E2. The two `unknown_ids` were not typos, and the schema still hides the reason

- **Object.** `symbol-map.py coverage` (`unknown_ids: 2`) and the `id` field of
  `data/mappings/symbols/*.json`.
- **Problem.** The brief that set this review assumed two mistyped ids somewhere. They
  are not in any module file: they exist only inside the stale merged map, and the
  mechanism that put them there is still live.
- **Evidence.** The reported ids are `Ldef/auj;->YD()[Ljava/lang/String;` and
  `Ldef/auj;->t()Ljava/util/Map;` `[verified]` (`coverage`). Neither string occurs in
  `data/mappings/symbols/` at all; both occur in the committed `symbol-map.json`
  `[verified]` (`Select-String`). The real members are `YD()Ljava/lang/String;` and
  `t(Ljava/util/Map;)Z` `[verified]` (`code-index.py class <db> 'Ldef/auj;'` lists 32
  abstract methods including both). The cause is that the tool does not trust the `id`
  field: `symbol_id()` re-derives the identifier from `owner`, `name` and
  `descriptor` (`tools/analysis/symbol-map.py`, `symbol_id()`), so an entry whose
  `descriptor` disagrees with its own `id` is silently re-keyed, `coverage` compares
  that derived key against the index and reports the drift as "unknown", and
  `validate` does not complain because its duplicate check uses the same derived key.
  The earlier `character.json` revision did carry such a disagreement: it produced a
  map entry whose derived id is not a real member, which is exactly what the two
  unknowns are. The current revision has 0 id/descriptor disagreements and 0
  duplicate ids on either key `[verified]` (independent re-derivation of every entry
  in the three module files).
- **Consequence.** `data/mappings/symbols/README.md:126` states that "`coverage` joins
  the map against the code index by the canonical `id`". It does not; it joins on a
  re-derived key. A file can pass `validate` while carrying two entries with the same
  `id` and different `descriptor` values, and the second silently replaces the first
  in `coverage`'s `covered` dict.
- **Fix.** Either make `id` authoritative (compare it to the derived key and fail on
  disagreement) or drop the `id` field and document that the identifier is derived.
  Correct the `README` sentence. The phantom ids themselves are gone: regenerating the
  map (E1) removed them, and `coverage` now reports `unknown_ids: 0` `[verified]`. The
  schema trap that produced them is untouched, which is why
  `tests/symbols/Test-SymbolMap.ps1` asserts `id == derivation` for every entry.
- **Blocking.** No. The latent trap matters for the next module file, not for this pass.

### E3. Two of the new tools are missing from the tool inventory, and the table is broken

- **Object.** `tools/README.md`.
- **Problem.** `analysis/code-index.py` and `analysis/symbol-map.py` have no inventory
  row, and the three new rows that do exist sit in a second table with no header, so a
  Markdown reader sees a headerless block.
- **Evidence.** `Select-String -Path tools\README.md -Pattern 'code-index|symbol-map'`
  returns exactly one hit, line 32, and it is the `dependency-id.py` row mentioning
  `code-index.py build` in its dependency cell `[verified]`. The inventory table ends
  at line 27, lines 28-29 are blank, and lines 30-32 open a new table with no header
  row `[verified]` (`Get-Content tools\README.md | Select-Object -Skip 20 -First 20`).
- **Consequence.** `AGENTS.md` §10: "A tool that is not in the table does not exist",
  and the directory's own contract item 6 in the same file requires a smoke-tested row
  with dependencies and verification status. Two of the four tools this pass is built
  on are invisible to that rule.
- **Fix.** Add rows for `analysis/code-index.py` and `analysis/symbol-map.py` with the
  measured numbers from this review, and merge the second table into the first so the
  header applies once.
- **Blocking.** Yes for the documentation gate; no for the code.

### E4. The index drops every member-level annotation, including the whole Retrofit surface

- **Object.** `tools/analysis/code-index.py` and the `annotations` table;
  `docs/research/code-index.md:34`.
- **Problem.** All 23,403 annotation rows have `owner_kind = 'class'`. No method, field
  or parameter annotation is in the index, so the documented query surface cannot see
  a single Retrofit endpoint, `@SerializedName`, `@CheckReturnValue` or `@Deprecated`
  on a member.
- **Evidence.** `select owner_kind, count(*) from annotations group by 1` returns one
  row, `('class', 23403)` `[verified]`. A tree scan finds 5,446 member-level
  `.annotation runtime` sites in 508 files that the index never records, against 1,788
  column-0 class-level sites `[verified]` (independent scan with comments not needed:
  indentation is the discriminator). Those 5,446 include 454 `Lretrofit2/http/*` sites
  in 9 service interfaces `[verified]`. The cause is one line: `parse_file()` tests
  `line.startswith(".annotation ")` on the right-stripped line
  (`tools/analysis/code-index.py:448`), so only column-0 blocks open the annotation
  stack. `member_kind` and `member_index` are maintained correctly (lines 501, 514-515)
  but are never reached for an indented block. `code-index.md:34` advertises the table
  as "class, method, field and parameter annotations, with visibility and first
  name/value pair", which is false for three of the four kinds `[verified]`.
- **Consequence.** Section 2 of the same document tells every later agent that the
  index carries this data, and `docs/research/endpoint-coverage.md` had to re-derive
  the endpoints from raw smali separately because of it - a cost that was paid but not
  diagnosed. Anything that trusts `code-index.py` for annotation questions silently
  gets zero rows.
- **Fix.** Strip before the test (`line = raw.strip()`) and re-run the build; expect the
  row count to rise by roughly the 5,446 sites plus the field-level annotations, then
  correct the number and the row description in `code-index.md` §2. Do not rebuild the
  index as part of a review pass.
- **Blocking.** Yes for any conclusion that rests on annotations being indexed; the
  documents that quote counts from `annotations` are unaffected in the sense that
  they quote the (class-only) number the tool prints.

### E5. One `confirmed`/`high` symbol names a class whose description no code supports

- **Object.** `data/mappings/symbols/launcher.json` entry for
  `Lcom/mimikko/mimikkoui/launcher3/customization/apphider/c;` (semantic name
  `Manager`, description "Repository that persists which packages are hidden").
- **Problem.** The class is an interface with ten abstract grid/page accessors, and it
  is completely unreferenced. Nothing in the tree shows persistence.
- **Evidence.** 0 classes implement it, 0 `type_refs` name it, 0 call sites target its
  methods, and 0 method signatures mention it `[verified]` (`select count(*) from
  interfaces where descriptor = ...` = 0; the same for `type_refs`, `calls`,
  `methods.params/ret`). Its own members are `aB(Object)Z`, `bs(II)`, `bt(II)Z`,
  `c(Object,Z)`, `d(IIZ)`, `clear()`, `getRowCount()`, `getColumnCount()`, `getSize()`,
  `akc()` `[verified]` (`code-index.py class`): a paged grid adapter contract, not a
  persistence repository. The description also cannot be checked against callers,
  because there are none.
- **Consequence.** This is the failure mode the map exists to prevent: a plausible name
  and a confident status over an artefact nobody read past the header of. `Manager` is
  also the shipped `.source` name, so the entry renames nothing while claiming a
  rename.
- **Fix.** `status: candidate` with the description limited to what the ten methods
  show, or `no-rename` with the reason "unreferenced interface; no behaviour is
  observable". Do not keep a `high` confidence on an unreachable type.
- **Blocking.** No, but it is a false claim in a `confirmed` set of 193.

### W1. `business-code-scope.md` §3 disagrees with its own total and with the tool

- **Object.** `docs/research/business-code-scope.md:96`.
- **Problem.** The `def/` obfuscated core row claims 1,933 fields. The tool writes
  1,885, and the document's own total row (8,707) only adds up with 1,885.
- **Evidence.** `data/contracts/dependencies.json` `first_party.blocks` holds
  `{block: "def (obfuscated core)", classes: 371, fields: 1885, methods: 4056}`
  `[verified]`. Summing the ten blocks as the document prints them gives 8,707 with
  1,885 and 8,755 with 1,933; the section's own total is 8,707 `[verified]`
  (`dependency-id.py report`, section "first-party blocks", plus the JSON above).
- **Fix.** Change the cell to 1,885. No other number in §3 moves.
- **Blocking.** No.

### W2. `code-index.py` reaches the user with a traceback on a missing database

- **Object.** `tools/analysis/code-index.py`.
- **Problem.** A missing database produces an unhandled `sqlite3.OperationalError` and
  exit 1, where the tool contract wants a one-line `error:` and exit 2.
- **Evidence.** `python tools\analysis\code-index.py stats <nonexistent>.sqlite` prints
  `Traceback (most recent call last) ... sqlite3.OperationalError: unable to open
  database file`, exit 1 `[verified]`. `dependency-id.py` in the same directory exits 2
  with a `code-index.py build` hint for the same condition, and
  `tools/README.md` item 6 states "No unhandled traceback reaches the user"
  `[verified]`.
- **Fix.** Wrap `open_db()` in `cmd_stats`/`cmd_class`/... or check `os.path.isfile`
  once and exit 2 with the build hint.
- **Blocking.** No.

### W3. `code-index.md` cites a document that does not exist

- **Object.** `docs/research/code-index.md:81`.
- **Problem.** It sends the ownership question to `third-party-dependencies.md`. No such
  file exists anywhere in the repository.
- **Evidence.** `Get-ChildItem -Recurse -Filter 'third-party-dependencies.md'` returns
  nothing, and the only occurrence of the string in `docs/` or `data/` is line 81
  `[verified]`. The content it promises is `docs/research/business-code-scope.md` plus
  `data/contracts/dependencies.md`.
- **Fix.** Repoint the sentence at those two documents.
- **Blocking.** No.

### W4. The symbol schema README lists a module that was never written

- **Object.** `data/mappings/symbols/README.md:24`.
- **Problem.** "Module names in use: `launcher`, `character`, `network`, `common`."
  There is no `common.json`.
- **Evidence.** `Get-ChildItem data\mappings\symbols` returns `character.json`,
  `launcher.json`, `network.json`, `README.md` only `[verified]`. Every
  `com/mimikko/common/*` symbol in the tree is owned by `network.json` (7 of its 34
  classes) or `launcher.json`.
- **Fix.** Drop `common` from the list, or create the module and populate it.
- **Blocking.** No.

### W5. Two interface implementations are named differently, against the map's own rule

- **Object.** `character.json` entries `Ldef/auc;->eR`, `Ldef/auc;->c`,
  `Ldef/bkw;->eR`, `Ldef/bkw;->c`; rule stated at
  `data/mappings/symbols/README.md:117`.
- **Problem.** Both classes implement `Ldef/aua;` (`ILive2dHelper`, 6 methods), and the
  same interface method gets two names: `eR` is `lipSyncPathForSound` in
  `Ldef/auc;` and `noLipSyncOverride` in `Ldef/bkw;`; `c` is `dispatchAction` and
  `forwardOrder`. The README requires implementations of one interface method to agree
  on the name.
- **Evidence.** `code-index.py class <db> 'Ldef/aua;'` reports "implementors (2):
  Ldef/auc;, Ldef/bkw;" with abstract members `D`, `c`, `d`, `eQ`, `eR`,
  `getAppContext()` `[verified]`. The behaviours really are different,
  `Ldef/auc;->eR` calls `Ldef/aua;->eR` on its `bPp` field and falls back to the
  `sounds`->`lipsync` / `.ogg`->`.mtn` rewrite, while `Ldef/bkw;->eR` returns `null`
  `[verified]` (`code-index.py method` for both). So the split naming is defensible,
  but the map neither records it as an accepted deviation nor cross-references the
  pair, and the rule as written is violated.
- **Fix.** Add the counterpart to `alternatives` and a sentence in the description of
  each, or relax the rule to "same interface method, same *role*" and record the
  hook/default pair in the README as the one documented exception.
- **Blocking.** No.

### W6. The first-party count includes vendored support-library widgets, and §2 promises it does not

- **Object.** business-code-scope §2 and §8; `dependencies.json` `first_party`.
- **Problem.** §2 states the per-class method "deliberately refuses to accept a package
  name as proof in either direction", and §8 lists only false *positives in `def/`*.
  The opposite error is present and unlisted: 19 classes of `com/mimikko.mimikkoui.launcher3.views`
  are a vendored copy of the support library's `DrawerLayout` (5,572 lines),
  `ViewDragHelper` (3,771 lines) and `OverScrollHelper`, counted as business code.
- **Evidence.** Those 19 classes are in the `first-party` set and carry
  `.source` values `DrawerLayout.java`, `ViewDragHelper.java` and
  `OverScrollHelper.java` `[verified]` (`dependency-id.py classes --category
  first-party --json`, filtered to that package, cross-read with
  `select source_file from classes`). The same source names occur on 35 other
  `com.mimikko.*` first-party classes, and a further 8 of the 371 `def/` first-party
  classes carry a source name that also occurs in an unmistakable library package
  (`Utils.java` in retrofit2, `ColorUtils.java` in support-v4, `Property.java` in
  requery/greendao) `[verified]` (the same join, libraries identified by package
  prefix).
- **Consequence.** The 2,168 headline is an upper bound on authored classes in the
  readable tree as well as a lower bound overall, and the document says neither. The
  scale is small - 19 classes is 0.9 % of 2,168 - but the `launcher3/views` block is
  9,000 lines of someone else's code, and A's own stated principle is contradicted by
  its output.
- **Fix.** State both directions in §8 with these two counts, and either re-attribute
  the `launcher3/views` classes or record them as a known, bounded inclusion.
- **Blocking.** No.

### N1. A block label changed between tool and document

`dependency-id.py report` prints `com/mimikko/mimikko` for the single-class root block;
`business-code-scope.md` §3 prints `com/mimikko` (root) `[verified]`. Same class, no
number affected. Rename one to match.

### N2. Two measurements in `code-index.md` could not be reproduced here

`index build time 12.5 s` and `15 worker processes` (`code-index.md:52`) require a
rebuild, which this pass was not allowed to run `[unverified]`. Everything else in that
document's tables reproduced exactly (V2, V3).

### N3. Generated reports carry workspace-relative paths that do not resolve from the repo

`experiments/gradle-recovery/reports/*.md` name their subjects as
`../../Mimikko/<package>/<class>.java` `[verified]`. They are generated artefacts, and
the paths are relative to the run directory, but a reader cannot resolve them from the
repository. Regenerating with names relative to the archive root, or a note at the top
of the report, would close it.

### N4. One sentence in `code-index.md` §3 counts native methods as abstract

The row reads "methods with a body | 97,762 | the remaining 6,113 are abstract". The
arithmetic is right and the split is not: 103,875 - 97,762 = 6,113 breaks down into
6,099 abstract methods plus the 14 native ones, which have no body either
`[verified]` (`select count(*) from methods where is_abstract = 1` = 6,099 and
`where is_native = 1` = 14; `where is_abstract = 0 and is_native = 0` = 97,762).
Reword to "the remaining 6,113 have no body: 6,099 abstract and 14 native".

## Verified claims

Everything in this list was reproduced this pass with the command shown. A claim not in
this list was not reproducible here, and is not endorsed.

**V1. Module files are schema-clean.** `symbol-map.py validate` on all three modules:
character 133 symbols, launcher 81, network 76, `OK (0 problems)` in each, exit 0
`[verified]`. Independent re-derivation of every entry's canonical id finds 0
disagreements between the `id` field and the derived key and 0 duplicate ids in any
module `[verified]`.

**V2. The index table counts in `code-index.md` §2 are exact.** `code-index.py stats`
returns classes 16,160, interfaces 7,769, fields 188,667, methods 103,875, calls
348,871, field_refs 188,513, type_refs 72,327, strings 60,589, resources 680,
annotations 23,403, native_loads 26, res_names 7,895, manifest_components 142, files
16,160 - the fourteen rows of that table, identical `[verified]`. The `annotations`
figure is right and its *description* is wrong (E4).

**V3. The `code-index.md` §3 measurements are exact.** smali files 16,160 across four
roots 6,650 / 6,078 / 3,431 / 1; methods with a body 97,762; native methods 14; distinct
packages 630; classes with `.source` 15,665 (96.94 %); classes with no access flags
2,925; and the ten-row package census in the order printed (def 4,219, flowable 414,
observable 368, launcher3 349, v7/widget 338, v4/app 175, design/widget 163, wallpaper
activity 119, requery 119, kotlin/collections 118) `[verified]`.

**V4. The dependency attribution in `business-code-scope.md` §1 reproduces.** Category
totals, all three columns: first-party 2,168 / 19,403 / 8,707; opensource 7,623 /
53,055 / 45,496; proprietary 1,455 / 9,208 / 6,239; patched-legacy 882 / 5,728 /
9,369; compiler-generated 1,844 / 3,124 / 113,058; undetermined 2,188 / 13,357 / 5,798;
totals 16,160 / 103,875 / 188,667 `[verified]` (`dependency-id.py report`). The derived
percentages also hold: 18.7 % of methods, 4.6 % of fields, 59.9 % of fields in
generated code.

**V5. The `def/` composition and the coordinate/version split reproduce.** 982 library
+ 625 generated + 2,188 undetermined + 371 first-party + 38 Launcher3 + 15 vendor =
4,219 `[verified]` (`classes --category ... --json`, counted per package). 52 library
identifiers, 37 with a coordinate covering 7,414 classes, 15 without covering 2,546,
26 carrying a version (14 of the 37, 12 of the 15) `[verified]`
(`data/contracts/dependencies.json`), and the 15-row coordinate-less table sums to
2,546 exactly. The fifteen newly supplied versions in §7.3 all appear in the JSON with
the values stated, and the eleven it says it already had reproduce.

**V6. The generated-code split reproduces.** 1,130 desugaring + 597 resource table + 62
BuildConfig + 55 synthetic = 1,844, and the namespace split 1,219 `com.mimikko.*` +
625 `def/` decomposes identically across all four origins `[verified]`
(`generated_code.by_origin` plus the per-class verdicts).

**V7. The empty-known-false-positive scale is small, and the admitted two are not the
whole story.** Of the 371 `def/` first-party classes, only 8 carry a `.source` name that
also occurs in an unmistakable library package `[verified]` (join described in W6), so
the admitted `Ldef/arc;` / `Ldef/ass;` AMap misattributions are a bounded problem of
single-digit size, well inside §6's "lower bound, plausible upper bound about 2,400"
framing. The larger unlisted problem is in the opposite direction (W6).

**V8. `endpoint-coverage.md` §1 and §2 reproduce.** 116 endpoint methods across exactly
9 service interfaces (`blo` 56, `bky` 17, `awc` 14, `bmi` 8, `axy` 6, `bjx` 5, `axa` 4,
`bal` 4, `axr` 2), and 35 files contain a `Lretrofit2/http/` literal - the 24
annotation definitions and two engine classes plus the 9 interfaces `[verified]`
(independent regex walk of the four dex roots, `.method`-block scoped).

**V9. `status-constants.md` §1 and §2 reproduce.** The envelope compares `code` to 0 for
success, `0x193` (403) and `0x6` for authentication failure
`[verified]` (`code-index.py method <db> 'Lcom/mimikko/common/network/c;->a(Lcom/mimikko/common/bean/d;)V'`).
`ErrorCode$Error` holds 103 records: 104 enum-typed static fields minus the synthetic
`$VALUES` array, of which 101 are enum constants and 2 (`UserNameFormatAllNum`,
`UserNameContainSensitive`) are extra static finals `[verified]` (raw scan of
`archived/decoded/smali/com/mimikko/common/network/ErrorCode$Error.smali`).

**V10. The Gradle experiment's headline correction reproduces.** The decompiled tree
holds 7,639 `.java` files; the word `goto` occurs 472 times in 102 files; with `/* */`
and `//` comments masked, **0** of them are statements `[verified]` (independent scan
of `<local-archive>/decompiled`). `source-recovery-pipeline.md` §2 reports exactly those
three figures, and `experiments/gradle-recovery/reports/syntax-census.md` agrees on
265 diagnostics in 52 files, split 174 / 90 / 1 by javac code, and
`recovered-compile.md` on 530 = 527 missing-dependency + 3 type-generic `[verified]`
(re-read of the two reports).

**V11. The documented tool behaviours that this pass depends on work.** `merge` on two
modules claiming one symbol exits 1 and records the conflict; `validate` rejects a
semantic name that restates the obfuscated name (exit 1, `semantic_name equals the
obfuscated name`); `validate` rejects a duplicate canonical id (exit 1);
`code-index.py sql` refuses a `DELETE` with `error: only SELECT / WITH statements are
allowed` and exit 2; `code-index.py class` on an absent descriptor exits 1 `[verified]`.
`repo-hygiene.py` reports 0 errors and 0 warnings over 18,783 files, 878 of them
vendored exclusions, exit 0 `[verified]`.

**V12. Semantic spot-check of 16 high-confidence `confirmed` symbols: 13 hold, 2 hold
with a caveat, 1 does not.** Method, one line each; the full bodies were read, not the
descriptions:

| Module | Symbol | Semantic name | Verdict | What the smali shows |
|---|---|---|---|---|
| character | `Ldef/aud;` | `Live2dModel` | holds | `.source Live2dModel.java`, super `Lcom/mimikko/live2d/framework/c;`, 12 methods |
| character | `Ldef/aud;->update()V` | `updateSimulation` | holds | null-model guard, elapsed-time accumulator, call targets `framework/h.b`, `framework/j.a`, `framework/k.a`, and the class's `PARAM_ANGLE_*`/`PARAM_BREATH`/`PARAM_MOUTH_OPEN_Y` literals |
| character | `Ldef/aub;->bPf:Ljava/lang/String;` | `MOTION_IDLE` | holds | initialiser `"idle"`, part of a seven-name run `idle`…`shake` |
| character | `Lcom/mimikko/live2d/view/a;->a(Landroid/content/Context;FF)Z` | `onTap` | holds | `const/4 v0, 0x1`, `invoke-direct a(Context,I,FF)` with that 1 as the gesture code, `return v0` - always true, exactly as described |
| character | `Ldef/aul;->Zb()F` | `getFlickDistance` | holds | returns the `startX/startY/bQi/bQj` delta; `Live2dView.smali:303-313` compares it against `0x42c80000` (100.0f) before firing the flick |
| launcher | `Lcom/android/launcher3/CellLayout;->hz()Z` | `isServantUiServiceBound` | holds | compares a container-type field to 3 and a bind-action field to `"com.mimikko.mimikkoui.servant_service.ServantUIService"`; 4 call sites - three inside `CellLayout` itself and one from `Ldef/azn;` |
| launcher | `.../customization/MimikkoLauncher;->aiB()...` | `getTopMenuBar` | holds | `iget-object` of the `TopMenuBar` field, `return-object`, 6 instructions |
| launcher | `.../launcher3/views/b;` | `ViewDragHelper` | holds | `.source ViewDragHelper.java`, `TAG = "ViewDragHelper"`, the full `EDGE_*`/`STATE_*`/`BASE_SETTLE_DURATION` constant set, 117 call sites |
| launcher | `.../customization/a;` | `IMimikkoLauncher` | holds | `.source IMimikkoLauncher.java`, interface flag set |
| launcher | `.../customization/apphider/c;` | `Manager` | **does not hold** | unreferenced interface with grid accessors; the "repository that persists" claim has no code behind it (E5) |
| network | `Ldef/ath;` | `Keys` | holds | 32 fields, all static (19 `public static final`, 9 `public static`, 4 `private static final`): `APP_ID`, the AES key, ten `mimikko.cn` URL literals, one taobao mock host, and five static booleans. The description's "four feature flags; one boolean field moves the H5 surface" reads as 4 + 1, which is what the five booleans are |
| network | `.../common/network/c;->a(Lcom/mimikko/common/bean/d;)V` | `handleEnvelope` | holds | `if-nez` on `getCode()`, then `const/16 0x193` and `const/4 0x6` onto the auth-failure path |
| network | `.../common/network/c;->ez(Ljava/lang/String;)I` | `classifyThrowable` | holds | string compares, then `const/16 0x384` (900), `0x385` (901), `0x3e8` (1000) |
| network | `Ldef/bjn;->bQW:Ljava/lang/String;` | `PREFS_FILE_MAIN` | holds | initialiser `"mimikko_sp"`; siblings `"mimikko_servant_sp"`, `"key_user_id"` |
| network | `Lcom/mimikko/common/b;->Xq()Z` | `isLogin` | holds, and the description is the good kind | body is `const/4 v0, 0x1; return v0`; the entry says "Patched to return true unconditionally", which is exactly what it is |
| network | `Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;` | `joinPath` | holds with a caveat | delegates to `k([Ljava/lang/String;)`, which builds the string with a `StringBuilder` and a separator; the "used to compose filesDir/servants/<servantId>/" clause was not re-derived to a call site |

Verdict ratio: 13 of 16 hold outright, 2 hold with a caveat (one unverified clause
each), 1 does not. The caveats are that `ViewDragHelper`'s description says
"re-implemented in Mimikko's forked `DrawerLayout`" - the `DrawerLayout` is in the same
package and is also a vendored copy (W6), so "forked" overstates the authorship - and
the `joinPath` caller clause above.

**V13. The merged map now reproduces, and both shipped tests exercise that and can
fail.** `merge` over the three modules and the committed
`data/mappings/symbol-map.json` agree on 290 symbols, on the module set
`{character, launcher, network}` and on the 290 canonical ids, with `coverage`
reporting `unknown_ids: 0` and exiting 0 `[verified]`
(`tests/symbols/Test-SymbolMap.ps1`: 48 checks, 0 skipped, 0 failed, exit 0). The
index census holds: `tests/index/Test-CodeIndex.ps1` passes 19 checks with exit 0 -
14 tables, all non-empty; classes = files = 16,160 = the `.smali` files on disk; no
orphan child rows; 0 non-abstract non-native methods without instructions; `stats`
and `sql` agreeing on 16,160 / 103,875 / 188,667; the five query subcommands
returning rows; and each sampled method line range cutting a non-empty `.method` …
`.end method` block out of the frozen smali `[verified]`.

Both tests were also checked for the failure they exist to catch, so that a green
run means something: injecting one `descriptor`/`id` disagreement into a copy of
`network.json` makes `Test-SymbolMap.ps1` report 3 failed checks and exit 1
`[verified]`, and pointing `Test-CodeIndex.ps1` at an absent database produces the
3 documented SKIPs and exit 0 `[verified]`. Nothing was injected into the real
module files.

## Behaviour-comparison test design

The question this section answers: how do we decide whether a rebuild behaves like
`archived/decoded`, given that no build from the current pass ever ran on hardware
(`AGENTS.md` §2). The answer is a ladder of four layers, cheapest first, with the
pass/fail predicate of each. Layers 1-3 are automatable on this host today; layer 4
cannot be run here and is stated so that nobody mistakes its absence for coverage.

### Layer 1 - structural equivalence (automatable now, no device, no JDK)

Already implemented: `tools/build/verify-build.ps1` compares entry sizes, CRCs and
hashes of the two APKs and ignores the signature block. That is necessary and not
sufficient, because it compares files, not behaviour. Add five cheap differentials on
the same pair:

| Test | What to compare | Fails when |
|---|---|---|
| Descriptor set | every `L…;` declared by each `.smali` file, as a set | any descriptor exists on one side only |
| Member set | `class->name(params)ret` and `class->name:type`, per set | any member exists on one side only |
| Access-flag vector | access flags per descriptor and per member | any flag differs |
| String-literal multiset | `const-string` payloads, per set | any literal exists on one side only, unless it is on a reviewed allow-list |
| Resource-id map | `public.xml` id → `type/name`, per map | any id resolves to a different name |

Every one of these is a set comparison, so the judgement is mechanical: an empty
difference passes, a non-empty one fails, and each allow-listed exception carries a
reason and a commit reference. The index makes all five one `sql` query per side
(`classes`, `methods`, `fields`, `strings`, `res_names`), which is why `Test-CodeIndex.ps1`
asserts those tables are self-consistent first.

### Layer 2 - contract equivalence (automatable now)

The contracts are small enough to diff exactly, and they are what a behaviour change
breaks first:

- the 116 Retrofit endpoint identities (`owner + name + parameter descriptor`) against
  `data/contracts/retrofit-endpoints.json` - V8 shows the extraction is reproducible;
- the misspelled wire fields: any candidate that emits `nickNames` instead of
  `NicekNames` fails, and the test asserts both spellings are present, not corrected;
- the 103 `ErrorCode$Error` records (`name`, `code`, message) against
  `data/contracts/status-constants.md` §2 - V9;
- the SharedPreferences file and key names (`mimikko_sp`, `mimikko_servant_sp`,
  `key_user_id`, …) as an exact set - V12;
- the status codes the envelope treats as success and as auth failure (0, 403, 6) -
  V9;
- the Live2D path facts: the `sounds`→`lipsync` and `.ogg`→`.mtn` rewrites, the seven
  motion names, the `.model.json` key names, and the `PARAM_*` identifiers.

Judgement: byte-equality of the extracted sets. A deliberate change is recorded by
editing the contract file and this report's finding list in the same change.

### Layer 3 - behavioural fingerprints derivable from static code (automatable now)

This is where the patch lineage is most likely to be caught, because the shipped build
already contains patches and a rebuild that adds or loses one changes the fingerprint:

- **Constant-body methods.** Extract every method whose body is a single constant
  return (`const/4 v0, 0x1; return v0` and friends) from both sides and diff the class
  descriptors. `Lcom/mimikko/common/b;->Xq()Z` is one of these (V12); the set is small,
  so any delta is reviewable, and a rebuild that "restores" the original login check
  would show up immediately as a lost fingerprint.
- **Dead and unreachable code counts.** The interface behind E5 has zero references;
  diff the set of unreferenced types between the two sides. A rebuild that drops dead
  code is a behaviour-preserving change that nonetheless makes the trees differ, and it
  should be an explicit decision, not a silent one.
- **Patch-site annotations.** The tree mixes upstream code with local edits; the set of
  methods whose instruction count differs between the two sides, with the descriptor
  list, is the exact list of behavioural candidates to review by hand.

Judgement: any descriptor appearing in the fingerprint diff is a FAIL until it is
either reverted or recorded in `docs/research/patch-history-and-defects.md` with the
reason.

### Layer 4 - runtime behaviour (cannot be done in this environment)

No device, no emulator and no Android SDK exist here (`source-recovery-pipeline.md`
§1). These tests are specified so that whoever has the hardware runs them
identically, not so that they can be skipped silently.

| Test | Procedure | Fails when |
|---|---|---|
| Install and cold launch | install the candidate on an `armeabi-v7a` (or `x86`) API 19-28 device, `adb shell am start` the launcher activity, capture logcat for 60 s | any `FATAL EXCEPTION`, `ANR in`, or a blank screenshot |
| Dead-backend behaviour | with no network (or a hosts-blackholed `mimikko.cn`), open login, VIP, store, check-in, voice package and one assistant page | any of the six crashes or hangs instead of reaching the documented failure path |
| Character render | load a servant from the excluded bundle, tap the model | no gesture-code-1 log line, or no motion change on tap; the tap path is `Live2dView` → `views/a;->a(Context,FF)Z` → `dispatchTouchToHitArea` |
| Lip sync | play a voice clip | the `.mtn` clip does not play, or the mouth parameter does not move |
| Persistence | after a cold start, dump `/data/data/<pkg>/shared_prefs/` | a prefs file or key name that does not match the contract set |
| Patch fingerprint at runtime | exercise the login gate | `isLogin` does not behave as the frozen build does (V12) |

Judgement: each row is pass/fail on the predicate in its last column; a partial run is
reported as the rows that ran, never as "tested". Two things are permanently
untestable and must be stated as such in `known-limitations.md` rather than planned:
an in-place upgrade over the shipped install (the signing key is lost, so a rebuild is
a different application identity) and any comparison against the vendor's 2.7.6 source
(no source exists).

### Where the existing tests sit

`tests/build/` covers layer 1's file-level half and the frozen-tree invariants. The two
tests shipped with this report fill the gap underneath layers 2 and 3: they assert that
the index a differential test reads is structurally sound
(`tests/index/Test-CodeIndex.ps1`) and that the semantic map a human reads is
schema-clean, resolvable and reproducible (`tests/symbols/Test-SymbolMap.ps1`).

Both are standalone: `tests/build/run-all.ps1` only collects `Test-*.ps1` in its own
directory, so neither is wired into that runner, and wiring them in is a decision for
whoever owns `tests/build/README.md`, not for this report. Each script takes
`-RepoRoot`, `-LocalArchive`/`-Database` and `-Quiet`, prints one
`check=… result=PASS|FAIL|SKIP` line per assertion, and exits 0 when everything passed
or skipped and 1 when anything failed. When the index database is absent - which is the
state of a fresh clone, because it lives in the out-of-Git archive - the
index-dependent assertions report SKIP with that reason instead of failing, matching
the convention `tests/build/README.md` already documents for excluded material.

## Sources

- `tools/analysis/code-index.py` lines 104-108 (annotation regexes), 421-475
  (annotation stack and the `.annotation ` prefix test at 448), 496-515 (member
  tracking), 673-680 (`open_db`), 1342 (`cmd_stats`), 1390-1400 (`cmd_sql`).
- `tools/analysis/symbol-map.py` - `symbol_id()`, `validate_module()`, `cmd_coverage()`,
  `cmd_merge()`.
- `tools/analysis/dependency-id.py` - `report`, `classes`, `export`, `verify`.
- `tools/verification/repo-hygiene.py` - the scan whose 0/0 result V11 records.
- `docs/research/code-index.md` lines 20-46 (the fourteen-table census, `annotations`
  at 34), 48-60 (the build measurements, build time at 52), 74-84 (the ownership
  question and the stale reference at 81).
- `docs/research/business-code-scope.md` lines 8-40 (§1 totals and the command table),
  44-90 (§2, the `def/` composition), 92-120 (§3 module table; the disputed cell at 96),
  160-200 (§4 coordinates), 205-240 (§5 generated code), 242-270 (§6 residual), 274-300
  (§8 limits).
- `data/contracts/dependencies.json` - `totals`, `dependencies`, `generated_code`,
  `first_party.blocks`, `undetermined.library_candidates`.
- `data/contracts/dependencies.md` §3, §4, §5, §8 - detector weights, the coordinate
  table and the version provenance.
- `data/contracts/endpoint-coverage.md` §1-§3 - the 116-endpoint result and the
  35-file scan.
- `data/contracts/status-constants.md` §1-§2 - the envelope codes and the 103 error
  records.
- `data/mappings/symbols/README.md` lines 20-28 (module names, `common` at 24), 100-128
  (review rules 113-120, canonical-id claim at 126).
- `data/mappings/symbols/character.json`, `launcher.json`, `network.json` - the frozen
  copies taken 20:31:03; the `apphider/c` entry at `launcher.json:629-660`; the
  `Ldef/auj;` entries; the `Ldef/auc;`/`Ldef/bkw;` pairs.
- `data/mappings/symbol-map.json` - the committed merged map (208 symbols) this report
  compares against its own regeneration (290).
- `docs/research/source-recovery-pipeline.md` §1-§2, and
  `experiments/gradle-recovery/reports/syntax-census.md`,
  `recovered-compile.md` - the compile census behind V10.
- `docs/research/launcher-upstream-identification.md`, `launcher-module-notes.md`,
  `character-system-recovery.md`, `network-data-recovery.md` - read for compliance
  only; every one ends with `## Sources`, has a single H1, no placeholder section and
  no unquoted Chinese prose.
- `docs/architecture/network-and-protocols.md` §5 - the shipped spellings the layer-2
  tests pin.
- `archived/decoded/smali*` - every `code-index.py class|method` citation above, read
  through the index.
- `tests/build/README.md` - the test conventions this report's two scripts follow
  (one PASS/FAIL/SKIP line per assertion, documented SKIP paths, non-zero exit on
  failure); `tests/symbols/Test-SymbolMap.ps1` and `tests/index/Test-CodeIndex.ps1` -
  the two tests this report ships, whose assertions are the checks listed in V1, V2,
  V3 and V13.
- `AGENTS.md` §6 (evidence grading), §9 (prohibitions), §10 (adding tools and data),
  §11 (the `aux` and typo traps); `docs/development/documentation-style.md`;
  `docs/development/testing-and-verification.md`; `tools/README.md` (inventory and the
  tool contract, items 3-6).
