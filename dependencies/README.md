# `dependencies/` — one binary input, and what is deliberately fetched instead

This directory holds exactly one file: the apktool framework cache the archived build
must decode against.

| File | What it is | Size | SHA-256 |
|---|---|---|---|
| `framework/1.apk` | apktool framework for the target ROM. `archived/decoded/apktool.yml` pins `usesFramework.ids: [1]`, so `apktool b` resolves the framework resource table against this exact file | 4,233,851 B (4.04 MiB) `[verified]` | `6dffc77137c7d3f8946a1e2931ed3ecdd2ab0b7d9fce263feacece50e313a779` `[verified]` |

`rebuild.ps1` seeds its private cache from here when it starts without one, and only
falls back to `<local-archive>/dependencies/framework/1.apk` if this path is absent.
Decoding against a different framework silently shifts resource ids, which is why the
file is pinned rather than discovered.

The file is **regenerable** — `apktool if <original apk>` rebuilds it — but only from
an APK carrying the same framework, which is `../baseline/archived.apk`. It is tracked
because a remote reader otherwise has to run that command before anything builds.

## What is not here, and why

| Not tracked | Where it comes from |
|---|---|
| `apktool.jar` 2.9.3 (23,254,968 B), `uber-apk-signer.jar` 1.3.0 (3,208,194 B) | `../tools/build/provision-toolchain.ps1` downloads them and refuses a hash mismatch. Republishing somebody's release binary adds nothing a pinned SHA-256 and a URL do not already give. |
| Android platform-tools | Same provisioner, optional (`-SkipPlatformTools`). Only needed for `adb`, never for the build. |
| JDK 17 | The host supplies it; `JAVA_HOME` or `-JavaHome` names it. Never vendored here. |
| A Gradle, Maven or SDK cache | This project has no dependency manager. There is no `node_modules`, no `~/.gradle` copy, no SDK platform tree — the archived build is an apktool project (`../docs/development/external-assets-and-dependencies.md` §8). |
| Any keystore | Signing material never enters the repository; `sign-apk.ps1` refuses a keystore that resolves inside it (`../SECURITY.md`). |

## The one dependency that is a coordinate, not a file

The `experiments/gradle-recovery/` build declares real Maven coordinates and resolves
them from a local mirror, because it is the only part of this project that uses a
dependency manager. Those coordinates and their versions are in
`../docs/development/external-assets-and-dependencies.md` and in
`../experiments/gradle-recovery/build.gradle`; the artefacts themselves are not
committed.

## Verifying

```powershell
(Get-FileHash -LiteralPath dependencies\framework\1.apk -Algorithm SHA256).Hash.ToLower()
# 6dffc77137c7d3f8946a1e2931ed3ecdd2ab0b7d9fce263feacece50e313a779

# Confirm the build picks it up:
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build\rebuild.ps1 -JavaHome <jdk-17>
# expects: framework_seeded_from=<repo>\dependencies\framework\1.apk
```

## Sources

- `../docs/development/external-assets-and-dependencies.md` §2, §3, §4, §6.2 — the
  toolchain table, the payload table, the provisioning contract, and the framework
  staging step.
- `../tools/build/rebuild.ps1` — the framework seed candidates and the refusal
  condition.
- `../tools/build/provision-toolchain.ps1` — the pinned downloads and hashes.
- `../archived/decoded/apktool.yml` — `usesFramework` and the pinned id.
- `../docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md` — why this
  file is tracked when the jars are not.
