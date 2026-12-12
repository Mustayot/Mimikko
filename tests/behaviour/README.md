# tests/behaviour

Behaviour-surface regression tests. They answer "did the package keep its
promises", not "are the bytes the same".

| Test | Asserts | Offline | Device |
|---|---|---|---|
| `Test-ApkSurface.ps1` | The rebuilt package's manifest and public API surface are identical to the baseline's; a different application is reported as different; resource-id references are extractable | yes, but needs `androguard` and the baseline APKs from the local archive | no |

## Why this exists next to `tests/build`

`tests/build/verify-build.ps1` is the payload gate: 2,393 = 2,393 entries, no
content difference outside the signature block. That gate cannot see the two
failure modes a reconstruction actually has:

- A **hybrid** build is supposed to differ in `classes.dex`, so the payload gate
  must tolerate a difference it also cannot interpret. It cannot tell a new class
  added deliberately from an existing class that changed behaviour.
- A **surface** change can be payload-identical. A dropped `<service>`, a lost
  permission or a renumbered resource id all build cleanly. The resource-id case
  is measured: `aapt2` renumbering a table turns `0x7f0b0000` into `0x7f020000`
  with no diagnostic (`../docs/research/source-recovery-pipeline.md` §3).

So the two suites are complementary and neither replaces the other. Both are
required before a reconstruction may be called equivalent to anything.

## What "surface" means here

`tools/verification/apk-surface.py` extracts four surfaces and compares them:

| Surface | Contents | Why it is compared |
|---|---|---|
| `manifest` | package, version, min/target SDK, permissions, activities, services, receivers, providers, native ABIs | These are the only contract Android itself enforces. Losing one is invisible to a payload diff. |
| `api` | every class descriptor plus the signature of every public and protected method and field | This is what another dex can link against, so it is what a hybrid build must not break. |
| `resids` | the `0x7f……` literals referenced from code, per class | Catches silent resource renumbering. |
| `strings` | string constants per class | Off by default; useful when hunting one specific change, useless as a gate. |

## The negative control

`harness_can_fail` compares the baseline against a *different application* and
requires a non-zero difference count and exit 1. A comparator that reports "no
differences" for two unrelated packages is broken, not passing, so the suite
asserts that it can fail. The measured control is 120 manifest differences and
exit 1 against the official Launcher 1.0.1 package `[verified]`.

## Running it

```powershell
# The whole suite. Skips, with a reason, when the local archive is absent.
powershell -NoProfile -ExecutionPolicy Bypass -File tests\behaviour\Test-ApkSurface.ps1

$env:MIMIKKO_LOCAL_ARCHIVE = '<local-archive>'
powershell -NoProfile -ExecutionPolicy Bypass -File tests\behaviour\Test-ApkSurface.ps1 -Quiet
```

Exit codes: 0 passed or skipped, 1 at least one failure. `-Quiet` prints only
failures and the summary.

`androguard` is required (`pip install androguard`). When it is missing the suite
skips rather than failing, because a missing analyst dependency is not a defect in
the package under test.

## What this suite does not prove

It compares static surfaces. It does not launch anything, so it says nothing about
rendering, permissions at runtime, or the character system. No device has run a
build from this project; the runtime half of the equivalence question is still
`[unverified]` and is tracked in `../../docs/research/review-report.md` under the
behaviour-comparison design.

## Sources

- `Test-ApkSurface.ps1` — the six checks, their expected exit codes and the
  baseline identity assertions.
- `../../tools/verification/apk-surface.py` — `surface_manifest()`,
  `surface_api()`, `surface_resids()` and the `compare` subcommand.
- `../../tools/build/verify-build.ps1` — the payload gate this suite complements.
- `../../archived/README.md` — the pinned package identity the
  `manifest_identity` check asserts (package, version 4.0.1 / 114514, minSdk 19,
  targetSdk 28, launchable `MimikkoStartActivity`).
- `../build/README.md` — the conventions this file follows.
- `../../docs/research/source-recovery-pipeline.md` §3 — the resource-id
  renumbering measurement.
