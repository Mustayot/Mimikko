# M115 external widget pin ownership (WIP, not a reachable feature)

This isolated checkpoint is intentionally **not integrated**. The maintained
manifest continues to admit only shortcut confirmation. Do not merge or enable
a widget action on the strength of this unit. No Android provider is queried,
consent requested, or favorite committed by this checkpoint.

## Donor and maintained gap

The frozen [manifest](../../archived/decoded/AndroidManifest.xml) lists
both Android confirmation actions. [AddItemActivity](../../reference/source/com/android/launcher3/dragndrop/AddItemActivity.java)
`pg` obtains the current widget provider and size, `onPlaceAutomaticallyClick`
allocates the host ID and requests Android binding if necessary, `aY`
passes the ID into PinItemRequest acceptance and the native install queue.
`onActivityResult` handles the system refusal. The candidate's
[private confirmation activity](../../app/src/main/java/com/android/launcher3/dragndrop/ClassicShortcutPinActivity.java)
and manifest support only shortcuts. The parent manifest assertion (requiring
one widget confirmation) fails at `40e98c8`.

A manifest change alone would be unsafe. The pinned `InstallShortcutReceiver`
drains its queue before the model task's loaded check; its widget record is
not a confirmation-owned allocation. [HostedWidgets](../../app/src/main/java/com/android/launcher3/HostedWidgets.java)
reconciles host allocations against saved favorites and existing rebind leases.
The system result ID must not authorize a different allocation, and the
queued ID must remain protected until a serialized model disposition.

## Verified isolated unit

[WidgetPinOwnership](../../app/src/main/java/com/android/launcher3/WidgetPinOwnership.java)
defines the exact-ID/provider/profile/footprint receipt, atomic storage
comparison, one active consent allocation, acceptance-to-receipt lease,
durable QUEUED-to-CLAIMED worker handoff and terminal disposition.
It accepts no receipt until the supplied real system acceptance returns true.
The caller is required to supply the exact live binding and to use only the
owned allocated ID for cleanup. Returned IDs do not choose the deletion target.
A queue survives a cold reopen of the store; a CLAIMED record cannot be
requeued after interruption. An unreadable receipt store is not an empty
sweep authorization. Safe cleanup must preserve an already committed favorite.

`python3 -B -m unittest discover -s tests/ci -p test_widget_pin_ownership.py -v`
compiled the actual core with Java 8 source/target and passed 41 synthetic
owner/store controls (no device, no Android service or real consent).

[WidgetPinReceiptStore](../../app/src/main/java/com/android/launcher3/WidgetPinReceiptStore.java)
adds the private SharedPreferences CAS backing with a strict canonical
component/profile/footprint/phase record. Its synchronous commit must succeed
before ownership advances. The failed-commit control reproduces changed
process memory even though disk commit reports failure; the store restores the
prior value or quarantines all process-local reads and sweeps if rollback is
also uncertain. The isolated store test passed 31 controls; the preceding 41
ownership controls still pass. This is a synthetic preferences test, not an
Android disk durability observation.

## Remaining integration before any manifest route

1. The disconnected [widget confirmation Activity](../../app/src/main/java/com/android/launcher3/dragndrop/ClassicWidgetPinActivity.java) and
   [Android controller](../../app/src/main/java/com/android/launcher3/WidgetPinRequestController.java) are staged and host-tested,
   but not registered. They check current Home
   role/unlocked profile and validating actual Android PinItemRequest type,
   provider, label, profile and displayed grid footprint. Allocate only upon
   the user's owned Add tap. Use the exact system bind dialog when direct
   allowed binding is refused, reject unexpected result IDs, clean up on
   cancellation and activity lifetime invalidation. Preserve token identity
   across legitimate platform callback transitions. The original controller and
   request survive an in-process Activity rotation; process death never restores
   an unaccepted numeric allocation from a Bundle. Existing-widget cleanup checks
   saved favorites on the model worker. The requesting app owns
   configuration for Android's requestPinAppWidget contract; the existing
   widget-picker configure path remains separate. See [Android API documentation](https://developer.android.com/reference/android/appwidget/AppWidgetManager#requestPinAppWidget(android.content.ComponentName,android.os.Bundle,android.app.PendingIntent)).
2. Connect the tested app-private receipt store with one process-wide owner.
   The accepted receipt must be
   created only after the actual PinItemRequest.accept succeeds, and have
   no arbitrary caller payload, token, or options persisted.
3. Connect the existing native install flush and model allocator: don't
   consume before the model executes; revalidate actual host membership,
   exact provider/profile, size, Home role and lack of an already saved
   widget ID immediately before insertion. Confirm the actual write and
   release/retire the receipt exactly once. Protect queued and worker-owned
   allocations in HostedWidgets.reconcile and use the serialized favorite
   existence check before cleanup. Cover cold queue, loading, duplicate
   result, unavailable binding, changed grid, delayed worker, failed write
   and committed favorite recovery on the exact pinned native code.
4. Only after the real confirmation/receipt/worker chain passes its host and
   Android API compile checks, expose the unexported action and add manifest
   and native callback regression coverage. Manual preview drag remains
   a separate gap; no private provider, media, credentials or permissions
   are introduced. Installed Android and paired official 2.7.6 are NOT_RUN.

The disconnected actual confirmation and Android controller host test passed 198 controls; real Android/API compilation and model handoff remain NOT_RUN.

## Native model checkpoint

The [confirmed widget item](../../app/src/main/java/com/android/launcher3/ConfirmedWidgetPin.java)
joins the existing native install flush only when the model worker executes.
It retains a QUEUED receipt when BaseModelUpdateTask skips a not-yet-loaded
model, revalidates exact current host/provider/profile/footprint and saved ID,
and claims once before allocating. The patched AddWorkspaceItemsTask uses the
existing ordinary/typed free-cell allocator; an ordinary new page rank must
be durable before its widget row. An ordinary widget row uses the existing
checked PlacementBatch and is published only after its model commit; the
typed path uses its existing atomic rank/favorite transaction. All claimed
items receive terminal disposition even on a failed/rejected worker visit.
HostedWidgets reconciliation now captures accepted/in-flight IDs and rechecks
the current receipt owner before deletion. No system confirmation action is
registered yet.

The pinned Launcher3 archive had all 714 files and the exact repository tree
digest. The regenerated two native zero-context patch sections reapplied
strictly. The actual lazy receiver, BaseModelUpdateTask.run, allocator and
GridOccupancy host probe passed 272 controls (including the consent journey):
unloaded model, accepted exact widgets, late binding loss, saved-ID refusal,
failed writer, full ordinary grid rank allocation, and revoked Home role.
Run `python -B tests/analysis/run-widget-pin-native-model-probe.py NATIVE_ROOT`
against the materialized pinned overlay. Remaining before exposure: reconcile
race/typed and rank-failure host controls, existing native shortcut queue
regression, Android API compilation. Android consent, install, manual widget
drag, and paired 2.7.6 remain NOT_RUN.
