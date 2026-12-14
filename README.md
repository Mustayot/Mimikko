# Mimikko

Mimikko is a public, non-commercial Android reconstruction project dedicated to restoring and preserving the classic Mimikko home-screen replacement and Live2D character companion. The minimum is **1:1 user-visible restoration of official classic 2.7.6**, with non-commercial operation, modern Android support and independence from the original services. Optional AI capabilities extend the original character experience; the reconstruction is valuable without them.

Start with the [product vision](docs/product/vision.md) for what to restore and the [feature inventory](docs/research/recovery-status.md#feature-coverage) for what remains unproven. The [reference ledger](docs/research/classic-reference.md) separates the official target from patched v19 and development fixtures. The first useful comparison is a [round trip from Home](docs/research/recovery-status.md#first-useful-comparison): interact with the character, open an app, come back and restart, all offline.

The archived implementation and research are reference inputs. The [recovery-first route](docs/decisions/0012-source-recovery-first.md) retains useful AOSP Launcher3 infrastructure, repairs and recovers permitted original first-party implementation, and uses evidence-backed ports or hybrid integration where necessary. Independent reimplementation is a fallback, not the default.

## Current state

- The legacy apktool project, reference APK, required legacy payload and one generated Java reference tree are tracked under [ADR 0009](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- [reported] Previous work records a payload-equivalent legacy rebuild, a Gradle probe APK and a hybrid DEX integration experiment. These are historical engineering results, not evidence of a reconstructed application running on a device.
- [verified] The [maintained Android target](app/README.md) builds a separate debug Home on pinned AOSP Launcher3. Selection, icon placement and return on a device remain NOT_RUN. The [Gradle recovery experiment](experiments/gradle-recovery/README.md) is not the product.
- The [archived v19 build](archived/README.md) contains patches. Compare it separately from the original experience and document [known limitations](docs/development/known-limitations.md).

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
| `app/` | Maintained standalone Home, separate from the hybrid experiment |
| `tools/`, `tests/` | Reusable tooling and verification |

## Development

For the application, see [build, install and restore Home](app/README.md) and the [source-only ID boundary](docs/decisions/0011-source-resource-boundary.md). The commands below check the repository and historical baseline.

On Windows, with Python 3.9+ and Windows PowerShell 5.1, run from the repository root:

```powershell
python tools/verification/repo-hygiene.py
powershell -NoProfile -ExecutionPolicy Bypass -File tests/build/run-all.ps1
```

See the [build and test matrix](docs/development/build-and-test.md) for scope-specific checks, including baseline reproduction with JDK 17 and experimental Android builds. The legacy build procedure is in the [build guide](docs/development/build-guide.md).

Read [AGENTS.md](AGENTS.md), [CONTRIBUTING.md](CONTRIBUTING.md) and the [development index](docs/development/README.md) before changing the repository. See [architecture overview](docs/architecture/overview.md) for legacy behavior and the [runtime evidence guide](docs/development/build-and-test.md#product-runtime-evidence) for new behavior.

## Material and distribution

This is a public working repository containing third-party reference material. The maintainer authorizes research, comparison and lawful local restoration using publicly obtainable original APKs and assets. Public availability does not grant third-party redistribution rights. Preserve upstream notices and keep credentials and private device evidence outside Git. Use original inputs rather than substitutes wherever lawful; separate material-distribution decisions from development and fidelity acceptance. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md), [SECURITY.md](SECURITY.md) and [ADR 0009](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).

## Sources

- [Reconstruction layout](docs/decisions/0007-reconstruction-work-layout.md), [route](docs/decisions/0012-source-recovery-first.md) and [tracking decision](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- [Legacy build record](archived/README.md), [recovery status](docs/research/recovery-status.md) and [experiment](experiments/gradle-recovery/README.md).
