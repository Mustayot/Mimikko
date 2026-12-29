# M266: floating control motion

**PROVISIONAL #14 / #31 / #33.** This ports the drag, settle and idle behavior to the existing optional Home control. It does not create a system overlay or reproduce cross-app actions. The Home-owned
[mode chooser](#m266-home-mode-chooser) and local M164 appearance are separate below.

## Motion evidence

- The L3 [manager](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/d.smali#L302) gives the parent a square 69 dp hit box. [Initialization](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L496) uses a 56 dp child and integer half touch slop. [Position reads](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/g.smali#L149) default to x = 2 dp, y = 100 dp. The dimension IDs are `hq`, `hr`, `hm` and `hn`. [Pinned SDK checks](../../tests/ci/test_reference_resources.py) compare entries across L1 and L3, not program execution.
- [Smali dispatch](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L1510) records local grab offsets and raw pointer position. The drag starts when *either* absolute displacement exceeds the threshold. [Moves](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L343) subtract the grab point and clamp. Release uses the **last move**, not new UP coordinates. The [Java decompilation](../../reference/source/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.java#L246) loses a branch: CANCEL (3) maps to `:pswitch_2` at the same conditional settlement block as UP. It cannot click. While settling, ignore another press.
- [Side](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L1082) compares the **left edge** against half the width. A tie settles left, not right. [Snap](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L731) uses 250 ms fast-out-slow-in motion and [truncates the entire coordinate](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L264). Save only after completion. [Press/release](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L1883) use 0.4 and 1.0 opacity. After [two idle seconds](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L450), [fade](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.smali#L302) to 0.6 in 200 ms.

## Home boundary

[WorkspaceMenu](../../app/src/main/java/com/android/launcher3/WorkspaceMenu.java) gates the [control](../../app/src/main/java/com/android/launcher3/HomeFloatingButton.java) on settled Home. Use visible window bounds intersected with the Home frame, not global overlay coordinates. Restore the settled side and local y-coordinate from private preferences, clamp on resize and hide if the target cannot fit. The snapshot switch still controls visibility; positions are not exported. Abort transient state when hidden, resized or detached. A second contact ends the drag without clicking. Consume DOWN inside the target so the Home parent keeps routing the stream; the old window's return of its drag flag is not suitable here.

Without opting into Assistant actions, tap opens local Desktop tools and hold (300 ms) or an accessible long-click switches sides without dragging. The [native M266 route](#m266-assistant-page) is separate. Neither the text control nor the local modes request overlay permission, capture the screen, or change device-wide audio.

## Original read-only Memory mode (M266)

**PROVISIONAL #14/#31/#33.** The [L3 floating-mode menu](../../reference/source/com/mimikko/mimikkoui/float_ball/menu/FloatMenuView.java)
orders Assistant (0), Screenshot (3 when supported), Voice (2) and Memory (1).
[MemoryInfoProxy](../../reference/source/def/MemoryInfoProxy.java) reads
Android's aggregate available and total RAM, displays the truncated used
percent, refreshes at 30 seconds and does nothing on tap.

In **Desktop tools → Floating control**, enable the control and **Use
Assistant actions**. Hold the control and choose **Memory usage** after
Assistant and Voice. Selection changes only the stored proxy mode. Reading
starts when the same Home control is again attached, shown and focused.
The label shows that device aggregate, not this app's consumption or a
running-app count. When Android does not return a valid aggregate the label
is unavailable, not zero. A new visible visit reads afresh; focus loss,
another mode, hidden Home and retirement cancel pending work. Tapping in
Memory mode is neutral. A separate authorized choice is required before an
old unsupported value 1 can enable the mode; previously saved modes 0 and 2
continue to work. Ordinary Desktop tools behavior stays the default.

No process/package lookup or changes, cleanup, permission, cross-app
overlay, service, background collection, reading persistence, vendor font
or historical art is added. Screenshot remains outside scope. [The JVM probe](../../tests/ci/test_floating_memory_proxy.py)
drives the real control with local Android/memory doubles, including a still-
focused view after Launcher pauses, retired samples, invalid/denied readings
and the same-size settled return. Actual device readings, physical gestures,
TalkBack and paired official 2.7.6 are NOT_RUN.


## M266 Home mode chooser

**Verified L3 static.** [FloatMenuView](../../reference/source/com/mimikko/mimikkoui/float_ball/menu/FloatMenuView.java)
keeps a centered background square at 70% of the available shorter side and
insets the tile surface by 10 dp. [i4](../../archived/decoded/res/layout/i4.xml)
supplies two columns; [fz](../../archived/decoded/res/layout/fz.xml) specifies
square items with a 60 dp mark, 14 sp caption and 6 dp gap. The two layers
have distinct [inner gradient](../../archived/decoded/res/drawable/aq.xml)
and [outer border](../../archived/decoded/res/drawable/ar.xml). The donor
also offers Screenshot on some versions; Home does not admit that mode.

**Provisional Home path.** When Assistant actions are enabled, hold the
settled floating control to open this ordinary modal chooser instead of
a platform list. Assistant, Mute and Memory retain their source relative
order. The unused last cell is inert. The existing local tint drives the
darkened treatment and the three marks are ordinary local vectors, not
copies of donor artwork. Large captions can scroll; exceptionally narrow
windows use one column rather than shrink to unsuitable touch targets.
The existing saved mode is selected. Back, outside dismissal, testing
the current mode again and resizing the Home viewport do not write or
execute a mode. Activity pause and a native Home intent retire the chooser
before any queued tile callback can commit. The first Home press closes
the chooser without changing the current page. A chooser that holds window
focus can still select a mode while the underlying Home remains resumed
and settled. A retired menu's tile cannot change a replacement menu or
launch an action. Memory is sampled only after the live Home owner
regains eligibility, just as in the native button's other entry paths.
No overlay permission, screenshot, renderer replacement or background
operation is added.

The [focused host test](../../tests/ci/test_floating_memory_proxy.py) runs
actual chooser and Home callbacks against Android View and local-memory
doubles. It checks geometry, mode identity, Cancel/reopen, disabled and
stale focus, resize, the existing mode's no-op, queued pause callbacks,
and displaced memory timers. The pinned native Home intent probe covers
first Home, repeated Home, and a new chooser canceling a pending snap.
Installed Android sizing, tint, gestures, TalkBack and paired
official 2.7.6 remain NOT_RUN.

## M164 local appearance

**PROVISIONAL #14 / #31 / #33.** The [M164 settings activity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity.smali#L245-L388) builds a preview and an ordered strip from [array `k`](../../archived/decoded/res/values/arrays.xml). [A different color](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity.smali#L401-L442) updates the checked swatch, stores the tint and recolors the preview. [L3 Utils](../../reference/source/com/mimikko/mimikkoui/float_ball/g.java#L17-L47) reads `key_float_ball_tint_color` with default `#313737` and saves on selection. The [ball](../../reference/source/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.java#L222-L237) tints separate drawables; [am](../../archived/decoded/res/drawable/am.xml) gives the rounded 7 dp outer layer and 6 dp inset oval, and [bgr.nV](../../archived/decoded/smali_classes3/def/bgr.smali#L329-L340) subtracts `0x141e00` from packed color for the center.

The original [M150 insertion](../../archived/decoded/smali_classes3/def/axh.smali#L619-L680) requires an enabled provider; the inspected [L3 provider](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/float_ball/FloatBallProviderImpl.smali#L285-L291) returns false. Do not add a default M150 row. The candidate puts the recovered colors and an enable switch in the **separate Desktop tools** section. This is opt-in for the existing local control, not proof the original menu could be opened on any particular device.

- The [L3 activity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity.java#L64-L73)
  and [provider](../../reference/source/com/mimikko/mimikkoui/float_ball/FloatBallProviderImpl.java#L83-L93)
  mount `FloatMenuView(context, false)`, not the floating ball itself.
  [FloatMenuView](../../reference/source/com/mimikko/mimikkoui/float_ball/menu/FloatMenuView.java#L94-L105)
  sizes the centered menu from 70% of the shorter display side; both
  [backdrop layers](../../reference/source/com/mimikko/mimikkoui/float_ball/menu/FloatMenuView.java#L142-L151)
  use the opaque swatch via [bhs.c](../../archived/decoded/smali_classes3/def/bhs.smali#L583-L600)
  and [DrawableCompat.setTintList](../../archived/decoded/smali_classes3/def/bhs.smali#L45-L69).
  The SRC_IN tint keeps the source outline alpha `33` and gradient endpoint
  alphas `cc` and `7f`; it does not darken the selected RGB.
- The local Settings page shares the opted-in Home chooser's **menu layout**:
  its supported Assistant, Voice and Memory tiles and existing app resources.
  A different swatch recolors both Settings preview layers in place with the
  original full RGB. The actual Home control and chooser read the same saved
  swatch on return; the interactive menu deliberately keeps its existing
  darker fill for caption contrast. The preview has no clickable or focusable
  tile, selected mode, nested scroll or accessibility action. The Settings
  page scrolls large captions, and narrow layouts retain a single column.
  The 17 colors, 10/12 dp swatches, 48 dp targets, enabled bit and separate
  actions opt-in stay independent. No original art, Screenshot tile,
  memory sample, overlay permission or provider action is introduced.
- Store the tint under its own Home-local preferences. It can change while disabled; reopening makes no write. Only an attached control observes it, without changing motion or position state. Enable uses the same existing FLOAT snapshot flag and changes just that bit in the current transaction; color and position are not exported. No overlay permission, process outside Home, screen capture, system settings action or global service is added.
- [Isolated host] 8 JVM tests and 935 controls through the real settings activity, local appearance/preferences, unchanged workspace ownership methods, Home control and flag store with recording Android doubles and a temporary SQLite database. Six more controls in a second JVM verified persisted color, enable and unchanged position. The base local-tools limit was reproduced, including kept default M150 exclusion. Checked malformed color fallback, switch tap/thumb-state change, atomic preservation of the other flag bits, refusal/rollback after read, write and commit failures, OFF/ON/detach, and recoloring during the original settle animation. Synthetic preferences are not Android persistence.
- [Verified, compile slice] The exact two localized resource files compiled and linked with the pinned AAPT2 against SDK 35 and the new presentation/appearance classes compiled against the official framework API. Full Android build, platform interaction, reboot/restore behavior and official Classic comparison are NOT_RUN for this slice. Classic replay covers M46 entry, not the floating settings or overlay.

- [Verified, host and compile follow-up] The [M164/M266 fixture](../../tests/ci/test_floating_memory_proxy.py)
  exercises exact Settings, menu and appearance classes. It reproduces the
  previous text sample and the early preview that reused the active menu's
  dimmed gradient (0/17 source fills). It verifies both source layers on all
  17 Settings swatches and the unchanged active Home fills separately, plus
  repeated/changed choices, sizes, inert preview, switches and persisted reopen. The affected Java and ordinary EN/zh
  resources pass scoped API 35 and AAPT2 checks. Installed input, layout,
  TalkBack and paired 2.7.6 are **NOT_RUN**. The existing Welcome and
  companion fixtures do not reach this page. In a disposable Android
  session, choose a swatch and confirm the full-color inert preview. Return
  to the enabled Home control and hold to confirm the same selection with the
  chooser's still-darkened fill; repeat at large text and after a cold reopen.

## Verification

[Four JVM tests](../../app/src/test/java/com/android/launcher3/FloatingBoundsTest.java) cover strict thresholds, rail ties, grab offset, clamp and truncation. An isolated replay used L3 Java methods `bm`, `kQ`, `kR` and the animator update with a Smali-derived clamp and synthetic frames: 280,000 coordinate and fraction cases matched. A host run of the candidate WorkspaceMenu and button with recording doubles covered eight visibility guards, nonzero frame origin and insets, UP, CANCEL, hold, idle timing, extra contact, resize, detach, stale callbacks, rebind and disable. Dropping CANCEL settlement or a transition guard, accepting a canceled end callback, or advancing idle by one millisecond failed.

**Android NOT_RUN.** On an isolated target test ownership against icons, edge navigation, pages and the secure notebook; small windows, cutouts, rotation, repeated taps, accessibility, animation-scale changes and restart. Timing and coordinate checks do not prove actual event dispatch, interpolation, display composition or paired 2.7.6 behavior.

## M266 Assistant page

[verified, L3 static] [ServantBallProxy](../../archived/decoded/smali/def/axw.smali#L762) opens
`/servant/page`. [ServantPageActivity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
binds Assistant, Bangumi, Schedule and Exit; only Exit finishes the page.
[`bl`](../../archived/decoded/res/layout/bl.xml) anchors the four controls to the bottom end,
24 dp from the bottom. [`hu`](../../archived/decoded/res/values/styles.xml) specifies 48 dp tabs,
10 dp spacing and [`du`](../../archived/decoded/res/values/dimens.xml) resolves to 11 sp.
[`jl/ji/jk/jj`](../../archived/decoded/res/values/colors.xml) are their respective normal colors;
the pressed color uses the same subtraction as the donor. Donor label order is 助手、追番、执勤表、退出.

[provisional] The maintained app now includes the non-exported page. From
**Desktop tools → Floating control**, enable the control and **Use Assistant actions**.
The settled Home button opens the native page; hold selects Assistant or the existing
master-voice proxy without executing it. Existing installs keep the tools behavior until
explicitly switched. This preference is independent of placement, tint and snapshot scope.
The page opens the existing local Assistant and its Settings, and the existing Duty roster.
Back from either child returns to the same page. The non-exported page is singleTop
in the existing Home task: a repeated launch while already on top does not stack
or restart it. System Back or Exit returns to Home; a later tap opens a fresh page.
Unready or hidden roles are not substituted. The page displays that its full-size renderer
is still missing, marks Bangumi offline and does not open anything in its place.

The bottom-end order, colored tabs and press behavior are recovered. In the
explicit, offline private Classic build, all four M128 tabs now use the
existing 28 dp L3 marks from `bl.xml`: Assistant `la`, Bangumi `l8`, Roster
`l_` and Exit `l9`. The same isolated overlay uses the 48 dp `bs` vector
inside the donor's single-layer `bt` backing. The drawable bytes are verified
before entering the existing private source set. Neither the ordinary app
nor the separate M266 preview bundles these additional vectors; the ordinary
fallbacks, labels, touch targets, short-window scrolling, contrast and four
routes are unchanged. The tabs do not depend on an installed character pack.

A focused host test pins those exact drawable routes. AAPT2 links the same
maintained layout against both resource sets, resolving four framework aliases
in the ordinary package and four original vector resources plus the original
backing in the isolated resource package. That verifies selection and
compilation, not installed drawing or paired 2.7.6 parity.
The [separate private M266 art build](../../experiments/servant-proxy/README.md#optional-android-companion-proxy-comparison)
selects original sleep art for a fresh miniature view from 23:00 to before
06:00 local time, idle otherwise. The exact original clips are verified locally
and remain outside the ordinary package. An unavailable clip does not open a
different state or change page routing. This is not the missing full-size
model or a replacement for it; no additional permissions, Input Method access
or account are needed.

[verified, host] The [focused control](../../tests/ci/test_floating_assistant_entry.py)
checks ordinary manifest and opt-in wiring, native source against platform signatures, lower-end
layout, colors, explicit child/exit routes, denial, repeat/stale taps and rebinding after focus returns.
The repeat-entry host control consumes the manifest launch mode and models one
Back/Exit and fresh reopen. Pass the processed normal manifest in
MIMIKKO_M266_MERGED_MANIFEST to check the packaged activity contract too.
Installed Android touch, accessibility, rotation and paired 2.7.6 behavior are NOT_RUN.
