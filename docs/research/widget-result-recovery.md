# Hosted widget results during workspace loading

This P8 recovery under [#13](https://github.com/Mustayot/Mimikko/issues/13) concerns the result of an **explicit** ordinary widget drop. It does not restore widget plugins or add automatic rebinding.

## Source and ownership

- The [2.7.6 ordinary bind and configuration trace](../../app/README.md#widget-and-card-runtime-record) supports separate system consent (request 11) and provider configuration (request 5). It does not establish installation or rotation behavior on a device.
- L3 [Launcher.smali lines 1261–1298](../../archived/decoded/smali/com/android/launcher3/Launcher.smali#L1261-L1298) queues a result if the workspace is loading. [Lines 1682–1700](../../archived/decoded/smali/com/android/launcher3/Launcher.smali#L1682-L1700) restore the queued result, [lines 8036–8064](../../archived/decoded/smali/com/android/launcher3/Launcher.smali#L8036-L8064) replay it after binding, and [lines 11330–11358](../../archived/decoded/smali/com/android/launcher3/Launcher.smali#L11330-L11358) save the pending request and result separately. The maintained app already had those three stages.
- In the maintained branch, the loading path used to store the most recent result before checking its owner. An unrelated result or a result for the other widget stage could replace the queued response. The replay then ignored the mismatched callback but did not complete the actual pending request.
- [Launcher](../../app/launcher3.patch) now checks the pending request code before writing or clearing the queue when either side is a widget stage. During loading, the first result for the matching stage stays in the existing saved state; subsequent same-stage results cannot replace it. [HostedWidgets](../../app/src/main/java/com/android/launcher3/HostedWidgets.java) keeps only the numeric widget ID from a deferred result, not action, grants or provider-defined extras. Missing ID retains the pending-allocation fallback; a malformed explicit ID is invalid, not another allocation. After binding, the existing validator still checks the allocated ID, exact provider, profile and current vacant rectangle before committing. No new intent destinations, allocation, loading flag, database schema, permissions or non-widget replay policy.

The first-result latch and copied ID are candidate safeguards, not a claim that classic imposed the same duplicate-callback policy.

## Verification

Run the [synthetic callback probe](../../tests/analysis/run-widget-result-probe.py) on JDK 21 against the actual patched Launcher3 source created by the [standalone preparation](../../app/README.md#clean-build):

```sh
python3 tests/analysis/run-widget-result-probe.py app/.launcher3/src/com/android/launcher3/Launcher.java
```

The probe compiles the exact Launcher result, state and completion methods with synthetic Android and widget-coordinator doubles. It passes the ordinary single-result control on the old source, then reproduces loss when an unrelated or wrong-stage result arrives before binding. The two targeted mutations without the first-result latch or ID-only snapshot fail their respective controls. The fixed source passes 21 controls, including two successive recreations, cancellation followed by a duplicate success, ordinary result isolation, one owned configuration/placement path, malformed and foreign IDs, and a destination that became occupied. The five existing WidgetDrop JVM tests and a scoped Java 8 compile of HostedWidgets and WidgetDrop against the official API 35 JAR also passed. The grid-PR projection preserved all six callback/state methods; replacing only the result method there passed the same probe. These are source and synthetic tests, not actual Android saved-state serialization, provider UI, rendering, database writes, or device result delivery.

The [classic first-run replay](../development/classic-replay.md) covers M46, not P8. Full application build/lint for this change, real bind consent/refusal, provider configuration, rotation/process death, provider removal, existing-slot restore and official visual/interaction comparison are NOT_RUN. Verify on a disposable test-provider profile without account, live network or user widget data.
