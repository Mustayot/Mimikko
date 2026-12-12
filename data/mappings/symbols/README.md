# data/mappings/symbols

One JSON file per analysis module, holding the semantic names proposed for
obfuscated symbols. `../symbol-map.json` is the merged whole and is written only
by `tools/analysis/symbol-map.py merge`; nothing else writes it.

The purpose of this directory is to answer, for every symbol in the frozen tree,
three separate questions that are easy to confuse:

1. **What is it called now?** — the obfuscated `owner`, `name`, `descriptor`.
2. **What should it be called?** — `semantic_name`, which may be `null` when the
   answer is "no name, and here is why".
3. **How sure is that, and on what evidence?** — `confidence`, `status`,
   `evidence`.

A symbol without a recorded status is not analysed. That is why coverage is
measured against a full inventory of the code index rather than against the
number of names this directory happens to contain; see `## Coverage` below.

## File naming

`symbols/<module>.json`, lowercase kebab-case, one module per file, matching the
analysis split recorded in `docs/research/business-code-scope.md`. Module names
in use: `launcher`, `character`, `network`, `common`. A module file is owned by
whoever analysed that module and is not edited by anyone else; cross-module
findings are reported to the module owner, not patched in.

## Schema

```json
{
  "schema_version": 1,
  "module": "launcher",
  "generated": "2026-12-12",
  "symbols": [
    {
      "id": "Ldef/abc;->b(I)V",
      "owner": "Ldef/abc;",
      "kind": "method",
      "name": "b",
      "descriptor": "(I)V",
      "type": null,
      "semantic_name": "updateLauncherLayout",
      "module": "launcher",
      "description": "Relayouts the workspace after a grid size change.",
      "confidence": "medium",
      "status": "candidate",
      "evidence": [
        "archived/decoded/smali_classes2/def/abc.smali:210-260",
        "code-index: 4 callers, all in Workspace.bindItems"
      ],
      "alternatives": ["applyGridSize"]
    }
  ]
}
```

| Field | Required | Meaning |
|---|---|---|
| `id` | yes | `owner->name(descriptor)` for methods, `owner->name:type` for fields, the bare descriptor for classes. Derived by the tool, checked on merge. |
| `owner` | yes | Owning class descriptor, exactly as it appears in the smali. |
| `kind` | yes | `class`, `method` or `field`. |
| `name` | yes | The obfuscated name. For a class, the descriptor. |
| `descriptor` | methods | Method descriptor, `(params)return`. `null` for classes and fields. |
| `type` | fields | Field type descriptor. `null` for classes and methods. |
| `semantic_name` | yes | The proposed readable name, or `null` when `status` says the symbol keeps its obfuscated name. |
| `module` | yes | Which module claims the symbol. |
| `description` | yes | One English sentence stating what the code actually does. Not what it probably does. |
| `confidence` | yes | `high`, `medium`, `low`. |
| `status` | yes | See the status table. |
| `evidence` | yes | Repository-relative `path:line` references and code-index query descriptions. A `confirmed` entry needs at least one. |
| `alternatives` | no | Other readings that were considered and rejected, so a reviewer can re-open them. |

### Status values

| Status | Means | Counts as |
|---|---|---|
| `confirmed` | The behaviour was read in the smali and cross-checked against callers or documentation. | renamed |
| `candidate` | Plausible, evidence is partial, the original name is kept in code. | processed |
| `no-rename` | Analysed, and deliberately left obfuscated (for example a synthetic accessor with no independent meaning). | processed |
| `undetermined` | Known to exist, not yet analysed. The honest default. | processed |
| `third-party` | Belongs to an identifiable library; obtained from a dependency, not rewritten. | processed |
| `compiler-generated` | Produced by javac, kotlinc, D8 or ProGuard, not authored. | processed |

Only `confirmed` counts towards a *rename* rate. Everything listed counts towards
*coverage*, which is the requirement that actually matters: no symbol may be
silently unaccounted for.

## Build order

```powershell
# 1. Seed: give every class in the index a status so coverage is measurable.
python tools\analysis\symbol-map.py seed `
    <local>\index\mimikko-index.sqlite `
    -o <local>\index\symbol-inventory.json --generated 2026-12-12

# 2. Modules add their own files under this directory (not the seed file).

# 3. Merge, then measure.
python tools\analysis\symbol-map.py merge -i data\mappings\symbols `
    -o data\mappings\symbol-map.json --generated 2026-12-12
python tools\analysis\symbol-map.py coverage data\mappings\symbol-map.json `
    <local>\index\mimikko-index.sqlite
```

The seed output is 9.1 MB of mechanically generated rows `[verified]` and is
therefore written into the local archive, not here. Committing it would put a
regenerable table of 16,160 rows into version control and would drown the
authored entries it exists to measure.

## Review rules

- A name that restates the obfuscated name is rejected by `validate`.
- Two modules claiming one symbol with different names is a merge conflict. The
  tool keeps the higher-confidence claim, reports both, and exits non-zero. A
  human resolves it; the tool never silently picks.
- Overrides that implement the same interface must agree on the name of the
  overridden operation. Renaming one implementation of `onCreate` to something
  else makes the map unusable for reconstruction.
- Names are recovered semantics, not the original developer's identifiers. The
  target is a maintainable, internally consistent name, and the map must let a
  reader walk back to the smali.

## Coverage

`coverage` joins the map against the code index by an identifier the tool
**recomputes** from `owner`, `name` and `descriptor`, never by trusting the stored
`id` field. `validate` and `merge` therefore reject a file whose declared `id`
disagrees with its own fields, which is how a stale copy of a module file gets
caught instead of silently becoming a second, unreachable key. An id present in
the map but absent from the index is reported as unknown and makes the command
exit non-zero.

## Sources

- `../../tools/analysis/symbol-map.py` lines 1–60 (subcommand contract),
  `symbol_id()` and `validate_module()` (identifier derivation and schema
  enforcement), `cmd_seed()` (inventory seeding), `cmd_merge()` (conflict
  handling), `cmd_coverage()` (join against the index).
- `../../tools/analysis/code-index.py` — the index and its `classes`, `methods`
  and `fields` tables that coverage counts.
- `../../docs/research/code-index.md` — index contents and measured numbers.
- `../README.md` — the mapping directory's own conventions.
- `../../docs/development/documentation-style.md` §evidence tags.
