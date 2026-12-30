# M115 Android widget pin: automatic placement

**PROVISIONAL #12/#13/#33.** A third-party app's genuine
Android `AppWidgetManager.requestPinAppWidget()` request may reach the selected
Mimikko Home's private confirmation, and an explicitly accepted, bound widget may
be placed automatically on the ordinary desktop. This record covers the
automatic-only checkpoint; the subsequent separately tested
[manual preview drop](native-widget-manual-drop.md) uses the same private
confirmation. Installed Android and paired official 2.7.6 remain NOT_RUN.

## Source and entry boundary

The frozen [manifest](../../archived/decoded/AndroidManifest.xml) lists both
confirmation actions. [L3 AddItemActivity](../../reference/source/com/android/launcher3/dragndrop/AddItemActivity.java)
`pg` obtains the widget provider and size; `onPlaceAutomaticallyClick`
allocates the host ID and asks Android for binding if necessary; `aY` hands
it to the native widget queue and system acceptance. `onActivityResult`
handles refusal. The old maintained manifest at `40e98c8` failed a direct
assertion for the widget action: only the shortcut owner was reachable.

The new [ClassicWidgetPinActivity](../../app/src/main/java/com/android/launcher3/dragndrop/ClassicWidgetPinActivity.java)
subscribes only to `CONFIRM_PIN_APPWIDGET` and is unexported, not direct-boot
aware, in a separate private task. The [AOSP ShortcutService](https://android.googlesource.com/platform/frameworks/base/+/android-9.0.0_r30/services/core/java/com/android/server/pm/ShortcutService.java)
selects the confirmation action for the request type within the default
launcher's package, including non-exported activities; the same [system pin
processor](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/services/core/java/com/android/server/pm/ShortcutRequestPinProcessor.java)
delivers the explicit request. No new permission, exported component, package
inventory or provider is introduced. The shortcut confirmation and ordinary
widget-picker bind/configure routes are separate and unchanged.

Only a genuine, still-valid LauncherApps.PinItemRequest of widget type for the
current unlocked user and selected Home may be presented. The ordinary preview
uses the native installed-provider cell. It compares the exact displayed
provider, profile, label and grid footprint again on Add and acceptance,
rejecting unavailable widgets, mismatched users, and a non-resizable widget
that cannot fit. Local weather remains on its existing separate configuration
path. Caller RemoteViews and arbitrary request extras are not displayed/consumed.
The automatic-only checkpoint hid the unsupported long-press drag instruction;
the separate [manual preview drop](native-widget-manual-drop.md) now connects
that hint and native transfer.

## Allocation, consent, queue and disposition

The [Android controller](../../app/src/main/java/com/android/launcher3/WidgetPinRequestController.java)
allocates only after an attached, focused and resumed Add action. An existing
platform bind grant may succeed; otherwise the exact resolved system-only
binding Activity owns consent. Wrong/malformed returned IDs are rejected, not
used as deletion targets; an omitted ID uses only the original allocation.
The retained controller owns the actual request and allocation across an
in-process Activity rotation. A dead process cannot restore an unaccepted ID
or request from a saved Bundle. Refusing the Android binding subrequest with RESULT_CANCELED retires and
cleans only that allocation. The same still-valid confirmation remains open,
without an error toast or automatic retry; a later explicit Add starts a fresh
allocation. Each consent uses its own Activity result code (positive, within the
16-bit range) retained with the original controller during an in-process
rotation, so an old cancel/success, including an absent-ID result, cannot act on
a newer allocation. A revoked request/provider/profile/role remains terminal;
whole-confirmation Cancel or Back and replacement Intent still end the visit.
Failed consent launch, missing binding or an invalid request never queues an
item.
Acceptance supplies the controller's own options and allocated numeric ID to
the real PinItemRequest. Android's [requestPinAppWidget contract](https://developer.android.com/reference/android/appwidget/AppWidgetManager#requestPinAppWidget(android.content.ComponentName,android.os.Bundle,android.app.PendingIntent))
leaves provider configuration to the requesting app; the old drawer drop's
separate configuration flow is not used for this route.

The [ownership](../../app/src/main/java/com/android/launcher3/WidgetPinOwnership.java)
and [private receipt store](../../app/src/main/java/com/android/launcher3/WidgetPinReceiptStore.java)
hold the exact component, current profile serial, allocated ID and displayed
footprint. A durable QUEUED receipt is created only after Android acceptance
returns true. A synchronous exact CAS must succeed; on failed disk commit the
previous observed value is restored, or the process quarantines uncertain
receipt reads until restart. No request token or arbitrary payload is
persisted. An interrupted CLAIMED receipt cannot be placed again. An
uncertain read never means no protected IDs. There is no transaction spanning
the OS success callback and the private receipt commit: interrupted/failed
handoff can leave a requesting app with an accepted callback but no desktop
favorite. This is not reported as successful desktop placement.

[ConfirmedWidgetPin](../../app/src/main/java/com/android/launcher3/ConfirmedWidgetPin.java)
joins the actual native install flush only when the model's lazy provider
executes. The pending receipt survives a not-yet-loaded model and is claimed
before placement. The allocator revalidates role, unlocked profile, exact
provider/host allocation, displayed footprint, absent saved/model widget ID
and current grid. It uses the native ordinary or inactive typed-topology
allocator; an ordinary new rank is committed before its row and failed geometry
is not published. Ordinary accepted widgets use the existing checked
PlacementBatch; the typed path uses its atomic rank/favorite write.
Only the model's committed result is admitted to native binding. The wrapper
retires each claimed item even when allocation/commit is rejected or throws.

[HostedWidgets](../../app/src/main/java/com/android/launcher3/HostedWidgets.java)
protects active, queued and claimed IDs in both the reconciliation snapshot and
the later UI deletion check. Cancellation and failed/interrupted disposition
clean only that exact allocated ID on the serialized model worker after a
reliable saved-favorite query and live host membership check. Already committed
favorites, unrelated allocations and other rebind owners remain untouched.
No process death, disk or provider runtime guarantee is inferred.

## Verification

- Parent `40e98c8`: manifest widget-action RED.
- The pinned public Launcher3 archive contained all 714 files and exactly the
  repository SHA-256 tree digest `146ac17e5ac9ccb965e76586bff69d6f0ca74e692e26b290438d667adf968009`.
  The regenerated two zero-context native patch sections strictly reapplied.
- `python -B tests/analysis/run-widget-pin-native-model-probe.py NATIVE_ROOT`
  against the materialized overlay passed **428** controls running the actual
  Activity/controller, lazy native queue, BaseModelUpdateTask.run, allocator,
  GridOccupancy and reconciliation methods against synthetic platform/model
  peers. Includes unloaded/cold-ready queue, duplicate/stale result/receipt,
  two accepted model items, worker/UI sweep timing, saved/rebind IDs, rank
  failure, binding loss during allocation, changed grid, failed/successful typed
  disposition, and unreadable receipt refusal.
- Existing `run-native-shortcut-pin-queue-probe.py NATIVE_ROOT JSON_JAR` passed
  its 21 original native shortcut cases with the widget owner isolated.
- The exact previous checkpoint `59018f6` failed the valid system denial
  journey: it ended the confirmation instead of allowing the original request's
  explicit retry. The forward repair passes same-owner retry, no automatic
  consent or toast, old callback, repeated refusal, whole Back, invalidation and
  replacement controls.
- Three isolated host suites passed 275 Android-controller, 41 receipt ownership,
  and 31 exact-store controls. The negative SharedPreferences failure-mutates-
  memory fixture failed before restoring/quarantining the prior value.
- Twelve targeted unittest methods passed, including the existing shortcut
  confirmation and exact manifest permission/export/action audit. Source
  manifest: 22 activities, two exported, seven existing permissions, no
  Internet/services, unchanged private providers and receivers.
- Scoped Java source/target 8 compilation against Google's verified API35
  ext15 public SDK (64,492,044-byte archive, SHA-1
  `ce757091f933b7ac646bf197ce8957cc73b95614`, android.jar SHA-256
  `aec874bb691a604a64b93c907b65c26bcc1311050e09413cf050bc5bd9e68488`)
  compiled the actual new Android-facing classes and extracted reconciliation
  methods with narrow launcher-side signature peers. The exact previous
  checkpoint `2e7ba7f` failed both the host and API35 compilers against the
  pinned BaseActivity's public onActivityResult override (weaker access).
  The corrected public override compiles against that exact parent callback,
  which the native model probe now checks against its peer. This is not a
  full APK build, install, Android consent observation or device test.

On a later authorized disposable API 28/current Android test, select Mimikko
Home and use a disposable app's actual requestPinAppWidget API, not a forced
Activity launch. Test Cancel, approval/cancel of binding consent, accepted
placement with free and full pages, rotation, provider disappearance, reopen
and cold boot, role loss, and the requesting app's callback/configuration.
Compare the official 2.7.6 automatic path separately. Real Android task/window,
permissions, host deletion, provider UI, cold disk, manual preview drag, and
paired runtime acceptance are **NOT_RUN**.
