# Evidence index

An index of the raw evidence that is deliberately kept out of Git: what exists, what
each item supports, where it lives now, where it will live, and how to regenerate it.

Pass date: 2026-12-12. Evidence tags per SPEC §5.

## 1. Conventions

| Placeholder | Means |
|---|---|
| `<repo>` | this repository's working tree |
| `<workspace>` | the original read-only historical workspace this project was migrated from |
| `<local>` | the out-of-Git local archive that holds everything excluded from this repository |
| `<device>` | the physical phone used for on-device work |

**Planned move.** The lead will relocate `<local>/evidence/**` — screenshots, runtime logs
and audit dumps — plus all other binary/log evidence out of Git and into
`<local>/evidence/`. The mapping is one-to-one: `<local>/evidence/<sub>/<file>` becomes
`<local>/evidence/<sub>/<file>`. That directory exists and is currently empty
`[verified]`. Every path below is given in both forms so the index survives the move.

Rule that governs the split: **analysis conclusions go in Git; the raw bytes they rest
on do not.** Anything that can be regenerated from `<workspace>` or from the APK stays
out of Git. Anything that is the only copy of a fact is listed here and must not be
deleted (SPEC §6).

## 2. Where the evidence came from

Almost all of it is the output of a scripted audit harness that lived in the original
workspace at `<workspace>/.workbuddy/audit/`. That directory holds **86 files: 52
Python scripts plus 34 outputs** `[verified]`.

78 of those outputs were copied into `<repo>/<local>/evidence/` and re-organised into four
subdirectories `[verified]`. Two categories were deliberately left behind:

- **the 52 scripts**, which are provenance rather than evidence;
- **`_ui3.xml`**, an additional UI-hierarchy dump that was not carried over
  `[verified]` — it exists only in `<workspace>/.workbuddy/audit/_ui3.xml`.

## 3. Inventory

### 3.1 Screenshots — `<local>/evidence/screenshots/` → `<local>/evidence/screenshots/`

7 files, 10.85 MB. On-device captures of the assistant and desktop surfaces.

| File | Supports | Original source |
|---|---|---|
| `01_after_launch.png` | the app launches and renders a desktop after install | `<device>` capture, stored in `<workspace>/.workbuddy/audit/` |
| `02_myservant.png` | the assistant page opens and shows servant, level, outfit, language | same |
| `10_home.png`, `11_dash.png` | home screen and drawer states | same |
| `12_appearance.png` | the outfit/colour page renders | same |
| `20_launch.png`, `21_myservant.png` | later captures after the preview-image and crash fixes | same |

Regenerate: `shot.py` and `ui.py` in the audit harness drive `adb shell screencap` and
`uiautomator dump`.

### 3.2 Runtime logs — `<local>/evidence/runtime-logs/` → `<local>/evidence/runtime-logs/`

21 files, 3.60 MB. The primary evidence for anything behavioural.

| File | Supports |
|---|---|
| `diag1.txt` (154 KB), `diag2.txt` | the long diagnostic logcat session that produced the network-failure root cause; contains `android_getaddrinfo failed: EPERM` |
| `t9_logcat.txt`, `t9_logcat_raw.txt`, `t9_verify.txt` | round T9 of the appearance/outfit debugging |
| `t10_logcat.txt`, `t10_logcat_raw.txt`, `t10_verify.txt`, `t10_home.txt`, `t10_home.png`, `t10_screen.png` | round T10: the appearance crash and its fix |
| `now_crash.txt` | a captured crash stack |
| `logcat_after_t8.txt`, `logcat_after_t8_utf8.txt` | post-fix verification; the `_utf8` variant is the de-mojibaked copy |
| `smoke.txt`, `smoke_home.xml`, `smoke_appearance.xml`, `smoke_appearance.png` | a smoke pass: launch, home hierarchy, appearance hierarchy |
| `ui_home.txt`, `ui_home.xml`, `ui_nodes.txt` | UI hierarchies used to locate view ids |

Regenerate: `adb logcat -d --pid=<pid> -v time > file.txt` and
`adb shell uiautomator dump`. The T9/T10 rounds can be replayed by rebuilding the
corresponding version from `<workspace>` and reinstalling.

Note on encodings: several `.txt` dumps are GBK-encoded, which is why UTF-8 variants
exist for two of them. Read them with the correct codec or they look like noise.

### 3.3 Audit output — `<local>/evidence/audit-output/` → `<local>/evidence/audit-output/`

33 files, 9.07 MB. Machine output of the provenance and deobfuscation audits, plus
before/after screen captures of each UI state investigated.

| Group | Files | Supports |
|---|---|---|
| official-vs-mother comparison | `_diff.txt`, `_diff2.txt`, `_detail.txt`, `_cmp.txt`, `_lineage.txt`, `_vers.txt` | the 2,423-entry / 8-difference result and the 28-APK lineage scan behind `docs/research/version-lineage.md` §4.2 and the permission history |
| v19 build comparison | `_v19_new.txt`, `_phone.txt` | the v18 → v19 entry-level diff and the device-side `dumpsys` permission dump |
| deobfuscation audits | `tree_audit.json` (116 KB), `tree_audit2.json` (45 KB), `coverage.json` (60 KB), `regress.json`, `rewrite_damage.json`, `doc_fail.json`, `final_gate.txt` | the shadow-tree completeness and class-name-mapping results recorded in `<local>/historical/research/deobfuscation/反混淆交付自检报告.md` |
| UI state captures | `_home.png`, `_back.png`, `_servant.png`, `_s1.png`, `_s2.png`, `_s3.png`, `_call1.png`, `_t_level.png`, `_t_nick.png`, `_t_xchg.png`, `_w_lang.png`, `_w_news.png`, `_w_shop.png`, `_w_sign.png`, `_w_wp.png` | the per-screen failure states: level row greyed out, nickname toast, exchange with no reaction, store error page, wallpaper spinner, announcement `ERR_CACHE_MISS`, language verification failure |
| UI hierarchies | `_ui1.xml`, `_ui2.xml`, `_live.xml` | view-id and text evidence for the same screens |

`_ui3.xml` is the one audit output that was **not** copied into `<repo>`; it exists only
at `<workspace>/.workbuddy/audit/_ui3.xml`. `[verified]`

Regenerate: the `_diff*.txt` / `_detail.txt` / `_cmp.txt` / `_lineage.txt` / `_vers.txt`
set comes from `diff_official.py`, `diff2.py`, `detail.py`, `cmp_official.py`,
`scan_all.py`, `vers.py`; the audit JSONs come from `audit_tree.py`, `audit_tree2.py`,
`audit_regress.py`, `audit_damage.py`, `audit_docs.py`, `audit_final.py`,
`verify_shadow.py`.

### 3.4 Notes — `<local>/evidence/notes/` → `<local>/evidence/notes/`

17 files, 0.30 MB. Working notes that record intermediate measurements.

| File | Supports |
|---|---|
| `cmp_t5_t9.txt` (96 KB) | a large structural comparison between two build rounds |
| `diff_detail.txt` (23 KB), `diff_decoded.txt` | decoded-tree differences |
| `skin_urls.txt` (14 KB), `skin_urls_run.txt` | the outfit/skin URL surface extracted from the dex |
| `cdn_formula.png`, `cdn_formula_big.png` | screenshots of the CDN manifest page |
| `cdn_probe.txt` | CDN reachability probe output |
| `catalog_report.txt` | the servant package catalogue (`actions.json` inventory: 404 lines) |
| `bid_compare.txt` | comparison of the guard class across builds — relevant to the stale-dex incident |
| `build_dir.txt` | contents of the apktool build directory, the artefact of the stale-dex bug |
| `unpack_status.txt`, `verify_pack.txt`, `verify_pack_run.txt`, `verify_t9.txt` | asset-package unpacking and verification attempts |
| `ws_now.txt` | a workspace snapshot |

### 3.5 Provenance and build records already inside Git

These are small text files and belong in Git because they are evidence *and* conclusion:

| File | Supports |
|---|---|
| `<local>/baseline/build.log` (477 B), `sign.log` (113 KB), `sign-embedded.log` (5.4 KB) | how `archived-rebuilt.apk` was produced and signed — the only record of the second debug key |
| `<local>/upstream/official-2.7.6/说明.txt` (1.8 KB) | provenance note for the official 2.7.6 copy |
| `<local>/historical/research/upstream/notes/01_母本_说明.txt`, `02_版本_说明.txt`, `03_非版本产物_说明.txt` | provenance and identity notes for the mother build and the numbered versions |

`sign.log` is 113 KB of verbose signer output; it is in Git because it is text and it
records the certificate chain used. If the lead prefers to keep Git small, it is a
candidate for moving to `<local>/evidence/` with a pointer left behind. `[inferred]`

### 3.6 Inventories at `<local>/_inventory/` (already outside Git)

11 files, kept outside the repository because they are large TSVs.

| File | Content | Supports |
|---|---|---|
| `report-mimikko.txt` | per-directory and per-extension census of `<repo>` | the file counts quoted across the research documents, including the empty-file list and the two `aux.java` reserved-name entries |
| `report-zshouer.txt` | the same for `<workspace>` | the claim that the original workspace was not modified |
| `mimikko-files.tsv` (2.6 MB), `zshouer-files.tsv` (10.0 MB) | path / size / mtime / hash per file | migration integrity |
| `zshouer-baseline.tsv` (14.1 MB) | pre-migration manifest of `<workspace>` | proves the source tree was untouched |
| `dirs-reference.txt`, `dirs-research.txt`, `dirs-tools.txt` | directory trees | navigation |
| `research-contents.txt` (49 KB) | one line per research file | quick orientation over the 1,227 research files |
| `tools-list.txt` (36 KB) | one line per tool script | tooling triage |
| `analyze.py` | generates the reports above | regeneration |

Regenerate: `python <local>/_inventory/analyze.py`.

## 4. Evidence that is *not* evidence and must stay out of Git

| Category | Why | Where it may live |
|---|---|---|
| official APKs (2.7.6, launcher 1.0.1) | third-party binaries; no licence, private remote only | **tracked** at `../../upstream/` since ADR `../decisions/0009-track-the-build-inputs-in-the-private-remote.md`; the archive copies remain in `<local>/upstream/` |
| the baseline APK | the reference of every comparison | **tracked** at `../../baseline/archived.apk` |
| the mother build and the 19 historical versions | same, plus they are the only copies | `<local>/baseline/`, `<local>/historical/` |
| jadx tree (7,639 files) | derivative of third-party code, and enormous; adds nothing over the tracked tree except the obfuscated identifiers, which `../../data/mappings/` already carries | `<local>/decompiled/` |
| deobfuscated Java tree (7,639 files) | same, but it is the readable one | **tracked** at `../../reference/source/`; the archive copy remains in `<local>/deobfuscated/` |
| servant model/voice package and extracted audio | third-party art and audio | `<local>/assets/` — the encrypted character bundle itself is **tracked** inside `archived/decoded/assets/servants/`; the extracted models and the 1,063 voice files are not |
| `apktool.jar`, `uber-apk-signer.jar`, framework `1.apk` | external dependencies; the jars are provisioned and hash-checked, the framework cache is regenerable | jars in `<local>/dependencies/` and the provisioner cache; framework **tracked** at `../../dependencies/framework/1.apk` |
| the debug keystore | credential material; must never be committed | nowhere in Git |

## 5. Reproduction recipes

All commands are illustrative; paths resolve through the placeholders of §1.

```bat
:: rebuild the frozen baseline (needs JDK 17 on PATH or JAVA_HOME)
cd /d <repo>\archived && rebuild.cmd

:: re-derive the official-vs-mother entry diff
python <workspace>\.workbuddy\audit\diff_official.py

:: re-derive the 28-APK lineage scan (versionName / versionCode / permissions / signer)
python <workspace>\.workbuddy\audit\scan_all.py

:: re-derive the Retrofit endpoint surface (the persisted list is empty, see §6)
python <workspace>\.workbuddy\audit\probe.py

:: re-run the shadow-tree and mapping audits
python <workspace>\.workbuddy\audit\audit_tree2.py
python <workspace>\.workbuddy\audit\audit_regress.py
python <workspace>\.workbuddy\audit\verify_shadow.py

:: re-export the voice package and its audition page
python <workspace>\.workbuddy\audit\export_voice.py

:: capture a screen and its hierarchy
adb shell screencap -p /sdcard/s.png && adb pull /sdcard/s.png
adb shell uiautomator dump && adb pull /sdcard/window_dump.xml

:: capture a silent failure
adb logcat -d --pid=<pid> -v time
```

The two measurements this pass performed from scratch — the per-version DEX digest
sweep and the official-versus-v19 smali diff — are reproduced by
`<local>/_scratch/B2/dex_history.py` and `<local>/_scratch/B2/smalidiff.py`. Both read
only from `<workspace>` and `<repo>` and write only into the scratch directory.

## 6. Known traps when reading this evidence

1. **`<local>/historical/research/network/legacy/retrofit_endpoints.txt` is 0 bytes** `[verified]`. A
   planning document lists "the Retrofit endpoint list" as an existing result; the file
   that was supposed to hold it is empty. The list has to be re-scanned from the smali.
   Do not treat the file's existence as evidence of a result.
2. **`def/aux.java`** in the jadx tree is a DOS reserved device name, and the tracked
   re-named tree carries it as `def/aux_.java` for that reason
   (`../../reference/README.md`). Win32 path APIs
   report the file as missing; it is present and readable through .NET IO or Python.
   Two such files exist `[verified]`.
3. **GBK-encoded logs.** Several `.txt` dumps will render as mojibake if read as UTF-8.
   Prefer the `_utf8` variants where they exist.
4. **`_cmp.txt` is 67 KB of single-line records.** It is a machine dump, not prose; grep
   it rather than reading it.
5. **Screenshot filenames are not versioned.** `10_home.png` and `20_launch.png` come
   from different build rounds; the round is recorded in the accompanying `.txt`, not in
   the filename.
6. **The audit harness's own tooling had a real bug.** `axml.py` (and the `cmp_official.py`
   derived from it) originally read the AXML string pool at the wrong offset, which made
   every permission count zero. Both were fixed in place; if you reuse them, keep the
   fix. `[reported]`

## 7. What this index does not cover

- Evidence for the 4.x line: the source APK is gone, so its "evidence" is a set of text
  dumps and extracted assets listed in `docs/research/upstream-newline-study.md` §2.
  Those live under `<local>/historical/research/`, not under `<local>/evidence/`, and they are *derived*
  material, not raw captures.
- On-device evidence for anything after v19: none exists. No build was installed after
  v19, and none was installed this pass.

## Sources

- `<repo>/<local>/evidence/**` (78 files, 23.82 MB — four subdirectories)
- `<workspace>/.workbuddy/audit/` (86 files: 52 `.py` scripts + 34 outputs)
- `<local>/_inventory/` (11 files), `<local>/_inventory/report-mimikko.txt`
- `<local>/evidence/` (exists, empty — the future home of the raw evidence)
- `<repo>/<local>/baseline/build.log`, `sign.log`, `sign-embedded.log`
- `<repo>/<local>/upstream/official-2.7.6/说明.txt` (official 2.7.6 provenance note)
- `<repo>/<local>/historical/research/upstream/notes/01_母本_说明.txt`, `02_版本_说明.txt`, `03_非版本产物_说明.txt`
- `<repo>/<local>/historical/research/network/legacy/retrofit_endpoints.txt` (0 bytes)
- `<repo>/<local>/historical/research/deobfuscation/反混淆交付自检报告.md` (`deobfuscation delivery self-check`, §4)
- `<repo>/<local>/decompiled/def/aux.java`, `<repo>/<local>/deobfuscated/def/aux.java`
- `<workspace>/旧版线_4.0.1/01_文档/`, `<workspace>/新版线_4.4.2/`, `<workspace>/兽耳语音包/` (material referenced by the moved evidence)
- Scratch: `<local>/_scratch/B2/dex_history.py`, `<local>/_scratch/B2/smalidiff.py`, `<local>/_scratch/B2/apkcmp.py`
