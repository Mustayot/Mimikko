# M115 manual external widget drop (WIP, no route)

This is an isolated descendant of the reviewed automatic widget pin, not an
enabled long-hold or another automatic-pin PR. The confirmation still hides
the unsupported drag hint. The automatic v1 receipt and placements are
unchanged. A manual receipt must not fall back to automatic allocation.

## Source

The frozen [AddItemActivity](../../reference/source/com/android/launcher3/dragndrop/AddItemActivity.java)
starts a global native preview drag on long-hold. The
[PinItemDragListener](../../reference/source/com/android/launcher3/dragndrop/PinItemDragListener.java)
creates a PendingAddWidgetInfo for the widget request and the native
[PinWidgetFlowHandler](../../reference/source/com/android/launcher3/dragndrop/PinWidgetFlowHandler.java)
accepts the system request with the allocated widget ID; it suppresses the
normal provider configuration Activity in this request path. The maintained
PendingItemDragHelper already defers widget allocation until a genuine desktop
drop. The existing private shortcut drag is the relevant token-ownership seam:
no PinItemRequest should pass through the public Home intent.

## Tested ownership and geometry unit

[WidgetPinDestination](../../app/src/main/java/com/android/launcher3/WidgetPinDestination.java)
projects the actual drag visual center to an immutable full rectangle, includes
the exact positive ordinary screen ID, grid dimensions, cell and footprint,
inverts the whole multi-column rectangle for RTL, and rejects a malformed,
outside or clipped rectangle rather than clamping into an edge or finding a
different vacancy. The UI/native occupancy fence is still to be connected. The [receipt owner](../../app/src/main/java/com/android/launcher3/WidgetPinOwnership.java)
and [strict private store](../../app/src/main/java/com/android/launcher3/WidgetPinReceiptStore.java)
retain that destination across QUEUED/CLAIMED and cold reads; automatic v1
records remain byte-compatible and only manual records use v2. The exact
destination participates in receipt equality/CAS. The native worker now admits a v2 receipt only on its initial durable ordinary
page, with unchanged grid and vacant full footprint under the model lock; the
checked writer and terminal claim cleanup are shared with automatic pins.
Typed topology rejects this path, and no auto-allocator fallback is possible.

Four host suites passed 471 rectangle/RTL/clip controls, 46 ownership
controls (including exact manual cold claim), 36 store controls and the
previous 275 Android confirmation controls. The existing actual pinned
receiver/model/allocator/reconcile probe passed 494 controls. The exact prior WIP failed on the first intended
manual rectangle; with the worker connected, synthetic persisted receipts
place only that cell or retire on occupancy, missing page, changed grid,
typed topology, failed writer, lost binding or Home role. The deferred
loaded-worker case and 21 adjacent shortcut-queue cases pass. Strict pinned
patch application and scoped Android API35 compilation passed. No real Android drag or consent is claimed.

## Tested private controller stage

The actual controller now accepts a manual destination only with a fresh native
vacancy predicate. The pinned footprint and current grid are checked before
allocation and again at Android acceptance. Its live attempt and durable
receipt carry the exact destination. The automatic callback cannot consume a
manual binding; a matching manual callback with a wrong returned ID, invalid
provider/profile or missing destination cannot accept it. A refused manual
subrequest terminates the relinquished visit (no automatic retry). The
controller retains no Activity or view predicate across rotation; the Home
result owner still needs to re-supply its exact current vacancy check.
These APIs are internal and unconnected to any manual gesture in this WIP.

The actual controller/Activity host passed 428 controls, including the manual
direct-grant and explicit system consent scenarios on synthetic platform peers,
and the native worker/reconcile total passed 647. Scoped API35 compile passed.
No Android grant or actual installed widget is claimed.

## Tested native Home consent handoff

The private [ManualWidgetPinConsent](../../app/src/main/java/com/android/launcher3/ManualWidgetPinConsent.java)
owns one controller and exact rectangle across a genuine system binding
subrequest. It uses a distinct positive activity-result code, the existing
native Home pending-request lock and private allocated ID/provider identity;
no PinItemRequest, UI predicate or Activity is persisted. The current bound
ordinary page is checked before allocation, before accepting the exact
platform result and again in the worker. Covered/recreated Home revalidates
the existing page; stale old Activity callbacks, missing or changed geometry,
new typed topology, role loss, cancelled or foreign ID results, failed
system launch and process death cannot accept. Cold pending state only
permits serialized cleanup of its owned unused ID; saved favorites and
queued/claimed receipts remain protected. Existing widget result routes
still take their prior paths.

The old native HostedWidgets route rejected the reserved manual result-code
range in the new host fixture; candidate total is 854 native model,
controller, reconciliation and Home handoff controls. The scoped pinned
Android API35 compile includes the actual new owner and the exact four
modified HostedWidgets routing methods; actual installed Android remains
NOT_RUN. No preview long-hold or desktop drop route calls this helper yet.

## Remaining connected work

1. Use the existing private long-hold process-local ownership pattern and the
   native drag helper, with the exact provider/preview and no caller RemoteViews.
   Require actual native drop on a vacant full ordinary rectangle, no extra
   page, hotseat, folder, alternate cell, neighbor movement or silent resize.
   Validate hover/draw and release geometry. Original nearest-vacancy/resizing
   behavior outside this conservative rectangle is a separate parity gap.
2. Connect the now-tested native Home consent owner to the real private
   drag transfer only after a valid exact desktop drop. No acceptance from
   caller-supplied intents or arbitrary provider paths.
3. Keep the now-connected ordinary worker fence and its no-fallback behavior
   unchanged while integrating the UI consent path. Typed optional Companion
   remains unsupported for manual widget drops; the reviewed automatic
   placement branch remains untouched.
4. Add the actual native source/host journey, negative controls, pinned SDK
   compile, and manifest/shortcut regressions before enabling long-hold.
   Installed Android, real widget drop/consent, provider behavior and paired
   official 2.7.6 remain NOT_RUN. No new privileges, external content or private
   device data are needed.
