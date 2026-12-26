# Known limitations

The [feature inventory](../research/recovery-status.md) owns product coverage. This page records constraints that affect several features or the interpretation of evidence. A successful legacy comparison does not remove any product runtime gap.

## 1. Reference and environment limits

The numbers below retain the references used by older decisions. They are not a count of open defects.

| ID | What is known | How to handle it |
| --- | --- | --- |
| 1 | [verified] The [MuMu candidate](../research/recovery-status.md#home-at-boot-on-android-15) reached portrait Welcome and returned from the agreement. [unverified] Encrypted unlock, unattended default Home and companion playback remain NOT_RUN in this pass | Record a [Home and companion comparison](build-and-test.md#product-runtime-evidence) on each claimed configuration. Grade only the behavior observed |
| 2 | [verified] The [provisioner](../../tools/build/provision-toolchain.ps1) checks pinned jars. The optional platform-tools archive has no default archive pin; an extracted executable check is narrower | Use `-BuildOnly` for unsigned reproduction. For device work verify the chosen download independently. A warm cache does not test a fresh download |
| 3 | [verified] The [CI driver](../../tools/verification/ci.py) invokes `powershell.exe`. A workflow step hosted by `pwsh` does not exercise the nested scripts under PowerShell 7 | Run the relevant scripts directly in another edition before claiming support |
| 4 | [reported] The [historical signing key](../research/version-lineage.md) is unavailable to this project | Do not assume upgrade or data continuity. Use an isolated installation; test any future migration separately with disposable data |
| 5 | Resolved for complete private clones: [ADR 0009](../decisions/0009-track-the-build-inputs-in-the-private-remote.md) tracks the required inputs | Use the [staged rebuild](build-and-test.md#legacy-reproduction). Direct assembly can differ in line endings. Storage does not grant distribution rights |
| 6 | [reported] [Deobfuscation](../research/deobfuscation.md) can resolve keyword and cross-DEX filename collisions differently; generator versions matter | Use descriptors and the [reference index](../../reference/README.md), not a filename or an assumed identical regeneration |
| 7 | [reported] The [mother build and intermediate patch history](../research/version-lineage.md) §3 are external | Cite existing provenance. A clone cannot independently rederive every historical transition; do not import those APKs |

[verified] Windows JDK 21 returned a null `BasicFileAttributes.fileKey()` in a local file probe. The backup shelf rejects a missing identity before acting on an old selection. On this host `gradlew.bat --offline :app:testDebugUnitTest` as part of the debug build reported 655 of 657 passing, exit 1. The two failures were `LocalBackupShelfTest` lines 67 and 78. Preserve the identity check and repeat on a filesystem provider that supplies keys. [unverified] This result does not establish Android backup behavior.

## 2. Product and experiment risks

- **Compatibility.** [reported] The [archived native libraries](../research/platform-compatibility-and-security.md) §6 cover 32-bit ARM and x86. This limits where the reference can be compared; it is not a target ABI list or a limitation intrinsic to the Java character renderer. Record candidate-only results when a reference cannot run. They do not establish parity.
- **Character fidelity.** [unverified] Renderer suitability on target hardware, missing authoring inputs and the material-use position remain separate questions. See [character research](../research/character-system-recovery.md) §§5–6. A script syntax check or a served viewer page does not establish Android rendering, touch or voice behavior.
- **Service independence.** [unverified] The [network study](../research/network-data-recovery.md) §10 did not establish current availability. Patched defaults are not working progression. Test local state and replacement services without the original operator. Neither a live probe nor a vendor account is required.
- **Build experiments.** [reported] The [pipeline](../research/source-recovery-pipeline.md) §§1–4, 8 records a cached AGP build and a later cache miss. The successful resource link did not generate usable Java symbols for keyword names. Record actual SDK, JDK, plugin and cache conditions when repeating an experiment.
- **Test tools.** [reported] The [tool inventory](../../tools/README.md) distinguishes stubbed device checks from actual hardware. An APK surface comparison cannot detect dropped gestures or a character that stops responding after resume.

Update a limitation with the scoped result and its evidence when it changes. Retain historical measurements with their owning study, not as current pass counts.

## Sources

- [Backup identity check](../../app/src/main/java/com/android/launcher3/LocalBackupShelf.java) lines 122–136 and [backup tests](../../app/src/test/java/com/android/launcher3/LocalBackupShelfTest.java) lines 59–88.

- [Legacy tests](testing-and-verification.md), [environment](environment-setup.md), [input inventory](external-assets-and-dependencies.md), [resolution of the tracking gap](../decisions/0009-track-the-build-inputs-in-the-private-remote.md).
- [Provisioner](../../tools/build/provision-toolchain.ps1), lines 265–300; [CI driver](../../tools/verification/ci.py), lines 174–235; [workflow](../../.github/workflows/quality.yml).
- [Recovery status](../research/recovery-status.md) and the version, deobfuscation, platform, character, network and source studies linked above.
