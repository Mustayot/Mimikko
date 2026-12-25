# Build and test matrix

Run commands from the repository root. Windows PowerShell 5.1 and Python 3.9+ are the historically verified baseline test environment. Other editions require evidence; see [environment setup](environment-setup.md).

## Validation cadence during recovery

Use the following matrix for broad integrated milestones and final acceptance, not as a mandatory full-suite gate for every edit or checkpoint. During recovery, use targeted local compile/smoke tests at meaningful points, record actual results, and continue unaffected work. Run the complete applicable matrix, independent combined-tree review, device install/cold restart and reference comparison on the integrated candidate; repeat after consolidated repair batches. Do not remove tests, weaken assertions or mark deferred checks PASS.

## Scope-specific validation

| Change | Required validation |
| --- | --- |
| Documentation and policy | Review changed links, factual claims, decision precedence, diff whitespace and repository hygiene |
| Python/PowerShell tooling | Relevant tool tests, success and failure cases, hygiene; run affected existing suites |
| Legacy build, input or packaging | Build suite, fresh rebuild and payload comparison; report intentional differences separately |
| Symbol mapping / code index | Relevant symbol/index test, regenerate derived outputs where applicable; provide the database when needed |
| Gradle experiment | Run its documented build and probes; record the exact SDK, Gradle and prerequisites |
| Maintained application source | Run its [wrapper build](../../app/README.md) and relevant unit/integration tests; verify affected static and runtime behavior against the reference |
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
python -B tools/verification/ci.py rebuild
```

[verified] A direct Windows build from the checked-out decode produced [six payload mismatches](https://github.com/Mustayot/Mimikko/actions/runs/49000139205). [The layout audit](https://github.com/Mustayot/Mimikko/actions/runs/49000916013/job/150717230133) identified six raw inputs whose only difference was CRLF versus LF. The [staging recipe](../../tools/verification/ci.py) restores CRLF for those six files in a temporary copy. No APK supplies assembly bytes. Neither the checkout nor the verifier is normalized.

The recipe belongs to one locked Git tree. Slots are zero-based within the eligible raw inputs (assets first, then raw resource directories; sort paths by Unicode code point, skip files over 8 MiB, files containing NUL and files without LF). Each selected slot must also match its expected line count. To audit locally, enumerate `raw_inputs` in the verification tool and compare the selected files before and after staging. Reassess the recipe if the preserved tree or filtering rules ever change. Do not regenerate it in CI from the expected output.

For a private local diagnostic, use the [build guide](build-guide.md). Signing is separate. Do not treat a different signing certificate as a payload mismatch.

## Reconstruction and optional suites

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tests/index/Test-CodeIndex.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File tests/symbols/Test-SymbolMap.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File tests/behaviour/Test-ApkSurface.ps1 -BaselineApk baseline/archived.apk -RebuiltApk tools/build/.cache/out/v19-unsigned.apk -ControlApk upstream/official-launcher-1.0.1-962.apk
```

The index/symbol suites may need the external index. The surface suite needs its Python dependencies and real APK inputs; read [its instructions](../../tests/behaviour/README.md). Run only when prerequisites exist, or report skips. Intentional new-source differences require scoped comparison rather than an identical DEX requirement.

Use the [standalone Home procedure](../../app/README.md) for the root wrapper, SDK, package checks and isolated device flow. The [Gradle experiment](../../experiments/gradle-recovery/README.md) and its hybrid prerequisites are separate.

## Product runtime evidence

For changes to a user journey, update its [coverage row](../research/recovery-status.md#feature-coverage). Record observations in the PR or an existing test report. Keep a durable summary of the tested configurations and gaps with the row. Use [reference keys](../research/classic-reference.md) inside the same coverage record. The static index is an evidence lookup, not a second implementation checklist.

| Record | Include |
| --- | --- |
| Build and comparison | Revision, artifact type, clean install or upgrade, reference version and whether it was modified; state when no reference is available |
| Configuration | Android version/API, device family or emulator image, ABI, display size/density, relevant permissions and Home role; no device identifiers |
| Conditions | Fresh or existing local state, permitted content or test substitute, connectivity, replacement services and AI state |
| Outcome | Steps, expected and observed behavior, PASS / FAIL / NOT_RUN, intentional differences, unresolved gaps and retest scope |

Separate a reference run from a candidate run. Compare the screen, gestures, timing, audio, saved state and return path relevant to the change. Use an isolated test device or profile with a fallback launcher; do not replace a personal installation or assume its data will migrate. Keep raw captures private under the [sensitive data policy](sensitive-data-policy.md).

For restoration acceptance, run the applicable cases separately:

1. **Independent core.** Start from clean state with no network, original account, warmed cache or configured AI. Exercise [Home and companion together](../research/recovery-status.md#first-useful-comparison), then reopen with saved settings. Repeat after loss of connectivity. A cached session alone does not demonstrate an independent first run.
2. **Replacement features.** Keep original services unavailable. Exercise both success and loss of the replacement, missing content and denied optional permissions. Check that a failed optional feature leaves Home usable. For direct access or simulated commerce, verify the resulting local state, cancellation and restart, and check that no payment integration or real transaction is involved.
3. **Compatibility.** Vary the Android version, manufacturer, ABI and display configuration behind each support claim. Check layout, touch targets, lifecycle and return from other apps. Identify emulation explicitly; a result for one image does not establish manufacturer coverage. Retain failures alongside passes.
4. **Optional AI, only if offered.** With controlled test data check opt-in, refusal, disabling, provider failure and memory removal. Repeat the baseline without AI; ordinary character state and interactions must survive.

Use a row per tested configuration, not a promise derived from a manifest. These are release-level comparisons; a prose edit does not require a device run.

For the M46 icon, Back, re-entry and cold reopen pilot, use [automated replay](classic-replay.md). It records exact pixels and ordered UI state. Keep the manual checks below for intermediate frames, transitions, gestures outside the script, sound, persistence and other paths.

### Isolated reference passes

Local experimental builds and supported test targets may be tried immediately under the standing project approval, without waiting for final reference qualification or release checks. Missing official evidence blocks a parity claim, not a provisional implementation or technical probe. Record failed attempts and switch to another useful test path; preserve reference identity and keep personal data and real credentials out of test environments.

[reported] [ABI evidence](../architecture/rendering-live2d.md) §7.1 records x86 and armeabi-v7a native payloads for official classic 2.7.6 and modified v19. Start with a **proposed**, not qualified, disposable API 28 x86 AVD (AOSP image with 32-bit x86 support, portrait, 1080×1920, 420 dpi, zh-CN, font scale 1, animation scales 1, three-button navigation). Record actual resolved values, image revision, clock, time zone, GPU mode and refresh rate. If incompatible, retain that failure. A different supported isolated image within the [standing local scope](third-party-material.md#1-public-reference-access-and-material-rights) needs no separate project approval. Document what changed and compare tracks on the same resulting profile; do not repeat an unchanged blocked run or relax isolation. A modern candidate-only pass cannot substitute for the matched comparison.

1. **Prepare.** Use a clean full checkout and the pinned reference inputs under the standing local scope. Keep raw output private. On a host with the Android build tools and Python on PATH, run these read-only checks from the root in Bash. Require zero exits. Compare each identity and signer digest with the [reference pins](../research/classic-reference.md#reference-pins); stop on a mismatch. Inventory package entries without extracting payloads. An entry list is not a screen map.

```sh
python -B tools/verification/ci.py repository || exit 1
for apk in upstream/official-2.7.6.apk baseline/archived.apk; do
  apksigner verify --print-certs "$apk" || exit 1
  python -B tools/analysis/apk-inspect.py manifest "$apk" || exit 1
  python -B tools/analysis/apk-inspect.py entries "$apk" --limit 0 || exit 1
done
```

For the L1 pilot, set `ANDROID_HOME` to an SDK with Build Tools 35.0.0 and Command-line Tools (latest), plus a suitable JDK on PATH. Run `python -B -m unittest discover -s tests/ci -p test_reference.py -v`. Require `test_pinned_l1` to pass, not skip. It checks length and SHA-256 **before** invoking `apksigner verify --print-certs` and `apkanalyzer manifest print`. The manifest check covers declared identity, selected entry filters and task flags, not behavior. Keep the L3 pass separate.

2. **Isolate.** Use one disposable emulator at a time, no physical device or personal data. Block outbound connectivity at the host and disable mobile data and Wi-Fi before startup. Create a clean snapshot with a known recoverable fallback Home and harmless offline test app. Confirm the fallback opens, and no target package or saved state exists. Stop if isolation, authorization or recovery is uncertain.
3. **Separate.** Restore that snapshot before each track: L1 official, L3 patched and the pinned maintained candidate. Install only that track's verified APK via the emulator's local install UI; never update one over another, import profiles or alter signing. Confirm the installed identity. Start from the icon before assigning Home. Record first frame, onboarding, refusal, chooser, acceptance, Home key and second launch separately. Restore the fallback via system Home settings and verify it after every pass, including failures. Discard the disposable instance if recovery fails.
4. **Trace.** Follow ordinary visible routes through [the gap map](../research/classic-reference.md#prioritized-gap-map), both special pages, workspace, all menus and subentries, and every accessible service entry. For each source state record control and gesture, destination, intermediate overlay, animation, Back, cancellation, interruption and return. Add new keys for popups, hidden-by-default variants, list items, gated or unavailable content and L1-only discoveries. Test with disposable local data only. No operator contact, account, live payment, update, real sharing or consent bypass. If a service blocks progress, record the last visible state and mark downstream behavior UNKNOWN, not an empty catalog match.
5. **Pair.** Match the same inputs, configuration and starting state. Record default and changed value, visible text, font, bounds in pixels and dp, insets, icons, colors, stacking and focus. Keep aligned before/during/after frames, touch coordinates, travel and duration, hit/miss, onset, settle, voice and lip timing privately where permitted. Note system-controlled regions explicitly. Repeat timing-sensitive cases, record sample count and spread, and explain every difference. Do not erase unexplained deltas with a blanket similarity threshold.
6. **Persist.** Compare immediate, background/resume, cold reopen and reboot state. Exercise denial, unavailable material, loss of optional functionality and retries; verify no duplicate events. Run the independent offline checks above and the candidate-only qualification below separately. The Home probe is **not** a reference observer.

Use one sanitized record per key, state and configuration. Include track, revision and APK digest, evidence grade and private record alias, material availability and authority, default, action, expected and observed result, persistence, build, runtime, fidelity, blocker, owner and exception key if applicable. Keep the raw artifacts outside Git. A difference or unavailable observation remains open unless specifically disposed of in the [register](../research/classic-reference.md#exception-register); maintainers review the integrated evidence before acceptance.

### Integrated Home qualification

**Candidate engineering procedure only.** Existing bird, sticker, scene, weather and utility examples exercise machinery. Even a complete pass does not establish an original character, catalog, visual identity or historical semantics.

Use the [candidate record](../research/recovery-status.md#integrated-candidate) to scope [#18](https://github.com/Mustayot/Mimikko/issues/18). Start from a clean checkout of **one revision**, run the [pinned build and package checks](../../app/README.md#clean-build) and keep that exact debug APK locally. Hosted jobs do not retain it. For dependency review also run `./gradlew --no-daemon --dependency-verification strict :app:dependencies --configuration debugRuntimeClasspath`. Investigate unresolved entries, any new SDK or native code, extra exports, queries, storage access, ads, payments or provider routes before proceeding. A native addition requires a per-library ABI and [16 KB alignment review](https://developer.android.com/guide/practices/page-sizes) plus actual runtime tests.

**One disposable offline emulator only.** No personal device, accounts, cached data, AI or outbound traffic. Use a known fallback and a harmless offline launcher target with one stable foreground activity. The [opt-in fixture](../../tests/device/README.md) supplies the target, configurable widget and local postcard check, **not** the fallback. In a private Bash session set `FALLBACK` and `TARGET` to their actual, distinct `package/class` components. Check the original default in Settings and with `adb -e shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME`. Press Home. Stop if it opens a chooser or if the fallback cannot be recovered.

```sh
: "${FALLBACK:?original Home component required}" "${TARGET:?test component required}"
check() {
  python3 -B tools/device/adb-probe.py home-check "$@" \
    --apk app/build/outputs/apk/debug/app-debug.apk --fallback "$FALLBACK"
}
check before
```

Work **one step at a time**. The [probe](../../tools/device/adb-probe.py) only observes. It never installs, changes roles, kills processes or restores Home. Keep the same emulator, APK digest and components throughout; the tool does not maintain session state.

| Manual action | Required checkpoint |
| --- | --- |
| Start from the fallback as above | `check before`: default and foreground are the fallback; no candidate package found, including retained installations |
| Follow [isolated installation](../../app/README.md#isolated-installation-and-recovery); decline selection and return to setup | `check declined`: fallback still resolves, setup resumed. From here on require installed base APK SHA-256 equal to the local file |
| Choose Mimikko, press Home, place the test icon, change palette and tap the uncovered head | `check home`: Home resolves and resumes. Observe **one** reaction returning to idle |
| Launch that icon, return via Home, then launch it again | `check away --target "$TARGET"`, `check home`, then `check away --target "$TARGET"`. Verify actual app, position, palette and no replay |
| While away, run `adb -e shell am kill org.mimikko.launcher` on the disposable emulator only | `check stopped --target "$TARGET"` **before** pressing Home. Require the test activity still resumed and launcher process absent. If it survives, cold restart is NOT_RUN |
| Press Home, then separately recreate the activity and reboot the emulator | `check home` after each return. Recheck saved state, page count, focus, silent idle and next reaction |
| **Even on failure**, restore the original Home manually using the recovery link above; press Home | `check restored` and visually confirm the original launcher is usable. Recover first even if the probe is unavailable |

Exit 0 covers **one snapshot only**. Save its JSON privately; it includes API, advertised ABIs, page bytes, effective display size/density and font setting (null means unknown). Record actual image, navigation, role and permissions manually. Exit 1 means unconfirmed, 2 invalid input. A tool or output-format problem is not a product failure. Keep unsupported, multi-window or ambiguous observations NOT_RUN unless verified independently. Never attach component names, serials, dumps or screenshots.

**Integrated fixture pass.** On the same installation, use the [coverage table](../research/recovery-status.md#feature-coverage) as the checklist. Follow each linked runtime procedure, including tool subentries, cancellation, missing capabilities and persistence. Use a local test widget and local-only share receiver, a synthetic picture and disposable documents. Do not select a real share destination. Combine a changed grid and folder, a placed widget, a selected look, a claimed sticker and a chosen gallery scene; cold-open and check all five together. Changing the layout must not reset the profile or duplicate a reward.

Repeat the [interaction cases](../../app/README.md#integrated-runtime-record) with permission refusal, renderer omission and loss of an isolated network without Internet access, separately. Check keyboard and screen-reader focus, reachability and single activation under enlarged text and system insets. On matched images alternate renderer on/off; compare repeated cold starts, input-to-motion, audio onset and stop, frame times and idle/background work. Use private traces and summarize sample counts and observed regressions; do not infer timing from code. For each run report the configuration, row, source/version, delivery type, expected vs observed result, user impact and retest scope per the record above. Record failures alongside passes.

## CI and evidence

[verified] The [quality workflow](../../.github/workflows/quality.yml) runs on pull requests, pushes to `main` and manual dispatch. A newer run supersedes an older one for the same event and PR or ref. Read the job results for the **current revision**. A skipped job, canceled run or missing check supplies no evidence.

Before running policy tests, install Pillow 12.3.0 on Python 3.10+ with `python -m pip install --only-binary=:all: Pillow==12.3.0`. See the [replay protocol](classic-replay.md) for the two checks that enforce the reference and the remaining coverage gaps.

For an already retryable Launcher3 archive HTTP failure, [input preparation](../../tools/build/prepare_home.py) makes at most one more request to the same URL. Its wait is the greater of a random 2–5 seconds and a valid [Retry-After](https://www.rfc-editor.org/rfc/rfc9110.html#section-10.2.3) delay (seconds or HTTP date). A missing or malformed value uses the random wait. Multiple values or a wait over 30 seconds stop retrieval rather than retrying early. Other inputs and non-HTTP errors keep their existing retry policy.

### Reproduce a check

Use a clean, complete Git checkout. Start at the repository root with Python 3.9+ and Git. The last two commands require Windows PowerShell 5.1; the final command also needs `JAVA_HOME` set to JDK 17 and network access on the first run unless the verified jar is in the ignored tool cache.

```powershell
python -B -m unittest discover -s tests/ci
python -B tools/verification/ci.py repository
python -B tools/verification/ci.py smoke
python -B tools/verification/ci.py rebuild
```

- **Repository integrity** checks the recorded Git tree for the frozen decode and SHA-256 for the four tracked APKs. The [SDK control](../../tests/ci/test_reference.py) runs during policy test discovery on the hosted runner; missing tools fail there. Outside Actions, an unset `ANDROID_HOME` skips the L1 SDK test only. The document check covers UTF-8/LF, one title, a final Sources section and simple relative Markdown links in the root engineering guides and development docs. Code fences are examples, not links. Review anchors, external URLs, evidence and technical claims manually. The hygiene gate rejects errors and reports warning counts; run the clone-level command privately for details.
- **Standalone Home** checks out only the application, root build and verification inputs. It builds with strict dependency verification, runs unit tests and lint, audits the merged manifest and signed debug package, and checks a deliberate synthetic resource mismatch. The legacy tree and generated reference are not needed. No build artifacts are uploaded. When SDK setup or the Gradle wrapper/build fails, its [failure summary](../../tools/verification/home_failure.py) reports a phase, exit status and fixed diagnostic category when one is recognized. The category is a clue, not a root-cause determination. A paired Gradle HTTP diagnostic can also report one allowlisted provider family and status group without exposing endpoints, paths, or responses. The raw log stays on the runner; reproduce the documented command locally for exact messages. The two Standalone Home Gradle steps use [Google's Maven Central mirror](https://docs.cloud.google.com/docs/buildpacks/java#google_cloud_hosted_maven_central_mirror) for Central dependencies and plugin transitives. This selects one Central route, not a retry or a fallback; the Google Maven repository, dependency pins, and strict metadata and artifact verification are unchanged. For an equivalent standalone reproduction, set `MIMIKKO_USE_MAVEN_CENTRAL_MIRROR=true` (PowerShell: `$env:MIMIKKO_USE_MAVEN_CENTRAL_MIRROR = 'true'`); otherwise the usual Central route remains in use. [Pinned input preparation](../../tools/build/prepare_home.py) retries a recognized transient retrieval failure once. For Launcher3 only, this retry uses the official public Git service for the same revision instead of repeating the Gitiles archive request. It respects the existing retry delay or decline decision and still computes the same canonical tree digest before use. The Git subprocess uses an empty scratch profile, strict TLS and only the host settings needed for execution, CA trust and credential-free network routing. If both routes fail, the gate remains red. No source retry or fallback applies to permanent retrieval errors, digest or canonical tree mismatches, or later build stages. Verified inputs replace cache files atomically; the Launcher3 archive is published only after canonical tree verification. Terminal fetch errors give a fixed input category (wrapper JAR, nano compiler or Launcher3 archive) and an allowlisted type for the last attempt, such as name resolution, timeout or an HTTP status eligible for the existing retry. These types do not identify a root cause, and no response text or raw exception detail is relayed.
- **Legacy unsigned reconstruction** follows repository success. Only a PR changing exclusively root or documentation Markdown can omit it. Main and manual runs always include it. Smoke exercises the existing self-comparison and official negative control. The signed historical pair remains NOT_RUN. For the synthetic bad-jar, duplicate-name, case-sensitive name, service payload and signature controls, run `python -B -m unittest discover -s tests/ci -p windows_controls.py -v`.
- **Fresh payload evidence** comes from the rebuild, not the smoke suite. The gate verifies apktool, uses a new temporary framework and output directory, forces assembly and compares each decompressed payload by name and SHA-256. Signature differences are counted separately. An unsigned result need not have the same total entry count or whole-file digest. On failure, read the category counts first. Run the underlying comparison privately to inspect entry details. Never post its raw report.

Standalone Home and Classic replay use the same [failure summary](../../tools/verification/home_failure.py) for the wrapper build. When earlier checks cannot classify a failure, look for HTTP, resolution, daemon, memory or disk markers. The input preparation completion marker alone does not prove that Gradle started. A similar duration across jobs is not evidence of a shared cause. Run `python -B -m unittest discover -s tests/ci -p test_home_failure.py` for synthetic controls.

### Maintain the gates

Keep checkout credentials disabled and permissions read-only. Do not print raw scanner, signer, archive or build output. Do not upload APKs, logs or caches. For the legacy rebuild only the public apktool jar is needed; reuse a verified local copy, not a shared Actions cache containing private inputs. For a tool update, review its source and checksum in the provisioner, then test both an empty and a populated cache. Review action changes against the upstream release before updating full commit pins. Hosted runner patch versions can move; the legacy build checks Java 17 rather than promising an identical host image.

Do not refresh the [input lock](../../tools/verification/ci.py) to silence a failure. Verify the [baseline](../../baseline/README.md), [samples](../../upstream/README.md), [framework](../../dependencies/README.md) and preservation decision first. An intentional legacy change needs the [legacy procedure](legacy-implementation-policy.md). Maintain the distinct application job and review its [input pins and notices](../../app/README.md#inputs-and-maintenance) when updating the toolchain. Keep device evidence separate; neither legacy job validates application behavior.

## Sources

- [Reference ledger](../research/classic-reference.md), [ABI comparison](../architecture/rendering-live2d.md) §7.1, [APK inspector](../../tools/analysis/apk-inspect.py).
- [Product acceptance](../product/vision.md#acceptance) and [feature coverage](../research/recovery-status.md#feature-coverage).
- [Existing test mechanics](testing-and-verification.md), [build tests](../../tests/build/README.md), [surface tests](../../tests/behaviour/README.md), [build guide](build-guide.md).
- [Recovery route](../decisions/0008-reconstruction-route.md), [tracking policy](../decisions/0009-track-the-build-inputs-in-the-private-remote.md).

### Physical Android candidate smoke (manual only)

On trusted `main`, manually run **Physical Android candidate smoke** after reviewing the workflow and adapter.
The default, with `upload` unchecked, only builds and audits the APK; no BrowserStack credential is passed
and no provider request is made. For a single authorized real-device attempt, explicitly check `upload`
and supply the full, independently reviewed current main SHA in `reviewed_source`. The job stops before
building if that SHA no longer matches the checkout. CLI:
`gh workflow run browserstack-candidate.yml --repo Mustayot/Mimikko --ref main -f upload=true -f reviewed_source=<FULL_REVIEWED_SHA>`.
Provision the GitHub Actions environment `browserstack-physical-main` first: **Selected branches and tags**,
one **Branch** rule exactly `main`, no tags or other patterns. The physical job checks the effective
policy and reviewed main tip before building and again before the provider step. A missing, automatically
created or unrestricted environment cannot qualify. The build-only job uses no environment.
Register a distinct App Automate account/key pair as environment secrets `MIMIKKO_DEVICE_MAIN_USERNAME`
and `MIMIKKO_DEVICE_MAIN_ACCESS_KEY` only after applying the rule. These names must not exist as
repository secrets or inherited organization secrets: GitHub resolves secret names across scopes.
Do not reuse credentials accessible via earlier repository-wide secrets. Inventory other consumers before
separately retiring superseded credentials. Never put values into workflow inputs, logs or Git history.
The one-shot job builds an ordinary APK once in a separate unprivileged process group: no local
profiles, private inputs, or external attachments. Checked-in candidate resources for this route must
be XML only, with only the protobuf notice in ordinary assets; external Launcher3 source and Maven
dependencies follow the existing verification pins. The two generated CityPicker assets are admitted
only at their exact reviewed paths, lengths and SHA-256 hashes: the 5,812-byte offline
weather index projection and its separate Apache-2.0 attribution. No raw DB is eligible. The only allowed APK raw input is the pinned
Launcher3 `res/raw/downgrade_schema.json` at its exact packaged path and digest. Every other raw
resource and changed schema bytes remain blocked. A shape failure reports a fixed category, never
a ZIP entry name or bytes. The package audit checks the ordinary shape and
records the exact candidate source, APK byte SHA-256 and deterministic packaged-image inventory digest
before upload. File types alone cannot establish image rights or sensitivity: the approval boundary is
the reviewed ordinary source revision and its pinned build inputs, not a generic media filter.
BrowserStack's session must match the returned upload handle and the selected physical Pixel 7 / Android 13. Session close and APK deletion are each attempted if there is a validated identifier, including on
journey failure. Only BrowserStack's boolean deletion receipt confirms APK removal. Failed cleanup
produces fixed labels and does not replace a primary test failure. If a remote request times out after
acceptance or the runner dies, remote cleanup may be unconfirmed; review the private account rather
than automatically retrying. This workflow does not publish the APK or a session link and does not
collect screenshots, raw UI dumps or reference input. BrowserStack can issue tokenized links that
this workflow never sends or publishes. Its Appium text logs cannot be disabled; the provider can retain
them and session metadata after APK removal. The smoke exercises the launcher-icon intent, explicit offline exit and visible Workspace,
then tries the hardware HOME key without assigning a default launcher. This does not establish full onboarding,
installed-byte equality after device provisioning, actual Home role ownership, character rendering or 2.7.6 parity.
Run the network-free controls with `python3 -B tests/ci/test_browserstack_candidate.py`.
