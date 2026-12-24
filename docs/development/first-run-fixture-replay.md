# Candidate first-run replay

Use the [existing candidate workflow](../../.github/workflows/companion-fixture.yml) to exercise M143 and unavailable M144 on a clean, isolated API 28 x86 guest. No original APK, default Home assignment, account or protected data is used. This is independent of the [Classic plan and comparison](classic-replay.md).

## Observations

| Stage | Required candidate observation |
| --- | --- |
| Invalid name | Enter through MAIN/LAUNCHER, pass welcome, agreement, occupation and birthday, delete the name, and press Next. An empty name editor is still present after sufficient transition time. Toast contents are not asserted. |
| Incomplete cold re-entry | Type the synthetic draft without submitting; force-stop and reopen through the icon. Welcome returns and revisiting the editor shows the initial name. |
| Confirmation | Enter the synthetic name and explicitly choose Do not set. Confirm the displayed name, occupation and current Home No. No system picker is requested. |
| Completion and offline Home | Advance from confirmation. Unavailable preparation and Retry appear. Choose the offline exit; verify the Workspace, swipe right to the ordinary Services grid visibly inside Workspace and spanning both swipe anchors, then swipe left and verify the Workspace without Services. This path needs no character or development menu. |
| Warm and cold re-entry | Reopen through the icon without stopping: the Workspace returns without preparation. Force-stop and reopen through the icon; the same preparation state returns without requiring the guide. No real assistant is prepared. |

Only unique, enabled controls owned by the verified candidate can be tapped. The [API 28 input tool](https://android.googlesource.com/platform/frameworks/base/+/android-9.0.0_r61/cmds/input/src/com/android/commands/input/Input.java) supports batched delete keys. The [API 28 input method service](https://android.googlesource.com/platform/frameworks/base/+/android-9.0.0_r61/services/core/java/com/android/server/InputMethodManagerService.java) reports whether the keyboard is visible before Back. Transient XML is deleted; only fixed checkpoints and failure stages are emitted.

If the API 28 dump command returns success but explicitly reports that it did not obtain an idle state or a root node, first-run discards that capture even if XML is readable. Once per journey it may take a new read-only capture, using a fresh path, bracketed by the same focused candidate Launcher window. It still requires the normal owned hierarchy and the original stage-specific controls. A transport, ownership or cleanup failure blocks; no tap, swipe, Back, launch, or entire workflow is repeated.

## Workflow and limits

Manual workflow dispatch accepts `companion` (default), `first-run`, or `both`. Fixture pull requests use `all`, which adds the [missing-renderer case](companion-missing-renderer-replay.md) as a separate clean case after this pair. The original `both` option still selects only companion and first-run. This shares one build and one disposable AVD. In both mode the companion journey runs first and reports its own result. A functional companion failure remains a failed aggregate result, but does not suppress first-run if the verified environment and foreground checks held. Recheck loopback, guest profile and matching APK before clearing only the synthetic debug candidate's data. Require the reset to succeed. If any isolation, APK, transport, foreground or reset check fails, do not enter first-run. The first-run case also verifies the APK/profile and requires fresh Welcome. Do not use this reset path on a developer or user device.

The host controls simulate normal navigation and reject empty-name acceptance, lost or unintended profile writes, unexpected Home results and foreign/ambiguous controls. Android behavior requires the dedicated hosted run. Direct system HOME entry, actual role picker, paired 2.7.6/v19 evidence and exact write timing remain separate. Keep #40 open.

## Sources

- [Restoration pilot #40](https://github.com/Mustayot/Mimikko/issues/40), [first-run recovery](../research/first-run-recovery.md), [existing companion fixture](companion-fixture-replay.md).
- [Driver](../../tools/verification/first_run_fixture.py), [host controls](../../tests/ci/test_first_run_fixture.py), [isolated runner](../../tests/parity/offline.sh).
