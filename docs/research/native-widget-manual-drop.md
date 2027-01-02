# M115 Android widget pin: manual preview drop

**PROVISIONAL #12/#13/#33**, following the separately reviewed
[automatic widget confirmation](native-widget-pin.md). A still-valid genuine
Android widget pin request can now start a native global drag from its private
preview and choose a full vacant rectangle on an already existing ordinary
desktop page or its explicitly offered ordinary temporary extra page. This is source/host recovery, not installed Android or paired
official 2.7.6 acceptance.

## Source and private entry

The frozen [AddItemActivity](../../reference/source/com/android/launcher3/dragndrop/AddItemActivity.java)
starts a native global preview drag on long-hold, brings Home forward, and
relinquishes the confirmation. [PinItemDragListener](../../reference/source/com/android/launcher3/dragndrop/PinItemDragListener.java)
creates a PendingAddWidgetInfo for the widget request; its native
[PinWidgetFlowHandler](../../reference/source/com/android/launcher3/dragndrop/PinWidgetFlowHandler.java)
accepts the actual system request with the allocated widget ID, suppressing
the normal provider configuration Activity for this pin flow. The maintained
PendingItemDragHelper already forbids widget allocation before an admitted
desktop drop. The previous automatic-only confirmation hid the drag hint and
had no preview long-hold listener.

The [confirmation](../../app/src/main/java/com/android/launcher3/dragndrop/ClassicWidgetPinActivity.java)
now uses the existing hint and ordinary native preview. A genuine attached,
focused, resumed single-pointer preview hold owns the action; a covered,
detached, cancelled, obscured, multipointer or invalid request cannot start
the drag. The active
[private widget transfer](../../app/src/main/java/com/android/launcher3/dragndrop/ClassicWidgetPinDrag.java)
reuses the real BaseItemDragListener and PendingItemDragHelper. It matches
the native per-drag MIME and the exact pending widget object, admits only
the matching native ACTION_DROP, and is mutually exclusive with private
shortcut preview drags. The public Home navigation contains no request,
provider, allocation or configuration payload. No caller RemoteViews is
loaded. A refused OS drag leaves the confirmation; the separately explicit
Add remains available. Once a global drag starts the old confirmation
cannot press Add or resume its request on recreation. Cancellation,
replacement and timeout retire the exact transfer and its own native
driver, not an unrelated drag.

## Rectangle, consent and receipt

[WidgetPinDestination](../../app/src/main/java/com/android/launcher3/WidgetPinDestination.java)
maps the native visual center to the actual laid-out grid, including the
rounded left margin and whole multi-span RTL inversion. Workspace requires
an attached current settled ordinary page, its full visible rectangle,
exact shown spans and vacancy. The native outline uses that same rectangle;
off-grid, clipped, occupied, hotseat, companion, side/moving or invalid
surfaces cannot advertise or accept a destination. Release reprojects the
actual final position; it cannot use a stale hover or move an existing item.
There is no automatic page hunt, folder, resize, nearest alternative
vacancy, or ordinary widget fallback. The explicit ordinary extra-page
journey is versioned separately below.

The [private Home consent owner](../../app/src/main/java/com/android/launcher3/ManualWidgetPinConsent.java)
retains the genuine controller and exact rectangle, not a strong Activity or view reference.
The [controller](../../app/src/main/java/com/android/launcher3/WidgetPinRequestController.java)
allocates only on a qualified native drop, rechecks provider/profile/role and
the exact native rectangle before actual Android acceptance, and uses an
existing system grant or the real system-only bind Activity. The private
positive result-code range (0x4000–0x4fff, inclusive) is disjoint from
other Activity owners. Native Launcher's first result pre-handler invokes
[AppUninstallRequest.accept](../../app/src/main/java/com/android/launcher3/AppUninstallRequest.java),
which consumes 0x5a00–0x5fff even when no uninstall is pending. The former
manual range admitted that collision. Manual codes advance monotonically
through their finite range; exhaustion retires any unaccepted allocation
without launching another consent or retaining a result lock. A previously
granted direct bind needs no result code. The native Home pending-request
lock preserves the actual controller across legitimate in-process Home
recreation. Result data cannot replace the allocated ID. Refusal terminates
this relinquished preview visit; there is no automatic bind or retry. Stale
old Activity/stage, invalidated provider/role, changed geometry, failed
launch and process death cannot accept. Cold pending state contains only
the private saved allocation identity and permits serialized cleanup of an
unused host ID; saved rows and accepted receipts remain protected. The
ordinary widget and automatic pin routes retain their prior semantics.
The reviewed widget action and permissions are unchanged.

The [receipt owner](../../app/src/main/java/com/android/launcher3/WidgetPinOwnership.java)
and [store](../../app/src/main/java/com/android/launcher3/WidgetPinReceiptStore.java)
retain the destination across QUEUED and CLAIMED including a cold read.
Automatic v1 is byte-compatible; manual v2 includes the exact screen,
grid, cell and footprint in its canonical encoding/equality/CAS. The
existing native lazy install queue and model worker revalidate the actual
provider binding, current profile and unused ID, initial durable ordinary
screen, unchanged grid and full vacancy under the model lock. The
checked PlacementBatch commits at exactly those coordinates. A late
collision, absent page, changed grid, retired role, rejected/failed writer
or typed topology retires the claim without another page or cell search.
Native reconciliation protects the exact allocated/queued/claimed IDs
until disposition; cleanup cannot delete an already saved favorite.

## Explicit ordinary new-page drop

The frozen [Workspace](../../reference/source/com/android/launcher3/Workspace.java)
`mM/mO` creates the temporary page (-201); `mS` swaps it for a positive
durable ID and publishes rank; the external `a(DragObject)` admission invokes
that step after vacancy/reorder admission. The donor PinItemDragListener
constructs both pending shortcut and pending widget items. We restore the
ordinary external-pin extra-page route without copying the original early
rank write into the cancellable Android consent window.

Each eligible private native drag offers only its own transient last page.
The user must actually navigate to its settled visible rectangle and release;
no existing empty page is converted or pruned on cancellation. The page
view is removed at drag end, including denied or abandoned consent. A new-page
consent retains weak exact Home/page anchors and ordered durable predecessors;
a rebuilt Home or rebound predecessor is not the same uncommitted offer.
Existing positive-screen consent retains its separate behavior.

An accepted widget's canonical v3 private receipt adds exactly the prior
ordered durable page IDs to the unchanged rectangle, and cannot be decoded as
v1 or v2. The native model worker checks actual receipt claim, provider/profile,
grid, role and unused widget ID. The native ModelWriter checks current model
and database rank order, allocates a positive ID and atomically asserts the
exact rank rows, absence of conflicting/new-page favorite and widget ID, and
inserts the page rank and favorite in the same existing PlacementBatch/provider
SQLite transaction. Refusal or rollback never hunts another page. The saved
rank and item are reread through native model reload. The exact selected
temporary owner's process-local landing continuation follows the actual
accepted widget ID (or corroborated shortcut object), then only an actual
committed screen ID. Cleanup transfers only that selected view's continuation
to its predecessor; navigation, a new Home intent, local touch, stale
callback, changed grid or mismatched appended order retires the visual
continuation. The same eligible Home captures it before native
`startBinding` clears views and consumes it once in the actual
`bindScreens` reveal selection. A resumed bind may already have set the
loading flag; actual attached identity remains the qualification. The
durable receipt carries no visual promise across process death. The
precise original transition/animation remains unqualified. No optional typed companion
topology is activated. An accepted OS authorization remains distinct from
local placement.

## Verification and boundary

- Exact automatic-only preview failed the new host assertion
  `native preview has no manual long-hold action`. The geometry WIP
  failed intended manual worker placement before its exact-cell path, and
  the controller WIP failed the manual result-code assertion before native
  Home connected it.
- Four focused host suites passed 449 controller/Activity controls, 471
  full-rectangle/RTL/clip controls, 46 ownership controls and 36 strict
  receipt-store controls. The actual pinned
  [native model/drag probe](../../tests/analysis/run-widget-pin-native-model-probe.py)
  passed 1,662 cumulative controls (1,586 before the result-code repair). It executes the maintained private drag
  and confirmation, actual native BaseItemDragListener, Home attach guard,
  native DragController drop/cancel-source bodies, exact Workspace
  admission/feedback/drop, actual visual-center and outline calculation,
  existing receiver/model allocator and HostedWidgets result/reconcile
  bodies on synthetic framework, layout, database and provider peers.
  Matching MIME, real-token transfer, source recreation/replacement,
  refused visual start, final-release changes, RTL, clipped/occupied
  cells, role/typed loss, consent direct/denied/stale/rotated/cold,
  late occupancy and failed writes are distinguished. The exact prior
  0x5a00 synthetic consent failed through the actual native Launcher
  pre-handler and actual uninstall accept method: cancellation left the
  widget result lock retained. The corrected host checks the entire
  16-bit code space, the existing uninstall and Home-choice pre-handlers,
  adjacent reserved ranges, stale callbacks, the final two manual codes,
  exhaustion, direct bind without a code and cold last-code disposition. No simulated system
  success is claimed as a real Android consent or installed widget.
- The existing manual shortcut probe including mutual exclusion, 21 native
  shortcut queue cases, two shortcut confirmation/manifest tests and seven
  Home manifest tests passed. The native patch applies with zero fuzz to
  the exact public Launcher3 pin. Scoped Android API35 compilation using
  official SDK classes, actual pinned BaseItemDragListener, DragSource,
  DropTarget and DragOptions, the actual new owners and exact changed
  native method bodies passed. Narrow peers are not a full Gradle APK
  build.
- The conservative ordinary-only destination excludes optional typed
  Companion topology. The original nearest-vacancy/resizing, caller RemoteViews preview, and fully matched original drag animation
  outside this exact rectangle remain separate parity gaps.
- Exact `def542f` native Workspace negative control fails
  `native manual drag did not offer its own temporary page direct`.
  The forward native drag/model probe, 47 receipt-store
  controls and 225 native transaction/rollback/cold reopen controls exercise the explicitly selected
  new page, committed-page reveal after direct and deferred consent, selection-retirement controls, canceled/unowned page, changed
  order/owner, wrong provider/grid, write failure, and cold private receipt.
  The disposable file-backed SQLite peer checks reopened rank/favorite state;
  this is not a real Android restart. The earlier candidate's independent
  selected-at-drop=-201 / displayed-after-cleanup=42 / committed=17 observer
  failed. The forward bind route selects the exact committed screen while
  same-owner selection remains current, keeps later navigation including
  away-and-back, and never replays a cold queued receipt's visual continuation.
  The current source-8/API35 scoped
  compilation, native shortcut preview/dock, native target/hover (25)
  and adjacent shortcut queue (21) checks passed.
- Installed Android, real global drag, task/window routing, binding consent,
  provider behavior, true process death and paired official 2.7.6 remain
  **NOT_RUN**. Test the actual requestPinAppWidget API with an authorized
  disposable provider on a selected Home, not a direct launch or forced
  platform success. Full hosted build/CI and independent review are still
  required.
