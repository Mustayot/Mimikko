# 0004. Non-distributable inputs come from a local archive

- Status: Accepted; amended by `0009-track-the-build-inputs-in-the-private-remote.md` (the inputs a rebuild and a comparison need are tracked in the private remote; the local archive remains the fallback and the source of everything else)
- Date: 2026-12-12

## Context

The archived build needs five classes of input that cannot be committed, for three
different reasons that happen to converge on the same mechanism.

| Input | Size | Why it cannot be committed |
|---|---|---|
| Character bundle `assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` | 49,705,224 B | First-party product content. Copyrighted asset material, and not recomputable at all |
| Ten native libraries under `lib/` (`armeabi-v7a`, `x86`) | 2.49 MB | Third-party binaries from four vendors; no licence to redistribute (see `0006`) |
| apktool framework cache `1.apk` | 4,233,851 B | Regenerable binary blob extracted from a target ROM |
| Baseline and official APKs (`archived.apk`, `archived-rebuilt.apk`, official 2.7.6, launcher 1.0.1) | 74–76 MB each | Vendor builds and 74 MB binaries |
| Toolchain jars (apktool 2.9.3, uber-apk-signer 1.3.0) | 23.3 MB + 3.2 MB | Third-party distributions with their own download channels and hashes |

Two of these are load-bearing for a *byte-equivalent* rebuild: without the bundle the
payload is one 47.4 MB entry short, and without the libraries it is ten entries short.
A build that silently omits them would produce an APK that looks like a rebuild and is
not one — the worst possible outcome for a repository whose central claim is measured
equivalence.

## Decision

1. **None of the five classes is tracked in Git.** They live in a local archive outside
   the working tree, and `.gitignore` blocks a copy that wanders in under the names
   `Mimikko-local/`, `_local/` or `local-archive/`.
2. **Toolchain versus payload is a distinction, not a preference.** Anything with a
   licence of its own and a public download page is *provisioned* by
   `../../tools/build/provision-toolchain.ps1` into a git-ignored cache and verified
   against a pinned SHA-256. Anything that is somebody's product, asset or private data
   is *supplied* from the archive.
3. **The archive root is resolved, never hardcoded**, in this order: the
   `-LocalArchive <path>` argument, the `MIMIKKO_LOCAL_ARCHIVE` environment variable, the
   sibling directory `Mimikko-local` next to the repository. `rebuild.ps1` prints the
   resolved value as `local_archive=` before doing anything else.
4. **The build fails loudly rather than producing a non-equivalent APK.** An absent
   library directory, an absent bundle, a wrong library count or a bundle of the wrong
   size are all hard errors with an explanatory message and a non-zero exit. There is no
   "build anyway" switch.
5. **Staging is explicit.** `rebuild.ps1 -StageAssets` copies the excluded inputs into
   the tree from the archive; the tracked tree is never modified by a plain build.

## Consequences

- **A bare clone cannot build byte-faithfully.** This is accepted, documented and
  announced in `../../README.md` and `../../AGENTS.md`. The clone can read, analyse,
  test and scan; it cannot rebuild an equivalent APK until the archive is present.
- **The failure is loud and diagnosable.** Each refusal names the missing path, the
  expected origin and the switch that fixes it, so the recovery is a one-line action
  rather than an investigation.
- **The archive has exactly one copy and no history.** It is not protected by Git. If it
  is lost, the character bundle is gone for good — it is product content. The stated
  mitigation is an encrypted backup on separate media, not a change to the repository.
- **The build chain works offline once the cache is populated**, which is why the pinned
  hashes describe local bytes; whether the same bytes are still served at the upstream
  URLs is `[unverified]`.
- **The equivalence claim is only assertable on a machine that holds the archive.**
  Every published verification result in this repository names the inputs it used, and
  `verify-build.ps1` reports the differences rather than assuming them away.

## Alternatives considered

- **Commit everything, accept the size.** Rejected on licence grounds before size. The
  bundle is product content and the `.so` files are four vendors' binaries; a private
  repository does not resolve third-party copyright (`../development/third-party-material.md` §1).
- **Fetch the payload from the network at build time.** Rejected: the vendor's asset
  service is the dead `mimikko.cn` backend, the material is not publicly downloadable,
  and a build that depends on a network fetch is not reproducible.
- **Generate a stub bundle or stub libraries so the build "succeeds".** Rejected: the
  result would differ from the baseline in a way that is easy to miss and impossible to
  distinguish from a real defect. A refusal is strictly better.
- **Track the framework file only.** Rejected: it is a regenerable binary with no
  provenance recorded (the source system image is not identified), so tracking it would
  add an unverifiable blob without removing a failure mode.
- **Rely on a relative path convention instead of an environment variable.** Rejected:
  the sibling-directory default is convenient, but a second contributor must be able to
  put the archive anywhere, and an explicit argument or variable is the only way to make
  that possible without hardcoding a drive letter.

## Sources

- `../../tools/build/rebuild.ps1` lines 12–26 (the four absent inputs and why), 48–56
  (`-LocalArchive` resolution), 160–174 (`local_archive=` output), 233–303 (the four
  refusal conditions and their messages).
- `../../tools/build/provision-toolchain.ps1` lines 88–128 (the pinned catalogue),
  40–74 (`-Check` and the cache contract).
- `../../archived/README.md` "Tracked in Git versus supplied locally" — the local-only
  input table, the bundle size, and the statement that the build refuses without it.
- `../development/external-assets-and-dependencies.md` §1 (the provision-versus-supply
  rule), §3 (sizes and hashes), §5 (archive layout), §6 (restoring the inputs), §9
  (gaps).
- `../development/known-limitations.md` items 2 and 5 — the unexercised download path
  and the unbuildable fresh clone.
- `../development/sensitive-data-policy.md` §3 — the archive's protection model and its
  lack of Git history.
- `0006-native-libraries-are-excluded-from-version-control.md` — the specific reasoning
  for the `.so` files.
- `.gitignore` lines 36–102, 148–158 — the exclusion rules that implement this decision.
- `<local-archive>/_coord/SPEC.md` §1, §8, §10 — the three workspaces, the secrets rule
  and the prohibition on publishing vendor material.
