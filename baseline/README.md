# `baseline/` — the reference build the rebuild is measured against

`archived.apk` is the archived v19 build: the APK that `archived/decoded/` was
decoded from. It is the reference in every payload comparison this project makes, and
it is the reason the rebuild can be called entry-equivalent rather than merely
plausible.

| Property | Value |
|---|---|
| File | `archived.apk` |
| Size | 77,954,996 bytes (74.34 MiB) `[verified]` |
| SHA-256 | `a71335e7ada33b2117100389b3b8c8f33cc3e6b605e4b92252382e9c46756207` `[verified]` |
| Package | `com.mimikko.mimikkoui` |
| `versionName` / `versionCode` | `4.0.1` / `114514` — a local repack number, not an upstream release |
| Payload identity | 2020 upstream 2.7.6 bytecode, repacked in 2023, patched 19 times |
| Signer | a locally generated debug certificate (`C=US, O=Android, CN=Android Debug`), private key not in this repository |
| Entries | 2,393 |

The lineage behind that table — what came from the vendor, what was repacked locally,
what the patch line changed — is `../archived/README.md` §Lineage and
`../docs/research/version-lineage.md` §2.

## How it is used

```powershell
# The acceptance gate. ReferenceApk now defaults to this file.
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\verify-build.ps1 `
  -CandidateApk tools\build\.cache\out\v19-unsigned.apk
```

Expected result for a correct rebuild `[reported]`: 2,393 entries on the reference and
2,390 on the unsigned candidate, 0 payload content mismatches, 0 entries unique to
either side, and exactly three signature entries — `META-INF/MANIFEST.MF`,
`META-INF/ANDROIDD.SF`, `META-INF/ANDROIDD.RSA` — present only in the signed
reference. A difference anywhere else is a failure.

Two further uses:

- **Extracting the native libraries.** `lib/` in the frozen tree is exactly
  reproducible from this file; the extraction command and the ten per-file SHA-256
  values are in `../docs/development/external-assets-and-dependencies.md` §6.3.
- **Regenerating the apktool framework cache**, which is now tracked at
  `../dependencies/framework/1.apk` (`../dependencies/README.md`).

## What is deliberately not here

| Not tracked | Why |
|---|---|
| `archived-rebuilt.apk` (77,954,996 B, SHA-256 `9f381764…f49c92`) | A signed rebuild of this same tree. Equal in size to the baseline and **not** byte-identical to it; keeping both invites the mistake of comparing the rebuild with itself. Reproducible with `rebuild.ps1` plus `sign-apk.ps1`. |
| The v01–v18 patched APKs | Superseded, some of them crashing. `../docs/research/patch-history-and-defects.md` records what each one changed; the binaries are not evidence anyone needs. |
| `mother-build-app.apk` and the other intermediate repacks | Intermediate states of the patch lineage, not references. |
| Any keystore | The signing key is lost by design of this project: a rebuild is always a different application identity. `../SECURITY.md`. |

## Verifying the file

```powershell
(Get-FileHash -LiteralPath baseline\archived.apk -Algorithm SHA256).Hash.ToLower()
# a71335e7ada33b2117100389b3b8c8f33cc3e6b605e4b92252382e9c46756207
```

If the hash differs, the file is not the baseline: stop. Every equivalence claim in
`../docs/` is relative to these bytes.

## Provenance and standing

Vendor product, not this project's work. It is tracked in a **private** repository as
the reference for interoperability research, under the conditions recorded in
`../docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md` and
`../THIRD_PARTY_NOTICES.md`. Possession grants no right to redistribute it, and there
is no release, mirror or download of it anywhere.

## Sources

- `../docs/development/external-assets-and-dependencies.md` §3, §6.3 — size, hash,
  role and the extraction procedure.
- `../archived/README.md` — lineage, the repack number, the signer, and the build that
  reproduces the payload.
- `../docs/research/version-lineage.md` §2 — the five lineups and which APK is which.
- `../tools/build/verify-build.ps1` — the comparison, its default reference path and
  its exit codes.
- `../docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md` — why this
  APK is in the repository at all.
