# Sensitive-data policy

## 1. Purpose and the one rule

This repository is public-facing in intent and private in practice. A private
repository is still a copy: it is readable by every collaborator, every host
integration and every backup of the host. That is why the rule is absolute.

**Nothing enters Git that you would not be willing to publish.**

There is no "temporarily", no "it is only in this branch", and no "I will remove
it before the release". Removing a file in a later commit does not remove it from
history, and nobody reads the follow-up commit before running `git log -p`.

`.gitignore` (repository root) enforces most of this automatically. Ignore rules
are a safety net, not a guarantee: they are path-shaped, and a secret with the
wrong extension still gets through. Section 6 is the manual gate.

## 2. What may never enter Git

| Class | Examples seen in this project | Rule |
|---|---|---|
| Private keys and signing material | `.jks`, `.keystore`, `.p12`, `.pfx`, `.pk8`, `*.pem` private keys, signing passwords | Never. The APK is signed from a keystore that lives outside the tree; its path and passwords come from CLI arguments. `archived/decoded/original/META-INF/CERT.RSA` is the exception that proves the rule: it is the *public* certificate extracted from the APK, carries no secret, and stays tracked as part of the frozen tree. `[verified]` |
| API credentials and tokens | Payment SDK merchant keys, map keys, Bugly/Umeng app IDs, OAuth secrets, `Authorization:` headers captured from traffic, cookies, session IDs | Never. Document the *scheme* (header name, signing algorithm, parameter order), never the value. |
| The application's own embedded asset key | The AES key literal referenced by `com.mimikko.common.utils.a` field `bIS` | Redacted in every document and script authored here — see section 4. The literal does exist inside the tracked decompiled smali, because it is the vendor's own program constant and deleting it would falsify the archived record. That single circumstance is documented, not licensed for reuse. |
| Device identifiers | ADB serial numbers, IMEI/MEID, Android ID, advertising ID, real device model strings, Wi-Fi/BT MAC, phone numbers | Never. Evidence files that carry them (logcat dumps, UI hierarchy dumps, screenshots, `adb devices` output) stay in the local archive. |
| Personal information | Real names, Windows account names, e-mail addresses, chat text captured in a screenshot, notification contents, file listings of somebody's phone | Never. |
| Absolute local paths | Drive letters, `<user-dir>` profile roots, user names embedded in paths | Only as historical evidence, in placeholder form `[see section 5]`, never as an instruction. |
| Encrypted or proprietary content bundles | The 47.4 MB servant bundle, Live2D `.moc`/`.moc3` models and textures, voice `.ogg`, `.mkai`, `.mko` | Never. Supplied from the local archive at run time. |
| Binaries whose licence we cannot grant | APKs, jars, `.dex`, `.so`, keystores | Never. Fetched by `tools/build/provision-toolchain.ps1` or re-extracted from a baseline APK. |

## 3. How the local archive protects excluded material

Material that is excluded from Git lives in the **local archive**, a directory
outside this working tree:

```
<local-archive>/                 # environment variable MIMIKKO_LOCAL_ARCHIVE
├── assets/                      # first-party character asset bundles
├── baseline/                    # archived.apk, archived-rebuilt.apk
├── upstream/                    # official vendor APKs
├── decompiled/                  # jadx Java tree
├── deobfuscated/                # re-named Java tree
├── dependencies/                # apktool.jar, uber-apk-signer.jar, framework 1.apk
├── evidence/                    # screenshots, logcat, UI XML dumps
└── historical/                  # superseded build scripts
```

How it protects the material:

- **It is never inside the repository.** `.gitignore` also blocks a copy that
  wanders in under the names `Mimikko-local/`, `_local/` or `local-archive/`.
- **Tools address it through one variable.** `MIMIKKO_LOCAL_ARCHIVE`, or an
  explicit `-LocalArchive` argument; the default is the sibling directory
  `Mimikko-local`. No script hardcodes a drive letter, a user directory or a
  personal path, so a second contributor can place the archive anywhere.
- **It is read-only in practice.** Nothing in this project writes into
  `assets/`, `baseline/`, `upstream/` or `evidence/`; verification scripts read
  and compare.
- **It is not protected by Git.** That is the trade-off and it must be stated
  plainly: excluded material has exactly one copy and no version history. Keep an
  encrypted backup of the archive on separate media. Deleting a directory in the
  archive is unrecoverable, while the same mistake inside the repository would be
  recoverable.

## 4. Redacting keys in documentation and tooling

Any key, token or secret discussed in documentation or referenced by tooling is
reduced to **its first six characters followed by `…`**, with the note
`(full key withheld)`:

```
Asset key (AES, ECB/PKCS5Padding, 16-byte ASCII) : mikkou…  (full key withheld)
```

Rules:

1. Keep the *derivation path*, the algorithm, the mode, the IV, the padding and
   the byte length. Those are the research result. The literal is not.
2. Never write the full literal in a `.md`, `.json`, `.py`, `.ps1` or test
   fixture in this repository — including in a "does my key match" test.
3. If a script genuinely needs the key to run, it reads it from an environment
   variable or a file under the local archive, and fails with a clear message
   when it is absent. It never carries a default value.
4. Example of what a redaction looks like in a code comment:
   `# keystream key from com.mimikko.common.utils.a -> bIS, "mikkou…" (full key withheld)`.
5. A redacted key is still a citation: name the file and line where it was found,
   so the next reader can verify without the value being in the repository.

Known state at the time of this pass `[verified]`: the literal appears in
`archived/decoded/smali/com/mimikko/common/utils/a.smali` and
`archived/decoded/smali_classes3/def/ath.smali` (the frozen tree, intentional);
it also still appears unredacted in several pre-rewrite scripts under
`tools/assets/`, `tools/analysis/`, `tools/verification/` and in
`docs/architecture/rendering-live2d.md`. Those are rewrite targets, not
precedents: documentation and tooling must end up redacted.

## 5. Placeholder form for paths

Absolute paths are acceptable only as historical evidence inside a document, and
only as placeholders:

| Placeholder | Replaces |
|---|---|
| `<workspace>` | the historical original workspace root |
| `<apk-dir>` | the directory holding the baseline or official APKs |
| `<python>` | the interpreter that ran a legacy script |
| `<user-dir>` | a Windows user profile root |
| `<device>` | an ADB serial, or the device path of a pushed file |

Never as a current instruction. Documentation that begins a command with a drive letter or a user-profile root is a
defect; it says "run `<workspace>/tools/...`" or, better, gives a
repository-relative path.

## 6. Scrubbing a file

Use this when a secret or identifier has already been written into the working
tree. Order matters.

1. **Stop and do not commit.** Nothing else is more urgent than not making it
   permanent.
2. **Classify.** Is it a live credential (a key that still works) or a historical
   constant (an embedded product key from a discontinued build)? Live credentials
   must be **rotated first** — assume disclosure the moment it landed on disk.
3. **Decide: redact or remove.** Redact in place if the file's value is the
   analysis (prose, a mapping table, a script). Remove the file from the working
   tree if the file *is* the evidence (logcat, screenshot, UI dump, `adb devices`
   output) — move it to the local archive and cite it instead.
4. **Redact by the section 4 rule**, then re-read the surrounding lines: secrets
   leak through neighbouring context too (a key printed in a log excerpt, a
   password in a build transcript, a serial in a shell prompt).
5. **Verify mechanically** before staging:
   `python tools/verification/repo-hygiene.py --check secret-pattern,absolute-user-path,drive-letter-path`
   then `git grep -n -I -E "BEGIN [A-Z ]*PRIVATE KEY|mikkouiaeskey|AKIA|gh[pousr]_|sk-[A-Za-z0-9]{20,}"`.
6. **If it already reached a commit:** the secret is public to everyone with
   access, and rotating it is the only real fix. This repository had no remote
   during the governance pass, so the correct repair then was to rebuild the
   commit rather than rewrite history. A private remote now exists: a leak that
   reached it requires rotating the credential, then coordinated history
   rewriting, because a later commit that deletes the file leaves the blob in
   every clone. Do not rely on that later commit.
7. **Record it.** If the leak taught something general, add a line to this policy
   so the review checklist catches it next time.

## 7. Review checklist — run before every commit

Path and content:

- [ ] `git status --porcelain` read line by line. Every staged path is expected.
      Unsure about one? It does not go in.
- [ ] `git diff --cached --stat` reviewed. A file count or size jump that does not
      match the recorded baseline (about 18,900 files / 140 MB, dominated by
      `archived/decoded/`) means something large slipped in — see
      `docs/development/third-party-material.md` §6.
- [ ] No file from an excluded class: no APK, jar, dex, `.so`, keystore, Live2D
      model or texture, voice audio, character bundle, screenshot, logcat dump.
- [ ] No secret: `repo-hygiene.py --check secret-pattern` clean apart from the
      documented frozen-tree exception, plus the `git grep` scan from section 6.
- [ ] No device identifier and no personal name in the diff.
- [ ] No absolute personal path in prose; placeholders only.
- [ ] Every discussed key redacted to six characters plus `…`.

Content quality:

- [ ] English only (quoted in-app strings and cited Chinese file names are the
      permitted exception, in backticks with a gloss).
- [ ] UTF-8, LF, no BOM, one trailing newline.
- [ ] Every non-trivial claim carries `[verified]`, `[reported]`, `[inferred]` or
      `[unverified]`, and the document ends with `## Sources`.
- [ ] No `TBD`, no empty section, no invented version number, no invented licence.

Repository hygiene:

- [ ] `python tools/verification/repo-hygiene.py` run; findings understood, and
      the deliberate exception for the frozen tree passed as an explicit
      `--exclude` rather than silently ignored. Note that this scanner walks the
      *working tree*, not the index, so it also reports files `.gitignore` is
      already keeping out. Use `git ls-files --others --exclude-standard` to see
      which of its findings could actually be committed.
- [ ] No `git remote add`, no push. Uploading this tree is a separate decision
      that needs the copyright question in `docs/development/third-party-material.md`
      answered first.

State at the end of the governance pass, for the next contributor `[verified]`:
`repo-hygiene.py` exits 0 on the tracked tree — **0 errors and 0 warnings** —
and reports 890 findings as `vendored`. Those are confined to
`archived/decoded/`, the frozen decompiled tree, and they cannot be cleaned
without falsifying the record that tree exists to preserve:

| Where | Count | What | Disposition |
|---|---|---|---|
| `archived/decoded/res/**` | 867 | raster-art `.png` resources | required by the build; tracked on purpose |
| `archived/decoded/**` (code) | 23 | the vendor's own embedded asset-key constants (3 sites), hardcoded Windows drive-letter literals inside bundled SDKs (2), absolute personal-directory literals inside the Umedia SDK (2), and the public signing certificate | accepted; cleaning any of these would change the payload the baseline APK was verified against |

`vendored` findings do not gate. Pass `--gate-vendored` to make them fail, and
read the output as "this is what the frozen tree contains", not "someone
introduced a leak". Authored material — `docs/`, `data/`, `tools/`, `tests/`,
the root files — is clean under every check, including `--strict`. Re-run after
any change:

```bash
python tools/verification/repo-hygiene.py
```

## Sources

- `<local-archive>/_coord/SPEC.md` §8 (secrets and privacy rules for this pass), §10 (prohibitions)
- `.gitignore` (repository root: exclusion classes)
- `SECURITY.md` (repository root: reporting process, accepted risks)
- `THIRD_PARTY_NOTICES.md` (repository root: what is third-party)
- `archived/decoded/smali/com/mimikko/common/utils/a.smali` (lines 11, 570: the embedded key constant, redacted here)
- `archived/decoded/smali_classes3/def/ath.smali` (line 9: same constant)
- `<local>/evidence/audit-output/_phone.txt` (local-archive material: ADB serial and device file listing that must never be tracked)
- `tools/verification/repo-hygiene.py` (lines 47-87: the mechanical checks referenced above)
