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
- One existing Launcher Activity owns the native input and one pending
  confirmation result. Only a matching Android success can tell its own
  native drag callback the item was removed. Cancel, denial or failure
  leaves the drag's cancellation path in charge. An old request, duplicate
  result or retired Activity cannot complete a new local drag. No uninstall
  request, target or callback is written to disk or relaunched on Android
  recreation. The ordinary package-removal model callback remains the
  authority for subsequent catalog/favorites updates. The separate App
  Info result path is unchanged.

## Verified scope and pending work

The [focused host probe](../../tests/analysis/run-native-uninstall-probe.py)
compiles the exact git-applied native target and its actual Launcher request
method against synthetic Android classes. On the pinned predecessor it fails
at the unowned launch. The repaired path checks the exact work-profile URI,
normal-user policy changes, wrong component and wrong profile, system app,
locked/quiet profile, lookup denial, non-system handlers, resolver placeholders,
nonexported handler, absent or denied system launch, focus loss, cancel,
successful result, stale/duplicate result and replacement Activity. The
standalone manifest audit requires the one exact request permission and
package visibility query; extra, privileged or broadened variants are rejected.
The tests do not invoke Android's package installer or uninstall anything.

On authorized disposable Android, use a synthetic non-system app in owner
and managed profiles. Cancel after entering by both touch and accessible
action, then explicitly confirm once. Verify only the selected instance is
removed, its icons/catalog agree after cold Home return, and untouched
instances persist. Repeat with quiet/removed profile, restrictive policy
and recreation before result. Compare the same interactions to the pinned
official APK, separately from the archived L3 source. No current Welcome
checkpoint exercises this path.
