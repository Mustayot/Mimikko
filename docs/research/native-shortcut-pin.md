# Android shortcut confirmation (M115)

**PROVISIONAL #12 / #33.** Ordinary application shortcuts requested through
Android, with explicit automatic placement. This is not the drawer Add
selection, an app widget, or the manual drag from the original dialog.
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
layout, preview cell, app icon/label, Cancel and Add automatically.
It omits the original manual-drag instruction because it does not offer
that branch. There is no local imitation of a platform request, widget
permission prompt, custom icon or replacement catalog.

## Android and native placement boundaries

Keep the confirmation activity unexported. AOSP's shortcut service searches
for the action in the selected Home package *including unexported activities*
([API 27](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-8.1.0_r1/services/core/java/com/android/server/pm/ShortcutService.java#L3016-L3035),
[API 28](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-9.0.0_r1/services/core/java/com/android/server/pm/ShortcutService.java#L3175-L3194),
[API 35](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/services/core/java/com/android/server/pm/ShortcutService.java#L4078-L4097)).
The [pin processor](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/services/core/java/com/android/server/pm/ShortcutRequestPinProcessor.java#L350-L369)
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
The maintained allocator still owns final placement, duplicate handling
and model binding. Accepting Android's record and writing a Home cell are
separate steps; a missed queue handoff does not automatically retry, report
success, or attempt to unpin an Android shortcut.

## Validation

[Focused host probe](../../tests/ci/test_native_shortcut_pin.py) executes the
actual manifest and the new Activity control flow with platform doubles.
Main's missing action is a RED control. Positive and negative cases exercise
the native preview, only one explicit Add, Cancel, lock/role/profile changes,
detached or covered controls, altered request identity, rejection, and
exact system record revalidation before the existing queue. The compile
uses the exact pinned Launcher3 archive with strict overlay, native AAPT2
resource linking and Android API 35 signatures; it is not an installed test.

On an approved isolated candidate API 28/35 emulator, finish the supported
offline Home entry and select Mimikko as Home in Android. In a disposable
offline app use Android's `ShortcutManager.requestPinShortcut()` with a
declared app shortcut and a supplied test-app icon. Repeat with distinct
requests: Cancel, Back, accept and relaunch. Verify only the accepted
app/profile shortcut appears, the ordinary app icon and existing layout are
unchanged, and a request after switching the Home role is handled by the OS,
not Mimikko. Use the platform API, not a forced Activity launch or injected
request. Actual Android acceptance/placement, OEM behavior, installed pixels,
widgets, manual drag and paired official runtime are **NOT_RUN**.
