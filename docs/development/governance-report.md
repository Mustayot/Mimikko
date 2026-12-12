# Governance report

Historical snapshot from the initial governance pass. Its exclusion rules, counts and results describe that earlier state, not the current checkout. For current tracking use [ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md); for current engineering policy use [ADR 0010](../decisions/0010-engineering-foundation.md). Preserve the recorded measurements rather than silently updating them.

What this pass changed, measured rather than asserted. Pass date 2026-12-12.

## 1. Final directory structure

```
Mimikko/                       18,727 tracked files, 139.9 MB
├── archived/
│   ├── decoded/               18,652 files — the frozen v19 apktool project
│   └── README.md
├── docs/
│   ├── architecture/          6 documents
│   ├── research/              9 documents
│   ├── development/          11 documents
│   └── decisions/             6 decision records
├── data/
│   ├── mappings/              5 files — class-name map, index, keyword index, rules
│   └── contracts/             6 files — endpoints, beans, status codes, asset formats
├── tools/
│   ├── build/                 5 files — provision, rebuild, sign, verify
│   ├── analysis/              5 files — apk-inspect, dex-query, smali-index,
│   │                          servant-pack, deobfuscation-map
│   ├── device/                2 files — adb-probe, device-smoke
│   ├── assets/                4 files — live2d-serve, viewer shell, voice runtime
│   └── verification/          2 files — repo-hygiene, apk-diff
├── tests/build/               4 files — structural and comparator checks
├── README.md  AGENTS.md  CONTRIBUTING.md  SECURITY.md  THIRD_PARTY_NOTICES.md
└── .gitignore  .gitattributes  .editorconfig
```

## 2. Size and file counts

| Measure | Before | After |
| --- | --- | --- |
| Files in the repository directory | 36,075 | 18,727 |
| Size of the repository directory | 739.0 MB | 139.9 MB |
| Directories | 2,694 | 531 |
| Empty directories | 0 | 0 |
| Files in the out-of-Git local archive | — | 17,725 (736.4 MB) |
| Files in the read-only original workspace | 123,179 (4,879.2 MB) | 123,179 (4,879.2 MB) |

The original workspace was verified unchanged by a full path, size and
modification-time comparison: 0 missing, 0 added, 0 size changes, 0 timestamp
changes `[verified]`.

## 3. Retained technical research

- Version genealogy of four distinct artefacts (official 2.7.6, the re-signed
  mother build, the frozen v19 baseline, the newer 4.x line) with identity
  evidence for each — and the correction that the claim "no historical version
  ever modified the DEX" is false: every v01–v19 generation changed at least one
  DEX, and twelve smali files in the official 2.7.6 build carry patches.
- The Live2D question is closed: no native library belongs to the rendering
  stack, which is pure-Java Cubism 2.x. The ten `.so` files are Bugly, Ping++,
  the AOSP RenderScript pair and the Weibo SDK; two of them are unreachable dead
  weight.
- The assistant page defect: `aye()` and `ayb()` share one empty-`RewardInfo`
  dependency, but `axU()` fails on a separate unreachable exchange call. The
  earlier "one stub fixes all three" conclusion is two-thirds right.
- Class-name recovery measured at 3,645 of 4,219 classes (86.39 %), including the
  three classes that are only recoverable through the `.class` descriptor.
- Interface surface re-counted: 116 HTTP annotations, 109 distinct paths, 102
  under `client/*`; 22 servant bean classes with the upstream spelling bugs
  (`NicekNames`, `nicekName`) preserved verbatim.
- Asset formats: legacy bundle AES-128-CBC / zero IV / PKCS#7 (732 of 733
  payloads decrypt; `cover/*.png` is plaintext), newer line AES-CTR, and
  `meta.mko` / `.mkai` identified as protobuf rather than encrypted.

## 4. Documents

Merged and rewritten into `docs/`: 34 Chinese working notes, planning documents,
diagnostics and hand-over files became 32 English documents organised by
technical theme. Nine research documents absorb material that previously
overlapped; three contradictions between prior documents were resolved with the
losing claim recorded.

Deleted as superseded, with the originals kept in the local archive: the
zero-byte Retrofit endpoint dump, the numberless status-constant dump, a
UTF-16LE URL dump, a bean dump that reported two of its own beans as missing, the
deobfuscation keyword table whose premise (Chinese UI strings live in code) is
false, and the historical AI hand-over and prompt files.

## 5. Tools

228 scripts from the research phase were reviewed individually. 19 entry points
were kept or rewritten; the remaining 228 (including the 19 that were replaced)
were relocated to the local archive with their paths preserved.

New capability added during the pass: `tools/analysis/deobfuscation-map.py`,
which regenerates the class-name map (verified to reproduce the shipped file
exactly) and rebuilds the deobfuscated shadow tree. Its predecessor scripts were
hardcoded to the old workspace and are archived.

Verification status is recorded per tool in `tools/README.md`. Three device- and
browser-dependent paths remain `[unverified]` because this environment has no
device and no browser.

## 6. Archived integrity

| Check | Result |
| --- | --- |
| Sampled per-file SHA-256 against the source tree | 400 of 400 identical `[verified]` |
| Clean rebuild | exit 0, 77,765,294 B, apktool 2.9.3 on Temurin JDK 17.0.20.1 |
| Entry comparison against the baseline APK | 2,393 reference / 2,390 unsigned candidate, 0 payload content mismatches, the 3-entry gap is exactly the signature block |
| Determinism | two independent rebuilds produced identical payloads |
| Negative control | baseline vs the official 2.7.6 build reported 4,658 differences |
| Signing | a freshly generated out-of-repository keystore produces a package whose v1/v2/v3 signatures verify |

Behaviour is unchanged. The archived tree contains no modification introduced by
this pass.

## 7. Build and test results

`tests/build/run-all.ps1` exits 0: 57 structural checks, 11 comparator checks and
one documented skip (the excluded native libraries are not staged in). Both
suites run offline with no JDK, network or device.

`tools/verification/repo-hygiene.py` exits 0 with 0 errors and 0 warnings on the
tracked tree. It reports 878 findings as `vendored`: all of them are inside
`archived/decoded`, which cannot be cleaned without falsifying the record.

## 8. Git

| Measure | Value |
| --- | --- |
| Tracked files | 18,727 |
| Tracked size | 139.9 MB |
| Largest tracked file | 2.18 MB |
| Tracked binaries | 1 — the public signing certificate `CERT.RSA` |
| Commits | 1, on `main` |
| Remotes | none configured, nothing pushed |

## 9. Local archive

`<local>/` — 17,725 files, 736.4 MB, outside Git and outside the
repository directory:

| Directory | Content |
| --- | --- |
| `upstream/` | official 2.7.6, the official pure-launcher 1.0.1, the mother build |
| `baseline/` | `archived.apk`, `archived-rebuilt.apk` and the historical build logs |
| `decompiled/` | the 7,639-file jadx tree |
| `deobfuscated/` | the 7,639-file deobfuscated shadow tree |
| `assets/` | character bundle, voice export, modern-line extraction, Live2D models, rendering samples |
| `evidence/` | screenshots, runtime logs, audit output |
| `historical/` | former research notes, planning and diagnostic documents, 228 superseded scripts, the retired build scripts |
| `dependencies/` | apktool, uber-apk-signer, the apktool framework, the ten native libraries, the generated debug keystore |
| `_inventory/`, `_coord/`, `_scratch/` | the pass's own manifests, specification and small reproducible scripts |

## 10. Third-party material

`THIRD_PARTY_NOTICES.md` inventories every third-party component that is actually
present, states that the `com.mimikko.*` code and resources are proprietary
material decoded from a third-party application, and states plainly that a
private repository does not resolve the copyright question. No component's
licence is asserted without evidence.

## 11. Parallel execution

Six sub-agents ran in parallel with disjoint write scopes — legacy implementation
and build chain, architecture documentation, research consolidation, structured
data and deobfuscation, tooling, and Git governance — followed by one sequential
pass for the engineering standards and decision records, which had to describe
the finished repository rather than a plan. The lead owned the directory
standard, all moves and deletions, cross-document reconciliation, and final
acceptance.

Two sub-agent findings required the lead to override a sub-agent: the native
library attribution (a RenderScript pair, not a SQL query bridge) and the
decision to treat findings inside the frozen tree as `vendored` rather than as
policy violations.

## 12. Open issues

1. No on-device verification was performed. Everything about runtime behaviour
   is `[inferred]`; the offline-surrogate design has never been proven on
   hardware.
2. `provision-toolchain.ps1`'s download path could not be exercised: this host
   has no outbound network, so the SHA-256 pins were computed from local bytes
   and the upstream URLs are `[unverified]`. The platform-tools archive hash is
   not pinned.
3. All scripts were verified on Windows PowerShell 5.1 only; PowerShell 7 is not
   installed here.
4. The historic signing key is lost, so a rebuilt package can never update an
   existing installation in place.
5. A bare clone cannot build until `-StageAssets` restores the excluded inputs.
   This is a deliberate trade-off, recorded as
   `docs/decisions/0004-non-distributable-inputs-come-from-a-local-archive.md`.
6. The regenerated shadow tree differs from the legacy one in which member of a
   duplicate-name group keeps the plain name (about 75 classes) and in two
   classes that get no plain-name file. The class-name map itself reproduces
   exactly.
7. Whether an HTTP-layer surrogate actually revives the assistant page remains
   `[inferred]`.

## Sources

- `README.md`, `AGENTS.md`, `docs/decisions/`, `docs/development/known-limitations.md`
- `tests/build/`, `tools/verification/`, `tools/build/`
- `<local>/_inventory/` (the pass's file manifests and measurements)
- `<local>/_coord/MOVE-PLAN.md`, `<local>/_coord/SPEC.md`
