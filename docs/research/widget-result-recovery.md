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

## Configure an existing bound widget

**PROVISIONAL P8, #13.** The readable [L3 Launcher](../../reference/source/com/android/launcher3/Launcher.java) opens request 13 when a pending widget is ready to configure and its ID is already valid. On cancellation the pending slot remains. Request 12, which binds an ID, is separate. The candidate restores only 13; it never allocates or binds an ID during this journey.

The ordinary workspace click delegates to [HostedWidgets](../../app/src/main/java/com/android/launcher3/HostedWidgets.java). A current-profile pending Home row with `FLAG_UI_NOT_READY` and a still-bound provider with configuration can open Android's [host configuration activity](https://developer.android.com/reference/android/appwidget/AppWidgetHost#startAppWidgetConfigureActivityForResult(android.app.Activity,%20int,%20int,%20int,%20android.os.Bundle)). The request keeps the provider, owned widget ID, saved database row and rectangle. A success can update only that same pending slot after rechecking the binding. As in Launcher3's reinflation path, the old view is removed without deletion and the same saved item is rebound. A canceled, malformed, superseded, revoked or unsupported request never writes, allocates or deletes. Existing results use the same owned-stage deferral/ID-only snapshot as fresh drop, but cleanup cannot abandon the saved widget's ID. In safe mode, for another profile, or when a provider is unavailable, the placeholder remains.

[Verified, host] `python3 -m unittest discover -s tests/ci -p test_pending_widget_setup.py -v` runs the real ordinary click delegation and production widget stage/configuration/identity logic against synthetic Launcher and Android seams. It covers same-ID success and an unchanged row reconstructed after recreation, canceled/unavailable setup, malformed or foreign result IDs, moved/resized/replaced rows, stale views, revoked grant or wrong profile, and fresh-drop isolation. The existing deferred-result probe passed 37 controls. The exact Launcher hunk applied to the pinned upstream source, and production HostedWidgets and WidgetDrop compiled against SDK 35 with Launcher-side seams.

[Not run] Actual home touch, provider UI, Android result delivery, platform host parceling, cold process recovery and paired official 2.7.6 comparison. The explicit request 12 reconnect is separate below; provider auto-rebinding, resize and non-Home widget hosts are outside this configuration path.


## Reconnect one saved widget after its binding is lost

**PROVISIONAL P8 / #13.** In [L3 Launcher](../../archived/decoded/smali/com/android/launcher3/Launcher.smali#L2503-L2594),
a tap on the pending widget looks up that provider and profile, sends
request 12 for an allocated invalid ID, and uses request 13 separately
for a widget needing configuration. [The result branch](../../archived/decoded/smali/com/android/launcher3/Launcher.smali#L1537-L1625)
keeps a canceled slot pending. This is static donor evidence, not an
observation of 2.7.6 platform grants or cold restore.

In ordinary Home, a settled, attached placeholder can now reconnect a saved
current-profile Android widget whose binding no longer exists. The exact
provider must still be available and fit the saved rectangle; app-owned Weather and cross-profile or custom
providers are excluded. Only an explicit tap opens Android's resolved
system permission dialog for a **new host-owned allocation**. No direct
bind attempt runs during inflation, app install, startup, or after cancel.
Returning a different ID or using a changed provider, grant, row, profile,
cell or span leaves the existing position untouched. The old ID and
other allocations are not taken from a callback or deleted.

The owned result uses the existing warm/deferred widget snapshot and
writes only the binding ID and restore state on the native model worker.
The row must still have the captured state in both the model and SQLite;
a second saved owner of the replacement ID prevents the update. A provider without setup completes immediately. If Android declares a configuration
activity, request 12 instead saves the new ID and UI-not-ready state together.
Only the same current Home owner, on the same focused existing cell and topology
revision, may immediately open the provider's own configuration flow (request 13).
Otherwise the committed placeholder remains available to tap; a cancel, cold reopen
or failed launch does not start new consent or release an already bound ID.
An accepted request 13 only clears the exact pending row if the worker and SQLite
still agree on its provider, ID, profile, geometry and destination revision.
Canceled, moved, superseded, and duplicate cases do not create another widget. While the write is pending,
another tap on that same saved favorite opens no new consent screen;
another favorite can still be selected. Failure releases the slot for
a deliberate retry. Failed/canceled allocation cleanup checks that no
saved widget owns it and does not sweep other IDs.
This is not an automatic restore or a change to Fresh Drop, user/profile
access or Manifest permissions.

Run `python3 -B -m unittest discover -s tests/ci -p 'test_*widget*.py' -v`.
The reconnect probe exercises the real consent dispatch, callbacks and
native writer with synthetic Android seams. It executes the production
compare-and-set selection against disposable SQLite rows and checks cold
reopen. Separate pinned Launcher3 probes cover existing result deferral
and Widget Families. Real Android consent, provider IPC, rotation, device
database, and paired 2.7.6 are **NOT_RUN**.
