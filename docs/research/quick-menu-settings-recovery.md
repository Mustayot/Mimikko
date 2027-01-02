# Quick menu settings and shortcut tile motion

This is a provisional #12/#14 restore from L3 (historical v19). The official 2.7.6 flow, device interaction and visual parity are **NOT_RUN**.

## Source and behavior

- [Settings fragment axj](../../archived/decoded/smali_classes3/def/axj.smali#L707-L825) shows Version in both modes, Speed and App names only in New. The same fragment [reads](../../archived/decoded/smali_classes3/def/axj.smali#L287-L355) K61=0, K59=1, K69=true, and persists version and option selections. The maintained native option store owns those three choices; earlier private keys are consulted only until an explicit committed value shadows them. The [selective-copy journey](selective-snapshot.md#m167-quick-menu-settings-in-a-selective-copy) captures only explicitly held values, including dormant New choices while Old is selected, without importing archived preferences or identities. Canceling a choice makes no change. Switching to Old hides the new-only rows and leaves their values intact for New.
- [Settings string IDs](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/b$m.smali) map to [public](../../archived/decoded/res/values/public.xml) `a4d`–`a4k` (0x7f12047b–0x7f120482). The L3 default [strings](../../archived/decoded/res/values/strings.xml) advertise 1x/1.5x/2x. Those are labels, not the timing reciprocals.
- [Shortcut animation b](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b.smali#L961-L995) maps 0/1/2 to duration factors 1/.75/.6; [atg](../../archived/decoded/smali_classes3/def/atg.smali#L13-L19) supplies 400 ms enter and 300 ms exit. Actual scaled durations are 400/300, 300/225, 240/180 ms respectively. [The animator](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b.smali#L139-L455) changes alpha/Y with a 70 dp offset and a 10%-of-duration stagger per row and horizontal span. [Gesture direction](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout.smali#L108-L277) feeds the [manager's opening and reversed closing order](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d.smali#L269-L301). A settled up swipe opens slot 2 from +70 dp, then closes through slot 3 toward −70 dp; down opens slot 3 from −70 dp and closes through slot 2 toward +70 dp. The same swipe uses the same traversal on opening and closing (forward for up, reverse for down). The stagger counter advances at span index zero in either traversal and additionally at the final span of a forward row. Shortcut tile poses now follow this through the existing P6 dispatcher; speed is not a swipe threshold and no touch arbitration threshold or owner changed.
- [Shortcut adapter a](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a.smali#L907-L926) toggles the visible name, so New now hides or shows actual tiles' app names. The maintained build deliberately preserves the accessible name and the same profile-qualified launch target when visible text is off. Old remains a labeled list. Neither version exposes Hidden apps.
- The maintained grid animation only owns current visible tiles. A stable first layout starts it; settings rebind, scroll interruption and dialog stop clear its poses. A qualified closing swipe is the animated exit; lifecycle, Back, tap-to-launch and empty menus do not wait on it. System-disabled animations bypass the effect. These are retained safe Android shell behaviors, not claims about the original interruption behavior.

Still provisional: Android dialog chrome and scrim, preview dimensions and skin, remaining pool size/shape variants, and swipe-into-existing transitions beyond the recovered tile portion. Probe both directions, interruption and settings re-entry with synthetic apps and an authorized official baseline before claiming 1:1.


## M167 read-only preview

[verified, L1 static] The [pinned official 2.7.6](classic-reference.md#reference-pins) `classes3.dex` `Ldef/axj;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V` (code item 0x1a64b4) calls `kB(I)V` (0x1a63d4), which requests the current version's preview and replaces the child in its frame. In `classes2.dex` `QuickMenuProviderImpl.i(Landroid/view/ViewGroup;I)Landroid/view/View;` (0x176a0c) selects the two preview managers. Old and New each instantiate their respective container, disable it and set preview mode (code items 0x1789ac and 0x17c8f4). The [L3 fragment](../../archived/decoded/smali_classes3/def/axj.smali#L464) and initialization at lines 897–996 show a 400 dp frame. Both container implementations hide their extra control and New disables item animations. This is a display inset in Settings, not another interactive launcher.

[provisional] The running Home menu's Settings now embeds a preview using its actual Old list or current New configured rows, its columns, icons, order, labels and empty messages. Reuse the displayed rows rather than query installed packages for preview. The preview uses a separate adapter with disabled items, no click, long-press or launch listener, and no edit actions. Selecting a different version or name visibility refreshes the preview and real menu; cancel, reselecting the current version and dismissing the preview make no preference change. The in-menu dialog limits preview height to 400 dp or one third of the display, whichever is smaller. No original skin or asset reused. [Launcher settings](launcher-settings-recovery.md) opened from the current Home (including Overview and Services) opens its own scrollable settings page. [QuickMenuSettingFragment](../../reference/source/def/QuickMenuSettingFragment.java) supplies the 400 dp preview, the non-custom background ([ih](../../archived/decoded/res/values/colors.xml)) and version-specific controls. The page uses that frame and the same read-only adapter. Only an opaque session identifier travels to the private activity. Rebuild the visible list from Home, not an installed-package query. Recheck quiet and locked profiles before binding. Catalog changes rebind the page. A replacement Home invalidates the borrowed preview. Leaving the page releases its controls and any open picker. Settings without its original bound Home, including after process death, still offers the controls alone.

[verified, host only] An isolated Android API-double exercise from `DesktopTools.open` through the M150 button failed without the preview on the prior implementation and passed with the shared renderer. It checked Old ordering and reversal, New labels, hidden/disabled and unavailable-profile filtering, noninteractive rows, the live P6 launch path, empty and unbound catalogs, invalidation and stop. This is not an emulator run. Compare these transitions from both Overview and Services on Android, including profile changes with Home paused and display changes while the panel is open.

[verified, host only] The exact settings, preview and Home menu passed 17 synthetic Android API-double checks; the preceding settings lacked the preview and failed the entry control. Exercise opening and closing Settings from the active menu, current-version cancel and reselect, both versions, toggled names, empty rows, and an attempted preview tap/long press. Then tap the actual menu row to verify normal launch. Repeat on isolated Android for accessibility focus and clicks, scrolling in a narrow window, cold reopen, and the separate classic versions. Platform touch, visual parity and full Android build NOT_RUN locally.

## Retain the Settings theme behind the read-only preview

[Verified, L3 static] [M167 initialization](../../archived/decoded/smali_classes3/def/axj.smali#L912-L984)
uses a transparent 400 dp frame when the active skin is Custom and the
[original gray](../../archived/decoded/res/values/colors.xml) otherwise.
The [skin type check](../../archived/decoded/smali_classes3/def/bjb.smali#L575-L595)
matches type 5 in the [original Custom enum](../../reference/source/com/mimikko/user/enums/ThemeType.java).
This is the settings preview frame, not the live Home menu's backdrop.

[Provisional] **Desktop settings → Quick menu** now shows the current
Settings background through the same inert Old or New preview instead of
masking it with gray. The frame becomes transparent only when this
Settings window has painted its existing approved private Custom theme.
Default, a dormant Custom image, an unavailable theme and a stopped
window use gray. Returning or refreshing the Home catalog does not
rebuild the preference rows or consume an open choice. No new picture
read, storage, private-data handoff, capture permission or Home action
is introduced. The in-menu settings dialog is unchanged.

[Host comparison](../../tests/ci/test_quick_menu_catalog_visit.py) uses
the exact M150 entry, M167 controls and catalog visit: main `a6032433`
retains gray on a painted Custom backdrop. The [Settings shell probe](../../tests/ci/test_settings_theme.py)
also checks actual paint acknowledgement, withdrawal, decoder failure and
stale results with synthetic Android windows. Installed layouts, scroll
and matched official 2.7.6 appearance remain **NOT_RUN**. On a paired
target enter Quick menu from a bound Home with Default and Custom; compare
both version previews and return after a catalog update or recreation.

## Ordinary version and speed prompts

**PROVISIONAL #12/#14/#33, M167.** The [L3 settings fragment](../../reference/source/def/QuickMenuSettingFragment.java)
uses PromptDialog for Old/New and 1x/1.5x/2x. In `afK → b`, picking
the current Version dismisses without saving, while `afO → a` leaves
the prompt open on the current Speed with no write. A changed choice
writes immediately. Old hides both New-only rows and changes neither
their saved Speed nor names. The names click updates the preview only
for New. Cancel and Back don't write.

[HomeMenuSettings](../../app/src/main/java/com/android/launcher3/HomeMenuSettings.java)
uses the shared source-backed preference row and prompt resources for
these routes. Its child must be the same visible picker with its own
window focus and an attached live settings row. Retirement clears that
identity before dismissing. A changed snapshot or newly hidden Speed is
not applied. Settings displays the same ordered names and current
values, uses the existing confirmation-free preference write and refreshes
the existing inert preview after an accepted change. No controller,
gesture, launch/edit item, storage key, art grant or Drawer/Screen
transition picker changes. App Names retains a native Switch and the
existing accessible names on the actual menu.

[Preference checks](../../app/src/test/java/com/android/launcher3/HomeMenuPreferencesTest.java)
exercise the two distinct current-choice results, changed values and
write counts, hidden New data, and invalid or superseded picks.
[Scoped window checks](../../tests/analysis/run-home-menu-settings-visit-probe.py)
project the production picker owner/lifecycle methods into synthetic
view doubles. This is not a device check. Installed window focus,
Back, display scaling, RTL/TalkBack and paired 2.7.6 remain **NOT_RUN**.
M46 does not exercise this menu.

### Keep the current settings choice during a Home catalog update

[Verified, L3 static] [M167's native activity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuickMenuSettingActivity.smali#L52-L68)
mounts one preference fragment. [That fragment's preview replacement](../../archived/decoded/smali_classes3/def/axj.smali#L464)
updates its dedicated frame, not the preferences that open Version and Speed.
This is evidence for the separation, not direct evidence of a package update
arriving while an official picker is open.

[Provisional] Open **Desktop settings → Quick menu → Speed** in New. If the
underlying Home catalog updates while the choice is open, only its borrowed
read-only preview is replaced. The existing preference rows, current screen
and live choice still own their actions. Version works the same way. A replaced
or unavailable Home can no longer lend its old rows; a first valid bind may
fill the preview without dismissing the choice. Stopping Settings still
retires the visit and closes its picker. No catalog, preference default,
candidate filter, app launch, or Back behavior changes.

[Host replay](../../tests/ci/test_quick_menu_catalog_visit.py) runs the
production M150 launch and preview-session callbacks, Home's publication,
the M167 controller and the real preferences. Android windows and preview
paint are doubles. On main `baeec9af`, publishing the catalog dismisses
the open Speed choice before any selection. The candidate keeps it open,
changes the available preview, then commits the chosen Speed once. Controls
cover subsequent publication, Version, the Old preview, first late bind,
replaced Home and an old callback after a real Settings stop. Installed
package broadcasts, native dialog/window and scroll focus, and paired
official 2.7.6 are **NOT_RUN**. The four Classic checkpoints do not cover
M167.
