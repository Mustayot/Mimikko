# Mimikko

Mimikko is a private, non-commercial Android reconstruction project dedicated to restoring and preserving the classic Mimikko home-screen replacement and Live2D character companion. The goal is a faithful, broadly compatible, maintainable application that can operate independently of the original services. Optional AI capabilities extend the original character experience; the reconstruction is valuable without them.

The [product vision](docs/product/vision.md) defines the intended experience, non-commercial operation, compatibility, independence and acceptance outcomes.

The archived implementation and research are references for that goal, not the destination. The selected route is [ADR 0008](docs/decisions/0008-reconstruction-route.md): reuse the identified AOSP Launcher3 base, implement the first-party layer as maintainable source, and use hybrid integration during reconstruction where necessary.

## Current state

- The legacy apktool project, reference APK, required legacy payload and one generated Java reference tree are tracked under [ADR 0009](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- Previous work reports a payload-equivalent legacy rebuild, a Gradle probe APK and a hybrid DEX integration experiment. These are historical engineering results, not evidence of a reconstructed application running on a device.
- There is no formal root `app/` project yet. The [Gradle recovery experiment](experiments/gradle-recovery/README.md) is not the product.
- [Recovery status](docs/research/recovery-status.md) records the feature-level evidence; [known limitations](docs/development/known-limitations.md) records unresolved constraints. Neither compilation nor static APK comparison proves runtime parity.

## Repository map

| Path | Responsibility |
| --- | --- |
| `archived/decoded/`, `baseline/`, `upstream/`, `dependencies/framework/` | Preserved legacy implementation and comparison inputs |
| `reference/` | Generated, non-authoritative Java reading aid and symbol annotations |
| `docs/product/` | Product requirements, priorities and acceptance outcomes |
| `docs/architecture/` | Legacy architecture and integration evidence |
| `docs/research/` | Findings, experiments and feature recovery status |
| `docs/decisions/` | Architectural and engineering decisions |
| `data/` | Derived mappings and contracts |
| `experiments/` | Explicitly bounded source-recovery experiments |
| `app/` | Reserved for the maintained application; currently absent |
| `tools/`, `tests/` | Reusable tooling and verification |

## Development

On Windows, with Python 3.9+ and Windows PowerShell 5.1, run from the repository root:

```powershell
python tools/verification/repo-hygiene.py
powershell -NoProfile -ExecutionPolicy Bypass -File tests/build/run-all.ps1
```

See the [build and test matrix](docs/development/build-and-test.md) for scope-specific checks, including baseline reproduction with JDK 17 and experimental Android builds. The legacy build procedure is in the [build guide](docs/development/build-guide.md).

Read [AGENTS.md](AGENTS.md), [CONTRIBUTING.md](CONTRIBUTING.md) and the [development index](docs/development/README.md) before changing the repository. See [architecture overview](docs/architecture/overview.md) for legacy behavior and [recovery status](docs/research/recovery-status.md) for reconstruction progress.

## Material and distribution

This is a private working repository containing third-party material. Repository access grants no redistribution rights. Preserve upstream notices, do not publish vendor material or APK artifacts, and keep credentials and private device evidence outside Git. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md), [SECURITY.md](SECURITY.md) and [ADR 0009](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).

## Sources

- [Reconstruction layout](docs/decisions/0007-reconstruction-work-layout.md), [route](docs/decisions/0008-reconstruction-route.md) and [tracking decision](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- [Legacy build record](archived/README.md), [recovery status](docs/research/recovery-status.md) and [experiment](experiments/gradle-recovery/README.md).
