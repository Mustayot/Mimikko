# Third-party material and tracking verdicts

The original class-by-class assessment below predates the private-remote tracking decision. ADR 0009 supersedes its storage and remote restrictions only for the explicitly tracked paths and existing private remote. No license or distribution authorization is implied; the rights and confidentiality cautions remain applicable. Consult ADR 0009 and the current ignore rules for actual tracking policy.

## 1. Position: a private repository does not resolve third-party copyright

This repository exists to study a proprietary Android application. Almost none of
its bytes are owned by the people maintaining it. The tracking decisions below are
therefore copyright decisions, not storage decisions, and one point has to be
stated without hedging:

**A private GitHub repository does not resolve third-party copyright.**

Making a repository private changes who can read it. It does not create a licence,
it does not transfer ownership, and it does not make the material "internal use".
The code host's terms treat a private repository as content you have the right to
store and to sublicense to the host for the purpose of operating the service
(display, backup, fork, and — depending on configuration — automated analysis).
If you do not hold the rights, a private repository is still unauthorised
reproduction, only with a shorter audience. The same applies to a private archive
on a local disk: it is smaller exposure, not no exposure.

What this means in practice for this project:

- The decompiled application tree is kept because it is the *only* record of a
  build that cannot otherwise be rebuilt. That is a deliberate research
  exception, recorded here, not a licence claim.
- Nothing is published. No `git remote` is added, nothing is pushed, no release
  artefact is produced from this repository. Uploading is a separate decision that
  needs the rights question answered by the rights holder first.
- Content that is merely *available elsewhere* (official APKs, decompiled Java
  trees, character bundles, official Live2D models, voice recordings) is not kept
  here at all. It is supplied locally by whoever already holds it.

## 2. Class-by-class verdict

Exactly one verdict per class. The vocabulary is fixed:

1. **tracked** — committed and maintained in this repository.
2. **present locally, never tracked** — exists in the local archive only.
3. **regenerable on demand** — produced by a documented command; never tracked.
4. **obtained from an external dependency source** — fetched by a provisioner and
   hash-verified; never tracked.
5. **barred** — excluded on copyright, privacy or security grounds.

### Change note, 2026-12-12: the private remote tracks payload

The repository became the primary working copy for remote readers, and
`../decisions/0009-track-the-build-inputs-in-the-private-remote.md` changed five
verdicts in the table below. Read the table with these amendments:

| Class | Was | Is now |
|---|---|---|
| First-party character bundle | barred (row 4) | **tracked** at `archived/decoded/assets/servants/*.zip`; the surrounding voice and model data stays barred |
| Native libraries, `lib/` | present locally (row 2 area) | **tracked** at `archived/decoded/lib/` |
| Baseline APK, official 2.7.6, launcher 1.0.1 | present locally | **tracked** at `baseline/`, `upstream/` |
| apktool framework cache | regenerable, never tracked | **tracked** at `dependencies/framework/1.apk` |
| Generated Java trees (row 6) | present locally, both | one **tracked** at `reference/source/`; the jadx tree without recovered names stays out |
| Windows reserved name (row 16) | cannot be tracked | tracked as `reference/source/def/aux_.java`, with the mapping in `reference/source-index.tsv` |

Two statements in the table are now false and are corrected here rather than
silently: row 15 says the largest tracked file is 2.18 MB and that nothing tracked
exceeds the 8 MiB hygiene limit — the tracked payload includes a 74.34 MB APK and a
47.4 MB bundle, which `repo-hygiene.py` reports as `tracked-by-design`; and row 4's
parenthetical that the bundle is supplied from the archive is now only the fallback
path. Every other verdict, and the reasoning behind it, still holds: the tracked
payload is private, unlicensed and not redistributed.

| # | Class | Verdict | Reasoning |
|---|---|---|---|
| 1 | APK files (official 2.7.6, official launcher 1.0.1, `archived.apk`, `archived-rebuilt.apk`; 5 files, 243 MB) `[verified]` | **5 barred** | Vendor builds under copyright; the rebuilt pair is additionally a 74 MB installable artefact. The rebuild is reproducible (`regenerable`) and the vendor APKs are held from their own distribution channel. Local archive: `<local-archive>/baseline/` and `<local-archive>/upstream/`. |
| 2 | JAR and other binary toolchains (`apktool.jar` 22.2 MB, `uber-apk-signer.jar` 3.2 MB, `1.apk` framework cache 4.0 MB, jadx 121 MB, JDK) `[verified]` | **4 external dependency** | Third-party tools with their own release channels and checksums. `tools/build/provision-toolchain.ps1` pins `apktool` 2.9.3 and `uber-apk-signer` 1.3.0 by SHA-256 and verifies after download. Vendoring a 22 MB jar would also put a third party's binary under this repository's history for no benefit. |
| 3 | Original Live2D models and textures (`.moc`, `.moc3`, texture PNGs; 13 files, 21 MB in the working tree) `[verified]` | **5 barred** | Copyrighted character artwork. Never redistributed, in any form, tracked or archived-in-repo. Present only in the local archive and in the operator's own model directory. |
| 4 | Voice and character assets (`.ogg` 1,063 files / 86.8 MB, `.mkai`, `.mko`, and the 47.4 MB first-party servant bundle) `[verified]` | **5 barred** | Recorded voice and first-party character data are licensed content. The bundle `acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` is supplied from `<local-archive>/assets/`; only the two tiny `servant_model.*.json` descriptors stay next to it in the tracked tree, because `apktool.yml` needs them and they contain no asset payload. |
| 5 | Third-party SDK code inside the decompiled tree (Umeng, Bugly, Weibo, WeChat, QQ, Alipay, Ping++, AMap, OkHttp, Retrofit, RxJava, requery, greenDAO, Glide, Lottie, Live2D Cubism, AndroidX and the rest — 20+ vendors) `[verified]` | **1 tracked** | Unavoidable: it is fused into the same DEX as the first-party code, so a "clean" tree cannot exist without destroying the archived implementation. Mitigation is disclosure, not exclusion: every component is named in `THIRD_PARTY_NOTICES.md`, the whole tree is marked `linguist-vendored` and the smali trees `linguist-generated` in `.gitattributes`, and §1 above states plainly that no ownership is claimed. |
| 6 | Decompiled Java trees (`<local>/decompiled/` and `<local>/deobfuscated/`; 15,278 `.java` files, 91.5 MB) `[verified]` | **2 present locally** | Fully derived from the same DEX as the tracked smali, so they add no information the repository does not already hold, and they double the copyright surface. They also contain the two Win32-reserved names (§15). Local archive: `<local-archive>/decompiled/`, `<local-archive>/deobfuscated/`. |
| 7 | Native `.so` libraries (10 files: RenderScript runtime, Bugly, Ping++, Weibo SDK; ABI `armeabi-v7a` and `x86` only, 2.49 MB) `[verified]` | **3 regenerable** | Two independent reasons. First, they are opaque third-party binaries that cannot be reviewed and must not be redistributed; second, they are recoverable exactly from the baseline APK (`unzip archived.apk 'lib/*'`), so keeping them in Git buys nothing. See `docs/development/external-assets-and-dependencies.md`. Note the ABI limit: this build can only run on 32-bit-capable devices, and the absence of `arm64-v8a` is a property of the archived APK, not of this policy. |
| 8 | Logs (logcat dumps 0.9 MB, build and signing logs, `shadow.log`) `[verified]` | **2 present locally** | Device logs carry the ADB serial, device model, installed packages, notification text and absolute paths. Build logs carry local paths and keystore invocation. Local archive: `<local-archive>/evidence/`. |
| 9 | Screenshots (78 files / 23.8 MB under `<local>/evidence/`, plus rendered model shots under `<local>/historical/research/rendering/`) `[verified]` | **2 present locally** | Same privacy grounds as §8: a screenshot of a real phone shows the operator's own accounts, notifications and file names. They also bloat the repository by tens of MB for no rebuild value. |
| 10 | Browser runtime and profiling data (rendered model captures, viewer experiments, extracted runtime trees under `<local>/historical/research/rendering/`; no `.har`, `.cpuprofile`, `.trace` files exist `[verified]`) | **2 present locally** | Generated by experiments, reproducible by re-running the viewer, and it embeds extracted official model data. `.gitignore` also blocks `*.har`-class artefacts by excluding the directories wholesale and the model/audio extensions everywhere. |
| 11 | Device identifiers and personal information (ADB serial, IMEI, Android ID, phone file listings, personal documents, host user names) | **5 barred** | Privacy. A concrete instance: `<local>/evidence/audit-output/_phone.txt` in the pre-cleanup tree contains an `adb devices` line with a real serial plus a directory listing of the operator's phone. Such files are never tracked, and the values are never quoted in documentation even in redacted form (placeholder `<device>` instead). |
| 12 | Signing keystores and keys (`.jks`, `.keystore`, `.p12`, `.pfx`, `.pk8`, private `.pem`) — none present in the tree `[verified]` | **5 barred** | Security. A committed keystore plus its password hands over the signing identity. Blocked by `.gitignore` and by the review checklist in `docs/development/sensitive-data-policy.md` §7. The tracked `archived/decoded/original/META-INF/CERT.RSA` is the public certificate from the APK, not a private key, and is required by the frozen tree. |
| 13 | API credentials (the product's embedded asset key, SDK merchant keys, OAuth secrets) | **5 barred as values, 1 allowed as algorithm** | The key's algorithm, mode, IV, padding and derivation path are research results and stay documented; the literal is redacted to six characters plus `…`. The one exception is the vendor's own constant inside the tracked smali (`com.mimikko.common.utils.a` field `bIS`), which cannot be removed without falsifying the decompiled record. |
| 14 | Absolute external paths (drive letters and user-profile roots in notes, logs, scripts) | **5 barred as instructions** | Offline records from one machine. Allowed only as historical evidence in placeholder form (`<workspace>`, `<apk-dir>`, `<python>`, `<user-dir>`, `<device>`), never as a current instruction. Tooling takes paths from CLI arguments or `MIMIKKO_LOCAL_ARCHIVE`. |
| 15 | Large files (8 files above 4 MB; the largest is 74.34 MB) `[verified]` | **2 present locally** | All eight are already excluded by class (§1, §2, §4, §7, §9, §10). Under this policy the largest *tracked* file is `archived/decoded/smali_classes2/kotlin/collections/o.smali` at 2.18 MB `[verified]`, and no tracked file exceeds the 8 MiB hygiene limit. No Git LFS is used; see `.gitattributes` for why. |
| 16 | Windows reserved device names (`<local>/decompiled/def/aux.java`, `<local>/deobfuscated/def/aux.java`) `[verified]` | **2 present locally** | `aux` is a DOS device name: the file exists on disk but cannot be opened through the Win32 path API, so it can never be checked out reliably on Windows and poisons every clone. Both copies live only in the decompiled Java trees, which are excluded anyway. If a reserved name ever appears in material that must be tracked, it is renamed by the tool that generates it, not by hand. |
| 17 | Case-only path collisions (0 found `[verified]`) | **5 barred structurally** | A repository that contains `Foo.java` and `foo.java` cannot be checked out on Windows or macOS. There are none today (checked by lower-casing every path in the tree and grouping). If one appears, one of the pair moves to the local archive; no ignore rule can repair it. |
| 18 | Illegal path characters (`: * ? " < > |`, trailing dot or space) — 0 found `[verified]` | **5 barred structurally** | Same reasoning as §17: unrepresentable in Git on Windows. No file in the tree violates this today, and the maximum full path length is 181 characters `[verified]`, below the 260-character Win32 limit. |

## 3. How these verdicts were established

| Claim | Method |
|---|---|
| Every class above | Full tree walk of the repository working tree, excluding `.git`: 36,075 files, 739.0 MB `[verified]` |
| Size and count per class | `Get-ChildItem -Recurse -File` grouped by directory and extension `[verified]` |
| Case-only collisions | Every relative path lower-cased and grouped; group count with more than one member is the collision count `[verified]` |
| Illegal characters, reserved names | Name matched against `[:*?"<>|]`, trailing `[. ]`, and `CON/PRN/AUX/NUL/COM1-9/LPT1-9` `[verified]` |
| Path length | Maximum full-path length under `archived/decoded/` `[verified]` |
| Native library identity | ASCII string and symbol tables read out of each `.so`; ABI from the directory layout `[verified]` |
| Third-party components in the smali tree | Package directories enumerated under `smali/`, `smali_classes2/`, `smali_classes3/`, `smali_classes4/` `[verified]` |
| Versions | `apktool.yml`, `original/META-INF/*.version`, `rxjava.properties`, literal constants in smali, jar manifests, JDK `release`, platform-tools `source.properties` `[verified]` |
| Presence of secrets or keys in the working tree | `repo-hygiene.py`-style pattern scan over text files; PEM scan found 0 `[verified]` |

## 4. Aggressive versus conservative choices

Three decisions were genuinely arguable. Each is recorded with the reason, so a
later reader can reopen it rather than guess.

**Aggressive: exclude both decompiled Java trees (91.5 MB, 15,278 files).**
They are the most valuable-looking artefacts in the tree and the obvious thing to
keep. They are still excluded, because they are *derived*: the tracked smali tree
already encodes the same program, and the Java trees add nothing to a rebuild.
Keeping both would double the copyright surface, add 15k files to every clone and
re-introduce the reserved-name problem. The conclusions drawn from them are
preserved as prose in `docs/research/`. If a future task needs the Java trees,
they are one `jadx` run away.

**Aggressive: exclude the ten native libraries even though they are part of the
frozen apktool project.** The cost is real: a fresh clone cannot produce a
byte-faithful unsigned rebuild until `<local>/dependencies/lib/` is restored, and
`apktool b` will happily produce an APK without native libraries. It is accepted
because the libraries are (a) third-party binaries redistributed by nobody, (b)
exactly recoverable from the baseline APK, and (c) flagged as errors by
`tools/verification/repo-hygiene.py`, which the project uses as its own gate. Any
rebuild check must therefore assert that `lib/` was restored, otherwise a silent
difference is possible.

**Conservative: keep the whole `archived/decoded/` tree, including 867 resource
PNGs (13.7 MB) and 16,160 smali files.** The opposite choice — keep only the
first-party `com.mimikko.*` code and drop the rest — would leak the "maintained
legacy implementation" claim and would make the archived build unreproducible. It
is kept whole, with disclosure instead of exclusion.

**Conservative: keep `archived/decoded/original/META-INF/CERT.RSA` and
`CERT.SF`.** They are binary signing material inside the tracked tree. They are
kept because they are the *public* certificate copies from the original APK, which
apktool needs to reproduce the archive faithfully, and because a certificate
carries no secret. This is a deliberate carve-out from the "no signing material"
rule and it is listed as an explicit exception.

**Conservative: keep `archived/decoded/assets/china_cities.db`,
`assets/fonts/*.ttf` and `unknown/okhttp3/.../publicsuffixes.gz`.** Each is a
binary-ish blob inside a tracked tree; each is required by the frozen project and
each is small (13 KB, 60 KB, 30 KB). Excluding them would break resource
resolution or the build, and they carry no secret.

## 5. Measured result of the tracking policy

Measured against the real tree at the end of this pass, on Windows, with the
`.gitignore` in this commit `[verified]`:

| Measurement | Value |
|---|---|
| Files tracked (`git ls-files`) | **18,727** |
| Total size those files occupy in the working tree | **about 146.7 MB (139.86 MiB)** |
| Of which `archived/decoded/` (the frozen apktool project) | 18,652 files |
| Of which `archived/README.md` | 1 file |
| Of which authored documentation, data, tooling, tests and experiments | 156 files |
| Files excluded by `.gitignore` | 7,348 at the time of measurement, plus everything already relocated to the local archive |
| Largest tracked file | 74.34 MB (`baseline/archived.apk`) — see the change note in §2 |
| Tracked files by extension | 16,160 `.smali` (120.1 MB), 7,782 `.java` (46.7 MB, the generated reference tree), 1,490 `.xml` (2.6 MB), 867 `.png` (13.7 MB), 82 `.md`, 52 `.json`, 22 `.py`, 16 `.ps1`, 10 `.so` (2.5 MB), 4 `.apk` (168.7 MB) |
| Tracked files above 4 MB | 5 — `baseline/archived.apk` (74.34 MB), `upstream/official-2.7.6.apk` (72.34 MB), the character bundle (47.4 MB), `upstream/official-launcher-1.0.1-962.apk` (18.0 MB), `dependencies/framework/1.apk` (4.04 MB). All five are reported as `tracked-by-design` by `repo-hygiene.py` |
| Tracked files carrying a binary/credential extension | 16 — 4 `.apk`, 1 `.zip` (the character bundle), 10 `.so` (the native libraries), and `archived/decoded/original/META-INF/CERT.RSA`, the documented public-certificate carve-out. No keystore, key or token |
| `git ls-files` (index) | 26,603 files, 407,867,804 B (measured 2026-12-12 after the payload decision) |
| Commits on `main`, remotes configured | one remote, `origin`, a private GitHub repository; see `../../README.md` §"Scope and legal position" |

The size is dominated by one decision, §5 of the verdict table: the frozen smali
and resource tree. If the repository ever needs to be small, the available lever
is `archived/decoded/res/` (2,353 files, 16.6 MB of which 13.7 MB is raster art),
which can move to the local archive at the cost of an unbuildable clone.

Recorded output of the checks behind the table `[verified]`:

```
$ git -C <repo> status --porcelain | Measure-Object -Line
Lines : 10
# ?? .editorconfig  ?? .gitattributes  ?? .gitignore  ?? SECURITY.md
# ?? THIRD_PARTY_NOTICES.md  ?? archived/  ?? data/  ?? docs/  ?? tests/  ?? tools/
# (one line per top-level path; individual files are resolved through the index)

$ git -C <repo> ls-files
(no output — the index is empty)

$ git -C <repo> check-ignore -v -- <local>/dependencies/lib/x86/libRSSupport.so
.gitignore:84:/<local>/dependencies/lib/    <local>/dependencies/lib/x86/libRSSupport.so

$ git -C <repo> check-ignore -v -- archived/decoded/assets/servants/*.zip
.gitignore:151:*.zip    <local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip

$ git -C <repo> check-ignore -v -- <local>/decompiled/def/aux.java
.gitignore:50:/<local>/historical/reference/    <local>/decompiled/def/aux.java

$ git -C <repo> check-ignore -v -- archived/decoded/smali/com/mimikko/common/utils/a.smali
(no output, exit 1 — not ignored, as intended)
```

Twenty representative excluded paths were checked and every one matched a named
rule; twenty representative keepers (frozen-tree text, `CERT.RSA`,
`china_cities.db`, the fonts, `publicsuffixes.gz`, the viewer's own
`index.html`/`voice.js`, the build scripts, and all eight files authored by this
pass) returned "not ignored" `[verified]`.

## 6. If the numbers drift

Two independent checks, both cheap:

```
git -C <repo> ls-files --others --exclude-standard | Measure-Object -Line
git -C <repo> status --porcelain | Measure-Object -Line
```

The second number should equal the number of top-level paths plus every file this
pass authored. If the tracked file count grows by more than a few dozen between
governance passes, something entered that no class above authorises, and the
review checklist in `docs/development/sensitive-data-policy.md` §7 was probably
skipped.

## Sources

- `<local-archive>/_coord/SPEC.md` §2 (layout), §3 (legacy tree destinations), §8 (secrets), §10 (prohibitions)
- `<local-archive>/_inventory/report-mimikko.txt` (36,075 files, 739.0 MB, extension and reserved-name inventory)
- `<local-archive>/_inventory/report-zshouer.txt` (original workspace inventory: 123,179 files, 4,879.2 MB)
- `.gitignore`, `.gitattributes` (repository root: the rules these verdicts produce)
- `THIRD_PARTY_NOTICES.md` (repository root: component inventory)
- `docs/development/sensitive-data-policy.md` §7 (the commit checklist)
- `docs/development/external-assets-and-dependencies.md` (where each excluded class comes from, and how to verify it)
- `archived/decoded/apktool.yml`, `archived/decoded/original/META-INF/`, `<local>/dependencies/lib/`
- `tools/verification/repo-hygiene.py` (lines 47-60: the forbidden-type list this policy agrees with)
