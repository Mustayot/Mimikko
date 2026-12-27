# P3/P4: confirm app removal in Android and return to Home

**PROVISIONAL #12/#18/#33.** This is the ordinary native uninstall target
and its existing accessible action, not Remove from Home, Hide Apps, App Info,
a factory reset or a privileged package operation. Official 2.7.6 runtime
and matched Android compatibility remain **NOT_RUN**.

## Source and modern platform boundary

The [frozen L3 UninstallDropTarget](../../archived/decoded/smali/com/android/launcher3/UninstallDropTarget.smali#L203-L306)
routes the selected non-system application to the system delete activity
with the package URI and the selected Android user. Its separate resume
callback infers removal from a package lookup. The native [AOSP Launcher3
base](https://android.googlesource.com/platform/packages/apps/Launcher3/+/51722a312d590cd591ae53a87dcf13c113e8407d/src/com/android/launcher3/UninstallDropTarget.java)
does the same. A resumed Launcher or an unavailable profile is not a
successful uninstall.

[Android 15 PackageInstaller](https://android.googlesource.com/platform/frameworks/base/+/android-15.0.0_r1/packages/PackageInstaller/src/com/android/packageinstaller/UninstallerActivity.java#139)
requires the normal request permission from apps targeting Android 9
or later. Its [uninstall progress Activity](https://android.googlesource.com/platform/frameworks/base/+/android-15.0.0_r1/packages/PackageInstaller/src/com/android/packageinstaller/UninstallUninstalling.java#152)
returns RESULT_OK for system package removal success when the caller
asks for that result. The candidate declares only REQUEST_DELETE_PACKAGES,
never DELETE_PACKAGES, with one exact package-scheme ACTION_DELETE
visibility query. The user still makes the destructive decision exclusively
inside Android's confirmation.

## Maintained journey

- On the existing native drop target or its accessible equivalent, require the
  exact installed non-system activity in the selected available profile. Do
  not trust a saved system flag, substitute a sibling activity, choose another
  profile, query an unrelated provider, or bypass a managed-profile restriction.
- Open only a resolved, eligible system handler for that package-delete
  request. The concrete handler must also appear among the system-only
  handlers for the same intent; a resolver placeholder or third-party
  intent handler cannot produce a trusted result. A stale target, missing
  handler, platform denial or unfocused Home does not open a replacement.
- For a Workspace or Folder drag, the existing native failure/cancel path
  restores the exact source synchronously before Android is requested.
  FolderIcon receives no preview to animate, so the original item is
  returned immediately, not by a delayed callback. The original drag
  owner finishes before the posted prompt can run. A new drag, lost
  focus or retired Activity cannot reuse that pending handoff. The
  uninstall button no longer uses its stock fly-to-target completion;
  it must not remove or defer restoration of the source while the
  user makes the decision in Android.
- The Activity result only releases the pending prompt lock, including
  after Cancel. Even a matching RESULT_OK from a system handler is not
  independent evidence that this exact package disappeared. The native
  LauncherApps package-removal callback and LauncherModel's existing
  exact package-and-user OP_REMOVE path alone own removal from the
  catalog and Home/Folder model. There is no look-up or timeout based
  success, no pending drag settlement on resume, and no re-add after
  an Activity result. No request or target is written to disk or
  restored after recreation. App Info keeps its separate native
  animation, deferral and Settings return.

## Verified scope and pending work

The [focused host probe](../../tests/analysis/run-native-uninstall-probe.py)
compiles the exact git-applied native target, Launcher request method,
DragController and Workspace/Folder source callbacks against synthetic
Android classes. On the pinned upstream build it fails at the unowned
launch. On the first candidate, a matching RESULT_OK while Launcher was
paused and the exact work app was still installed incorrectly reached
the native removal callback. The repaired host verifies both result
orders against the real LauncherModel package callback with a synthetic
package worker, still-installed false OK, unavailable versus removed
events, denial, wrong package/profile, duplicate event/result, retired
Activity, stale posted drop and retired button animation. It exercises
actual Workspace/Folder restoration and validates FolderIcon's
synchronous null-preview branch separately. App Info's old deferral
still runs. The prior manifest audit still requires only the one exact
normal permission and app visibility query. Neither host installs,
uninstalls, reads a real app catalog or observes official 2.7.6.

On authorized disposable Android, use a synthetic non-system app in owner
and managed profiles. Cancel after entering by both touch and accessible
action, then explicitly confirm once. Verify only the selected instance is
removed, its icons/catalog agree after cold Home return, and untouched
instances persist. Repeat with quiet/removed profile, restrictive policy
and recreation before result. Compare the same interactions to the pinned
official APK, separately from the archived L3 source. No current Welcome
checkpoint exercises this path.
