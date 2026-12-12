# The code index

## 1. Why an index exists

The archived application is 16,160 smali files, 120.1 MB, with no source. Any
statement about it — "this method is the voice-level refresh", "these 349 classes
are Launcher3", "this field is read by four activities" — has to be produced from
that tree. Reading it per question does not scale, and reasoning from a single
decompiled method body is how wrong names get invented.

So the tree is parsed once, deterministically, into one SQLite database, and every
later question is a query against that database. The database is a derived
artefact: it is regenerated with one command, it is 100 MB larger than the
material it describes, and it lives in the local archive rather than in Git.

Tool: `tools/analysis/code-index.py`. Index: `<local>/index/mimikko-index.sqlite`.

## 2. What is extracted

Per the reconstruction brief, the index must carry enough for both forward and
reverse questions. The schema has fifteen tables — the fourteen below plus `meta`,
which records the schema version, the source tree and the indexing counts:

| Table | Rows `[verified]` | Contents |
|---|---|---|
| `classes` | 16,160 | descriptor, smali path, dex root, access flags, super, `.source`, package, interface/abstract/enum/annotation/synthetic flags, `InnerClass` name, enclosing class or method, line count |
| `interfaces` | 7,769 | implemented interfaces, ordinal-ordered |
| `fields` | 188,667 | name, type, access flags, static/final, constant initialiser |
| `methods` | 103,875 | name, params, return type, access flags, static/abstract/native/synthetic/bridge/constructor/clinit, first and last line, instruction count |
| `calls` | 348,871 | caller method, callee owner/name/params/return, invoke kind, line |
| `field_refs` | 188,513 | reader/writer method, `iget`/`iput`/`sget`/`sput` kind, owner, name, type |
| `type_refs` | 72,327 | `new-instance`, `check-cast`, `instance-of`, `const-class`, `new-array` targets |
| `strings` | 60,589 | every `const-string` literal, decoded from smali escapes, with class, method and line |
| `resources` | 680 | every `const` operand in the resource id namespace, resolved to a `public.xml` name |
| `annotations` | 75,006 | 23,403 class-level, 44,902 method-level and 6,701 field-level annotations, with visibility and the first name/value pair. Parameter annotations are folded into their method |
| `native_loads` | 26 | literals passed where a native library is loaded, plus `.so`/`.dex`-shaped constants |
| `res_names` | 7,895 | resource id to `type/name`, read from `res/values/public.xml` |
| `manifest_components` | 142 | activity, activity-alias, service, receiver and provider declarations with `exported` |
| `files` | 16,160 | per-file byte size, so a census needs no second walk |

Method bodies are not copied into the database. A method row carries its line
range, and `code-index.py method` prints the smali by line, so the index stays a
map rather than a second copy of the tree.

## 3. What the numbers say about the tree

These are measurements from one `build` run on 2026-12-12, not estimates.

| Quantity | Value | Note |
|---|---|---|
| smali files | 16,160 | across four dex roots: 6,650 / 6,078 / 3,431 / 1 |
| total smali bytes | 120.1 MB | 53.7 + 44.7 + 21.7 + 0.0 MB |
| index build time | 12.5 s | 15 worker processes, standard library only |
| classes | 16,160 | exactly one class per file, as apktool emits |
| methods | 103,875 | 6.4 per class |
| methods with a body | 97,762 | the remaining 6,113 are abstract |
| native methods | 14 | so the JNI surface is tiny |
| distinct packages | 630 | |
| classes with `.source` | 15,665 (96.94 %) | the obfuscation evidence: ProGuard kept most source file names |
| classes with no access flags | 2,925 | package-private classes are legal `.class Lx;` with no modifier list |

The package census is the first real result, because it already contradicts the
"4,219 obfuscated classes are the business code" reading:

| Package | Classes |
|---|---|
| `def` | 4,219 |
| `io/reactivex/internal/operators/flowable` | 414 |
| `io/reactivex/internal/operators/observable` | 368 |
| `com/android/launcher3` | 349 |
| `android/support/v7/widget` | 338 |
| `android/support/v4/app` | 175 |
| `android/support/design/widget` | 163 |
| `com/mimikko/wallpaper/activity` | 119 |
| `io/requery/sql` | 119 |
| `kotlin/collections` | 118 |

RxJava, the Android support libraries, requery and Kotlin's standard library are
unobfuscated and therefore identifiable from the code index alone. `def` is the
ProGuard-renamed remainder, and it contains both first-party code and renamed
third-party code; separating them is a bytecode question, not a package-name
question, and belongs to the dependency study (`third-party-dependencies.md`).

A mechanical seed of the symbol inventory assigns the 16,160 classes a first
processing status `[verified]`: 8,776 `third-party` by package prefix, 1,366
`compiler-generated` by the synthetic class flag, and 6,018 `undetermined`
(4,219 of them inside `def`). Nothing is renamed by that seed; it exists so that
coverage can be measured against a denominator that includes the classes nobody
has looked at yet.

## 4. Querying it

```powershell
python tools\analysis\code-index.py class    <db> Ldef/ath;
python tools\analysis\code-index.py method   <db> 'Ldef/ath;-><clinit>()V'
python tools\analysis\code-index.py callers  <db> 'Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V'
python tools\analysis\code-index.py refs     <db> 'Ldef/ath;->bIV:Ljava/lang/String;'
python tools\analysis\code-index.py strings  <db> --regex 'mimikko\.cn'
python tools\analysis\code-index.py resources <db> --method 'Lcom/mimikko/…'
python tools\analysis\code-index.py search   <db> 'BufferedOutputStream'
python tools\analysis\code-index.py sql      <db> "select type, count(*) from annotations where type like 'Lretrofit2/http/%' group by 1"
python tools\analysis\code-index.py context  <db> 'Ldef/ath;'
python tools\analysis\code-index.py sql      <db> "select pkg, count(*) from classes group by pkg"
```

`context` is the eight-part report the brief asks for, in one command: the smali
implementation, the owning class with its members, the call sites, the outgoing
calls, the fields read or written, the string and resource constants, the
superclass chain and interfaces, and the tracked documents that mention the
symbol. Run against `Ldef/ath;` it prints the 32 static fields of `Keys`,
including the API base URLs and the AES key literal, which is why the index must
stay out of Git and why quoted keys in authored documents are redacted
(`docs/development/sensitive-data-policy.md`).

`sql` is a deliberate escape hatch: compound questions ("which classes implement
`Iterator` and are instantiated more than ten times") should not each need a new
subcommand. It accepts `SELECT` and `WITH` only.

## 5. Traps found while building it

All three were found by comparing the index against the tree, and each would have
silently corrupted every downstream conclusion.

**A class line with no access flags.** 2,925 classes are declared as
`.class Lx;` with no modifier list. A parser that treats the flag string as the
signal that the class header has been seen never records the header for those
files, so their access flags stay empty and any interface or abstract query
misses them. The index uses an explicit `have_header` flag `[verified]`.

**UTF-16 escapes in string literals.** Smali can encode a string as
`const-string v0, "\ud83d\ude00…"`. Decoding the escapes one code unit at a time
produces lone surrogates, which SQLite refuses to store as UTF-8 and aborts the
build with `UnicodeEncodeError` on the first such literal. The index re-pairs the
surrogates through UTF-16 with `surrogatepass` and replaces anything left
`[verified]`.

**Indented directives.** Member annotations sit at four spaces of indentation
(`    .annotation runtime Lretrofit2/http/GET;`). The first version of the parser
matched `.annotation` against the unstripped line, so it captured only the
class-level annotations that start in column zero: 23,403 rows, all
`owner_kind='class'`, with the entire Retrofit interface surface, every
`@NonNull`, and every field annotation missing. The defect was invisible in the
census because the table was non-empty and plausible; it was found by an
independent reviewer querying
`select owner_kind, count(*) from annotations group by 1`, which returned one
row instead of three. After the fix the table holds 75,006 rows and the endpoint
surface can be counted from the index alone: 69 `GET` plus 47 `POST` method
annotations, which is exactly the 116 endpoints the network study derived by
scanning smali separately `[verified]`. That agreement between two independent
extractions is the reason the annotation table is trustworthy now and was not
before.

A fourth, smaller finding: the resource-reference count is low (680) because the
application barely references resource ids from code — the R constants are
inlined as `const` operands and the UI is inflated from XML. A high count here
would have meant the parser was reading integers that are not resource ids.

## 6. What the index does not do

- It does not decompile. `archived/decoded` is the authority for behaviour and the
  index only points into it by line range.
- It does not infer semantics. The `description` of a method is not a field in
  the index; it belongs to `data/mappings/symbols/` with evidence and a
  confidence level.
- It does not classify ownership. `def` classes stay `undetermined` until the
  dependency study has bytecode evidence for them.
- It does not verify the tree. `tools/analysis/smali-index.py refcheck` is the
  dangling-reference check, and it belongs to the build gate, not to the index.

## Sources

- `tools/analysis/code-index.py` — the whole tool; `SCHEMA` and `INDEXES` define
  the tables, `parse_file()` the extraction, `cmd_build()` the writer, the
  `cmd_*` functions the query surface.
- `tools/analysis/symbol-map.py` — `cmd_seed()`, the inventory status assignment
  quoted in §3.
- `archived/decoded/` — the parsed tree: `smali/`, `smali_classes2/`,
  `smali_classes3/`, `smali_classes4/`, `res/values/public.xml`,
  `AndroidManifest.xml`.
- `archived/README.md` — the pinned file count and the 96.9 % `.source` figure,
  which this pass independently reproduced.
- `docs/architecture/overview.md` §2 — application scale and layer split.
- `docs/development/sensitive-data-policy.md` — why key literals are redacted and
  why the index stays outside Git.
- `docs/development/documentation-style.md` §evidence tags.
