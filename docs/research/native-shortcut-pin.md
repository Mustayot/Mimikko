# Android shortcut confirmation (M115)

**PROVISIONAL #12 / #33.** Ordinary application shortcuts requested through
Android, with explicit automatic placement or a manual drop on an empty
cell of an ordinary Home page. This is not the drawer Add selection or an app widget.
The separate [Android widget automatic placement](native-widget-pin.md) now has its own confirmation and receipt owner. It does not enter this shortcut path.
Installed Android and paired official 2.7.6: **NOT_RUN**.

## Scope and evidence

[L3 manifest](../../archived/decoded/AndroidManifest.xml#L115-L119) subscribes
to the shortcut and widget confirmation actions. [AddItemActivity](../../reference/source/com/android/launcher3/dragndrop/AddItemActivity.java)
shows the native preview, reuses the system request and asks the user to
cancel, place by drag, or Add automatically. Its shortcut branch hands off
to the normal install queue. The exact merged `b8fd144` candidate was missing
the confirmation action entirely; having the pinned upstream activity in
source did not make the platform route reachable.

The maintained shortcut-only owner uses the same pinned confirmation
layout, preview cell, app icon/label, Cancel, Add automatically and the original
long-hold instruction. There is no local imitation of a platform request,
widget permission prompt, custom icon or replacement catalog.

## Android and native placement boundaries

Keep the confirmation activity unexported. AOSP's shortcut service searches
for the action in the selected Home package *including unexported activities*
([API 27](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-8.1.0_r1/services/core/java/com/android/server/pm/ShortcutService.java#L3284-L3299),
[API 28](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-9.0.0_r1/services/core/java/com/android/server/pm/ShortcutService.java#L3458-L3472),
[API 35](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/services/core/java/com/android/server/pm/ShortcutService.java#L4440-L4454)).
The [pin processor](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/services/core/java/com/android/server/pm/ShortcutRequestPinProcessor.java#L386-L407)
launches that exact component as the system rather than as the proposing app.
The existing Android system access rule applies; the app asks for no
permission. The separate confirmation task avoids clearing the ordinary
Home/Setup task during Android's confirmation launch.

Only the current focused confirmation can accept its exact still-valid
shortcut. The device must be unlocked, Mimikko must still be selected Home,
and the enabled source must belong to the launcher process's current user.
Cancel and Back make no placement request. A changed label, package, ID or
profile cannot replace the displayed target. Android must accept before
placement, even though the old Activity queued first. The handoff then asks
LauncherApps for exactly that pinned package/ID/current profile and queues
only its corroborated record in the existing install queue. No caller-supplied
launch intent, options, app-widget ID, new database or simulated role grant.
A rejected/vanished pin or failed queue never shows a placement success.
Placement uses the native allocator and model binding. A successful Android
accept and a Home write are separate. The private queue saves the exact
shortcut key, the existing profile serial and a confirmation-origin flag;
it does not save the request token or a new launch payload. That flag
applies only to records written by this confirmation, not the legacy
receiver, ordinary deep shortcuts, app entries or widgets.

If Home was paused or cold, the native model worker must still see that
exact current-profile shortcut as enabled and pinned by this launcher.
A dynamic but no-longer-pinned result is not enough. The worker checks
again before reserving a cell; a missing, disabled or inaccessible pin
is discarded rather than retried. Native model insertion keeps its
ordinary counts and deletion behavior but never issues another system
pin for this origin. The platform lookup and workspace write are not
an atomic cross-process transaction; ordinary app/shortcut changes
after placement remain with the existing model observer.

## Manual placement from the confirmation preview

**PROVISIONAL #12/#33.** The original `AddItemActivity.onLongClick`
uses the already rendered preview bounds and the held pointer to start a
native system drag. The maintained private M115 confirmation now admits the
same focused, attached preview on one current pointer. It hands off only
within the launcher process; its Home intent carries no request data, and
the OS drag carries empty content. Starting, canceling or moving a preview
does not accept the shortcut or queue placement.

A native drop on a vacant cell of an attached ordinary desktop page
requires the still-current role, source, request and exact pinned result
before queuing placement. The existing model worker rechecks that pin, the
loaded page topology and the exact cell. It cannot move neighboring items,
allocate a new page, silently move to another cell or re-pin. Hotseat,
folder, service, companion and transient pages are not part of this
provisional manual lane; automatic Add and widget flows are unchanged.
A canceled, stale, detached, blocked or off-grid drop does not accept the
pin or write a workspace row. The drop uses the laid-out grid, excluding
page padding, spare pixels and clipping; it never snaps an outside point
to an edge cell. If Android already accepted the pin and the late placement check fails,
there is no fallback placement.

With typed workspace topology, the screen owner carried by the native drop
is the current ticket issued to Launcher, not the background model root.
The parent `56c5a707` compared the two objects for equality, so Android
accepted an ordinary desktop drop but the worker did not place it. The
worker now requires the latest active ticket issued by its current model.
Reissued, retired or unrelated tickets cannot place; an untyped model still
requires no ticket. The ordinary transaction remains the only writer.

Run `python -B tests/analysis/run-native-m115-manual-probe.py
app/.launcher3/src/com/android/launcher3` after applying the pinned native patch.
The host probe calls the real Activity preview, native drag admission,
workspace drop branches and late cell predicate with platform/model peers.
The preceding preview had no long-hold start. Coverage includes a valid
cell, refused Android acceptance, no automatic Add from a started drag,
focus and lifecycle loss, mismatched/retired owners, invalid pages, and a
late occupied cell or lost pin. With the pinned native nearest-cell
algorithm, a mapped outside point accepted and placed at an edge on the
initial manual checkpoint. The corrected host checks cover all four
boundaries, right clipping, spare bottom space, valid edge cells, grid
seams and native column inversion. This does not verify actual Android
cross-window event delivery, animation, model disk persistence or L1.

## Validation

[Focused host probe](../../tests/ci/test_native_shortcut_pin.py) executes the
actual manifest and the new Activity control flow with platform doubles.
Main's missing action is a RED control. Positive and negative cases exercise
the native preview, only one explicit Add, Cancel, lock/role/profile changes,
detached or covered controls, altered request identity, rejection, and
exact system record revalidation before the existing queue. The compile
uses the exact pinned Launcher3 archive with strict overlay, native AAPT2
resource linking and Android API 35 signatures; it is not an installed test.

The [native queue probe](../../tests/analysis/run-native-shortcut-pin-queue-probe.py)
runs the materialized receiver and its lazy worker against serialized
preferences and synthetic platform changes, with the actual pinned full
shortcut query and model accounting. Run it with a strictly patched
Launcher3 source directory and a local host `org.json` 20240303 jar:

```sh
python -B tests/analysis/run-native-shortcut-pin-queue-probe.py "$NATIVE_SOURCE" "$JSON_JAR"
```

The exact initial M115 checkpoint emits a row for a publisher-disabled
pin and for a dynamic shortcut whose pin was removed while Home was
paused. Both are rejected after the repair. Controls cover a second
context reading the prior serialized record, mutations after queue
drain and before cell allocation, exact live pin and native model
accounting, wrong keys/profiles, unavailable access, malformed origin,
and unchanged native app/widget/deep/legacy records.

On an approved isolated candidate API 28/35 emulator, finish the supported
offline Home entry and select Mimikko as Home in Android. In a disposable
offline app use Android's `ShortcutManager.requestPinShortcut()` with a
declared app shortcut and a supplied test-app icon. Repeat with distinct
requests: Cancel, Back, accept and relaunch. Verify only the accepted
app/profile shortcut appears, the ordinary app icon and existing layout are
unchanged, and a request after switching the Home role is handled by the OS,
not Mimikko. Use the platform API, not a forced Activity launch or injected
request. Actual Android acceptance/placement, OEM behavior, installed pixels,
widgets, manual drag delivery and paired official runtime are **NOT_RUN**.
