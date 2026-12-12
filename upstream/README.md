# `upstream/` — the two official vendor samples

Two unmodified vendor builds, kept because nothing can regenerate them and because
two research questions in `../docs/research/` are answered by comparing against them:
what actually changed between the official 2.7.6 release and the archived v19 repack,
and how the plug-in launcher variant of 2020 relates to the full application.

| File | What it is | Size | SHA-256 |
|---|---|---|---|
| `official-2.7.6.apk` | The official 兽耳桌面 2.7.6 release, the upstream of the whole patch lineage | 75,853,825 B (72.34 MiB) `[verified]` | `3f556a60d6298db063e6fab71b661fd58ae9f96e6a94be515ed6771a0ab64f1e` `[verified]` |
| `official-launcher-1.0.1-962.apk` | The official MimikkoUI 纯净版 launcher 1.0.1-962, the standalone plug-in launcher | 18,874,747 B (18.0 MiB) `[verified]` | `497a78f300a518dcf4d76dbb108489012219a70784a8bb100245fc2e666f7b34` `[verified]` |

Both files were named in Chinese in the local archive
(`兽耳桌面_官方原版_2.7.6.apk`, `MimikkoUI纯净版_官方原版_1.0.1-962.apk`). The ASCII names
exist so that a reader on any platform, and any tool that builds URLs from paths,
can address them; the hash and the table above are what identify the file, not the
name.

## What each one is for

**`official-2.7.6.apk` is the negative control of the comparator.** Comparing the
archived baseline against the official release must produce a large number of
differences — 4,658 of them are recorded in `../README.md` §"State of the build and
verification" `[reported]` — because the archived build is a repack with resources
replaced and permissions removed. If that comparison ever came out clean, the
comparator would be broken. It is also the reference for every "what did the repack
change" question in `../docs/research/version-lineage.md` and
`../docs/research/patch-history-and-defects.md`.

**`official-launcher-1.0.1-962.apk` is the plug-in launcher variant**: a launcher that
carries the character without the surrounding application. The 4.x study
(`../docs/research/launcher-upstream-identification.md`) uses it to separate what the
vendor wrote from what the Launcher3 upstream already provided.

Neither file is decompiled in this repository. To read one, use
`../tools/analysis/apk-inspect.py` or run jadx yourself; the resulting tree is a
generated artefact and stays out of Git (`../reference/README.md` explains the one
exception and why it exists).

## What is deliberately not here

- **The other official builds.** 4.0.1, 4.4.2 and the rest of the old-line and
  new-line archives stay on the research host. They answer questions about lineage,
  not about this build, and `../docs/research/version-lineage.md` §2 already records
  what each line is.
- **Any patched or rebuilt APK.** The patch lineage ends at the frozen v19 build; no
  v01–v18 binary is tracked anywhere (`../docs/decisions/0002`).
- **Their decompiled trees.** Regenerable, and 45 MB each.

## Standing

Vendor product. Tracked in a private repository for interoperability research, on the
same terms as `../baseline/README.md`: no licence is granted, nothing is
redistributed, and no release or mirror exists
(`../docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md`,
`../THIRD_PARTY_NOTICES.md`).

## Verifying the files

```powershell
Get-ChildItem upstream\*.apk | ForEach-Object {
  '{0}  {1}' -f (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLower(), $_.Name
}
```

## Sources

- `../docs/development/external-assets-and-dependencies.md` §3 — the pinned sizes and
  hashes and the role of each sample.
- `../docs/research/version-lineage.md` §2 — the five lineups, which sample belongs to
  which, and what was measured on each.
- `../docs/research/patch-history-and-defects.md` — what the repack and the 19 patches
  changed relative to 2.7.6.
- `../docs/research/launcher-upstream-identification.md` — the Launcher3 upstream
  identification and the use of the 1.0.1 sample.
- `../README.md` §"State of the build and verification" — the negative-control result.
- `../docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md` — the
  decision to track them.
