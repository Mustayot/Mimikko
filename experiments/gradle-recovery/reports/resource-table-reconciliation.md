# Resource-table reconciliation: the whole shipped table, rebuilt and compared

The earlier pass established that `aapt2 --stable-ids` restores shipped identifiers, but only
for the five resources in a hand-written sample. That left the decisive question open: does a
rebuild of the **entire** resource set come back with the same name-to-id table? This report
answers it with a full link of all 2,353 compiled resource units and an entry-by-entry
comparison of 7,903 table entries, and it records the one thing that still does not work.

Result: **the pinned link is equal to the shipped table, 7,903 entries against 7,903, with 0
added, 0 missing and 0 under a different id** `[verified]`. The shipped table holds 7,903
entries, not 7,895: `res/values/public.xml` is the *public* subset and omits 8 private
drawables, so the comparison is reported against both sides, and only the binary-to-binary
comparison can be exact.

## 1. Method

Five links of the same input, one variable changed at a time, plus a reconciliation of each
result against both factory sides. `aapt2 link` takes one argument per compiled resource and
2,353 of them exceed the Windows command-line limit, so the compiled output is emitted as one
zip (`aapt2 compile --dir ... -o res.zip`) and the zip is the link input `[verified]`.

```powershell
# Everything below is one command; it writes the JSON this report summarises.
powershell -NoProfile -ExecutionPolicy Bypass -File `
  experiments/gradle-recovery/scripts/resource-table-link.ps1 `
  -Aapt2Exe <sdk>\build-tools\36.0.0\aapt2.exe -AndroidJar <sdk>\platforms\android-34\android.jar
```

| Variant | `public.xml` in input | `--stable-ids` | Link | vs `public.xml` (matched / extra / missing / id-differs) | vs shipped `resources.arsc` |
|---|---|---|---|---|---|
| `natural-public` | yes | no | exit 0 | 7,895 / 8 / 0 / 0 | **7,903 / 0 / 0 / 0 鈥?identical** |
| `pinned-public` | yes | yes | exit 0 | 7,895 / 8 / 0 / 0 | **7,903 / 0 / 0 / 0 鈥?identical** |
| `natural-nopublic` | no | no | exit 0 | 90 / 8 / 0 / 7,805 | 90 / 0 / 0 / 7,813 |
| `pinned-nopublic` | no | yes | exit 0 | 7,895 / 8 / 0 / 0 | **7,903 / 0 / 0 / 0 鈥?identical** |
| `pinned-java` | no | yes | **exit 1** | 鈥?| 鈥?|

Each row is the `vs_public_xml` / `vs_factory_apk` block of the same name in
`resource-table-reconciliation.json` `[verified]`. The `natural-nopublic` row is the control
that makes the other rows mean something: with `public.xml` removed and no pin, 7,805 of 7,895
public ids land somewhere else, so the agreement above is not an accident of resource ordering.

Two independent mechanisms produce the factory ids: the `<public id="0x鈥?>` declarations inside
`res/values/public.xml`, which aapt2 honours on its own, and the complete stable-ids file. Either
one is sufficient, and the pin is the one that survives when `public.xml` is not in the input 鈥?which is the shape a Gradle build has to take, because the decoders are not supposed to depend
on a file whose only purpose is to be a name-to-id map `[verified]`.

## 2. The stable-ids file

| Property | Value | Command |
|---|---|---|
| Entries | 7,895 | `python scripts/stable-ids.py --out build/resource-table/stable-ids.txt` |
| Resource types | 20 | same |
| Id range | `0x7f010000`鈥揱0x7f150020` | same |
| File | `build/resource-table/stable-ids.txt`, git-ignored | 鈥?|

The generator validates before it writes: a duplicate name, a duplicate id, a non-hexadecimal
id or an incomplete `<public>` element is a refusal (exit 2), not a partial file. Format is
`<package>:<type>/<name> = 0x<8 hex digits>`, one per line, LF endings, no BOM 鈥?the same format
`resource-id-drift.ps1` already proved aapt2 accepts.

Per type, as the generator reports and the JSON records: anim 55, animator 20, array 23,
attr 958, bool 11, color 490, dimen 593, drawable 1,234, fraction 1, id 1,638, integer 47,
interpolator 10, layout 485, menu 9, mipmap 10, plurals 6, raw 9, string 1,578, style 685,
xml 33 `[verified]`.

## 3. Which resource types could not be done: none

No batching fallback was needed. The whole tree 鈥?all 20 types, layouts included 鈥?compiles and
links in one pass against `platforms/android-34/android.jar`, and no support-library attribute
was missing: the archived `resources.arsc` carries the merged library attrs in the app's own
package (958 `attr` entries), so `res/` is self-contained against the framework alone `[verified]`.

| Question | Status |
|---|---|
| Do all 2,353 compiled units link? | yes, exit 0, `compiled_entries=2353` |
| Is any type missing from the rebuilt table? | no: `missing=0` for all 20 types |
| Are any ids different? | no: `id_mismatch=0` |

## 4. The 8 entries `public.xml` does not name

`res/drawable-nodpi/cover_0.png` 鈥?`cover_7.png` exist in the frozen tree but appear in no
`<public>` element, and the shipped table places them at `0x7f0804d2`鈥揱0x7f0804d9` as private
entries `[verified]`:

```text
$ aapt2 dump resources <local-archive>/baseline/archived.apk | grep -c ' PUBLIC$'
7895
$ aapt2 dump resources <local-archive>/baseline/archived.apk | grep -c 'resource 0x'
7903
```

A comparison against `public.xml` alone therefore always reports these 8 as "extra". They are
not extra: the rebuild puts them on exactly the shipped ids, which is why the comparison
against the shipped APK reports 0 differences. Any future gate has to compare against the
binary table, or accept a known 8-entry difference.

## 5. What does not work: aapt2 cannot name this table in R

`aapt2 link` fails whenever it has to emit symbols, with or without `--stable-ids`, and with or
without `public.xml` in the input `[verified]`:

```text
$ aapt2 link -o out.apk -I android.jar --manifest archived/decoded/AndroidManifest.xml \
      --stable-ids build/resource-table/stable-ids.txt --java gen build/resource-table/res-nopublic.zip
build/resource-table/pinned-java-gen/com/mimikko/mimikkoui/R.java: error: invalid symbol name 'com.mimikko.mimikkoui:attr/do'.
exit 1, R.java left at 0 bytes
```

Sixteen shipped resource names are Java keywords, `do` and `if` in each of eight types
(`attr`, `color`, `dimen`, `drawable`, `id`, `layout`, `string`, `style`), counted from the frozen
`public.xml` `[verified]`. aapt2 rejects them because the symbol cannot become a Java field, and
it rejects the first one alphabetically, so no symbol output 鈥?`--java` or
`--output-text-symbols` 鈥?completes. Renaming them is not available: identifiers are program
semantics (`AGENTS.md` 搂2).

Consequence for the rebuild: the resource table can be pinned, but an `R` class for it has to be
generated from the reconciled name/id list by our own tooling, not by aapt2. The decompiled code
does not need one 鈥?it carries the ids as integer literals 鈥?so this blocks new Java that wants
`R.*`, and nothing else.

## 6. The Android Gradle plugin

**AGP 9 does not build the shipped table, for three reasons, of which only one is about
`--stable-ids`:**

1. **Application identity.** The module's namespace is `com.mimikko.recovery`; its table is a
   different resource package, so it is not comparable to the shipped one at all. Measured on
   the AGP-built `app-debug.apk` that the earlier pass produced:

   ```powershell
   gradle --offline reconcileResourceTable -Paapt2Exe=<aapt2> -Ppackage=com.mimikko.recovery
   # factory_entries=7903 rebuilt_entries=5 matched=0 extra=2 missing=7900 id_mismatch=3
   ```
   The 3 mismatches are `string/a`, `string/b`, `string/c`, which the factory table puts at
   `0x7f120000`鈥揱0x7f120002` and the module at `0x7f020000`鈥揱0x7f020002` `[verified]`.
2. **Symbol generation.** Any resource link over the full set fails in R generation, per 搂5.
   AGP always generates `R`, so an AGP module carrying the frozen `res/` cannot assemble.
3. **No supported `--stable-ids` input.** AGP's link task does carry a `useStableIds` input 鈥?   the property name appears among that task's stored input properties in
   `.gradle/9.5.0/executionHistory/executionHistory.bin` of the recorded AGP 9.1.0 run 鈥?and AGP
   writes a stable-ids-formatted file to
   `app/build/intermediates/stable_resource_ids_file/debug/processDebugResources/stableIds.txt`
   (`[verified]`, five entries, `com.mimikko.recovery:string/a = 0x7f020000`). What that input is
   wired to, and whether it accepts an externally supplied file rather than the previous run's
   cache, was **not** established: the AGP 9.1.0 artifact set is absent from this host's Gradle
   cache, so the build cannot be run here:

   ```powershell
   gradle --offline -PwithAgp "-PagpVersion=9.1.0" :app:assembleDebug
   # Could not download gradle-9.1.0.jar (com.android.tools.build:gradle:9.1.0):
   #   No cached version available for offline mode
   ```
   Grade: `[unverified]`.

What is delivered instead, and does run, is the aapt2 chain itself as a Gradle task plus a gate
that can be pointed at any APK 鈥?including the AGP output 鈥?so the property "the table equals
the shipped table" is enforced by CI rather than by configuration:

| Task | Command | Result |
|---|---|---|
| `pinResourceTable` | `gradle --offline pinResourceTable -Paapt2Exe=鈥?-PandroidJar=鈥 | `result=OK`, `BUILD SUCCESSFUL` |
| `reconcileResourceTable` (pinned APK) | `gradle --offline reconcileResourceTable -Paapt2Exe=鈥?-Papk=build/resource-table/pinned-public.apk` | `7903/7903 identical`, `resource_table=MATCHES-SHIPPED` |
| `reconcileResourceTable` (AGP APK) | as in 搂6.1 | fails with the numbers above |

The second row is the acceptance criterion of this pass; the third row is the same gate
correctly refusing an APK that is not the shipped application `[verified]`.

## 7. Remaining risk

| Risk | State |
|---|---|
| The pin is only as complete as `public.xml`. A resource the shipped table carries but `public.xml` omits gets aapt2's next free id in that type. | Bounded, and measured to be benign here: the 8 such entries land on the shipped ids because aapt2 assigns them contiguously after the pinned ones. A resource inserted between them would not. Freeze the resource *set*, not only the ids. |
| Nothing here ran on a device, and no APK from this chain was installed. | Unchanged from the rest of the project; the claim is about the table, not about behaviour. |
| The `R` class for the shipped table does not exist. | Stated in 搂5. Generating it from the reconciled list is the next step, and it is not aapt2's job. |
| AGP's `useStableIds` input and its semantics. | `[unverified]` 鈥?the AGP 9.1.0 artifacts are not on this host. Settling it needs one run with `--info` to read the aapt2 command line AGP actually invokes. |

## Sources

- `archived/decoded/res/values/public.xml` 鈥?the 7,895 `<public>` entries this pass converts.
- `archived/decoded/AndroidManifest.xml` 鈥?`package="com.mimikko.mimikkoui"`, the package the
  stable-ids file is prefixed with.
- `experiments/gradle-recovery/scripts/stable-ids.py` 鈥?generator, validation rules, exit codes.
- `experiments/gradle-recovery/scripts/resource-table-reconcile.py` 鈥?the four counters and how
  each side is read (`aapt2 dump resources` for a binary table, `ElementTree` for `public.xml`).
- `experiments/gradle-recovery/scripts/resource-table-link.ps1` 鈥?the five-variant matrix.
- `experiments/gradle-recovery/reports/resource-table-reconciliation.json` 鈥?every number above,
  machine-readable, with the commands that produced it.
- `experiments/gradle-recovery/build.gradle` 鈥?`pinResourceTable`, `reconcileResourceTable`.
- `experiments/gradle-recovery/.gradle/9.5.0/executionHistory/executionHistory.bin` 鈥?the
  `useStableIds` input property and `aapt2.version 9.1.0-14792394` of the recorded AGP run.
- `experiments/gradle-recovery/app/build/intermediates/stable_resource_ids_file/debug/processDebugResources/stableIds.txt`
  鈥?the stable-ids file AGP emits.
- `<local-archive>/baseline/archived.apk` 鈥?the shipped `resources.arsc`, 7,903 entries.
- `docs/research/source-recovery-pipeline.md` 搂3.5 鈥?the claim this report completes.
- `docs/development/tool-conventions.md` 鈥?搂2 docstring form, 搂5 exit codes, 搂3 path rules.
