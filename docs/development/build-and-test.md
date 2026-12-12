# Build and test matrix

Run commands from the repository root. Windows PowerShell 5.1 and Python 3.9+ are the historically verified baseline test environment. Other editions require evidence; see [environment setup](environment-setup.md).

## Scope-specific validation

| Change | Required validation |
| --- | --- |
| Documentation and policy | Review changed links, factual claims, decision precedence, diff whitespace and repository hygiene |
| Python/PowerShell tooling | Relevant tool tests, success and failure cases, hygiene; run affected existing suites |
| Legacy build, input or packaging | Build suite, fresh rebuild and payload comparison; report intentional differences separately |
| Symbol mapping / code index | Relevant symbol/index test, regenerate derived outputs where applicable; provide the database when needed |
| Gradle experiment | Run its documented build and probes; record the exact SDK, Gradle and prerequisites |
| Maintained application source | Once present, run its actual build and relevant unit/integration tests; verify affected static and runtime behavior against the reference |
| Device-dependent behavior | Explicit device/emulator run and evidence; otherwise report NOT_RUN |

## Clone-level checks

```powershell
git diff --check
python tools/verification/repo-hygiene.py
powershell -NoProfile -ExecutionPolicy Bypass -File tests/build/run-all.ps1
```

The build smoke runner aggregates exit codes. A zero exit can include documented skips, such as the historical signed-pair assertion when the untracked historical rebuilt APK is absent. Read individual results; a self-comparison is not a fresh rebuild. The official sample is a negative control.

## Legacy reproduction

Use JDK 17 and the pinned toolchain. The required legacy payload is tracked under ADR 0009.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build/provision-toolchain.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build/rebuild.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build/verify-build.ps1 -CandidateApk tools/build/.cache/out/v19-unsigned.apk
```

See [build guide](build-guide.md) for details. Signing is separate. Do not treat a different signing certificate as a payload mismatch.

## Reconstruction and optional suites

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tests/index/Test-CodeIndex.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File tests/symbols/Test-SymbolMap.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File tests/behaviour/Test-ApkSurface.ps1 -BaselineApk baseline/archived.apk -RebuiltApk tools/build/.cache/out/v19-unsigned.apk -ControlApk upstream/official-launcher-1.0.1-962.apk
```

The index/symbol suites may need the external index. The surface suite needs its Python dependencies and real APK inputs; read [its instructions](../../tests/behaviour/README.md). Run only when prerequisites exist, or report skips. Intentional new-source differences require scoped comparison rather than an identical DEX requirement.

The [Gradle experiment](../../experiments/gradle-recovery/README.md) documents the experimental build; no root application build command exists yet.

## CI and evidence

The repository-quality workflow runs hygiene and legacy structural smoke checks on Windows. It does not provision tools, rebuild, sign, upload APKs or prove device behavior. Report individual skipped assertions, not only the workflow conclusion. For all validation report revision, command, exit, scope and limitations. Do not claim a gate has run before its result exists.

## Sources

- [Existing test mechanics](testing-and-verification.md), [build tests](../../tests/build/README.md), [surface tests](../../tests/behaviour/README.md), [build guide](build-guide.md).
- [Recovery route](../decisions/0008-reconstruction-route.md), [tracking policy](../decisions/0009-track-the-build-inputs-in-the-private-remote.md).
