# M268: Home tint

**PROVISIONAL #14 / #31 / #33.** The [candidate](../../app/src/main/java/com/android/launcher3/HomeTintSettings.java) recovers temperature selection, strength and dimming, not the original global overlay. It adds no permission, separate service, notification, brightness setting or health claim.

## Evidence and implementation

- L3 [enabled preference](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/e.smali#L58) defaults off. The [manager](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/c.smali#L370) reads mode 0, strength 0.5 and dimming 0 by default. It maps [modes 0–3](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/c.smali#L77) to colors `f0`–`f3`. The four [mode cards](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b$a.smali#L48) have separate accents `ew`–`ez`, not the filter colors. The adapter binds a two-column grid with 4 dp decoration. The [resource check](../../tests/ci/test_reference_resources.py) compares the eight scalar entries and the `hw` list / `fu` item layouts across the pinned APKs; the check cannot establish which code L1 ran.
- The L3 [settings fragment](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b.smali#L403) reads each slider as truncation of the fraction times 100. [On input](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b.smali#L647), save progress divided by 100 as a float. The displayed 53 can reopen at 52, but displaying a slider must not save 0.52 back over 0.53. The [drawing code](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/ui/EyeShieldView.smali#L274) fills with the tint first, then a black mask, with [alphas](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/ui/EyeShieldView.smali#L338) truncated from 102 × strength and 204 × dimming. A single fixed orange wash or a screen brightness adjustment cannot represent this.
- In the candidate, the existing **Personalize Home** switch and **Home tint** switch share the same snapshot bit. A new switch edit reads, modifies and writes the current row in a single transaction, publishing the cache only after completion. Mode and two float values use separate private preferences, not a snapshot extension. Existing tint users now get the recovered defaults in place of the fixed wash. Changes persist on input. The white sample previews settings even when disabled. [Home](../../app/src/main/java/com/android/launcher3/WorkspaceMenu.java) sets a two-pass foreground on resume, or clears it when disabled. It adds no input target.
- The original [overlay path](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/c.smali#L469) is not bound. The local preview, labels, accessible minimum targets and ordinary-build swatches are provisional, not archived art or pixel parity. No changes to other apps or separate windows.

## Settings entry and original cards

[verified, L3] [M150](../../archived/decoded/smali_classes3/def/axh.smali#L695-L808)
appends Eye comfort after Quick menu when the
[provider](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/EyeShieldProviderImpl.smali#L63)
is enabled (true). This is not the disabled floating-ball provider.
[EyeShieldSettingActivity](../../reference/source/com/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity.java)
binds toolbar Help, the switch, temperature title and summary, a two-column grid,
strength and brightness. [TempModeAdapter](../../archived/decoded/smali/com/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter.smali)
binds [fu](../../archived/decoded/res/layout/fu.xml) and a separately tinted outer
[al](../../archived/decoded/res/drawable/al.xml) selected outline.
[The state list](../../archived/decoded/smali_classes3/def/bgr.smali#L412-L471) puts
transparent first (not selected), then the selected accent. Each mode uses
its own 480 × 140 image, u2 through u5. The [private overlay](../../app/local-settings-art.gradle)
checks the source digests and retains xxhdpi; the ordinary build uses the existing
radio colors, not the images.

[verified, L1/L3 static] Rechecked both [file digests](classic-reference.md#reference-pins).
AAPT2 2.19-12782657 resource IDs and the [ordered XML comparator](../../tests/ci/test_reference_resources.py)
matched layouts au/ff/g5/kg/hw/fu, drawables al/fk and the eye, reminder and close
vectors. The 12 string table entries pi/pj, jn/jo/jp/jq/jr, jv/jw/jx/jy and k0
also matched. Following each APK’s own resource table, all four PNG streams
matched each other and the frozen decoded inputs byte for byte. This compares
packaged resources, not the running screen, grant decisions or click handling.

[provisional] The M150 row and retained tools shortcut share a child DesktopTools page.
Switch failure rolls back the control. On resume the panel rereads the shared Home bit
and private mode and fractions without writing the displayed rounded progress back.
The Help dialog explains the actual local scope and closes with its owner. Chinese
mode names follow jv through jy; Help text and the scope label deliberately avoid
claims of a global overlay, medical benefits or an applicable OEM permission handoff.
The white preview remains below the reference controls. Card height uses available
column width × 0.3233533 with a minimum touch target; geometry and platform controls
are not measured equivalents.

[verified, host] [Targeted replay](../../tests/ci/test_settings_eye_comfort.py)
checks the two routes statically and runs the actual controller against doubles
with art on and off. It covers Help reentry, switch failure, all four selected
outlines, preview layers, close and stale callbacks, and reopening a stored 0.53.
Focused API 35 Java compilation used a DesktopStore boundary double; AAPT2 linked
ordinary and overlaid resource slices, not a Gradle application build. No existing
classic replay checkpoint covers this path.

## Live preview on the active M268 window

[Verified, L3 static] [The original manager](../../reference/source/com/mimikko/mimikkoui/eyeshield/c.java#L99-L135)
updates the already-mounted EyeShieldView directly when a mode or either
slider changes. The existing Home renderer already uses its two-pass
color and black mask, but on exact main `31572d89` the native settings
controller passes those layers only to a small white sample.

[Provisional] With Eye comfort enabled, its own active, focused Settings
decor now shows live changes from the same two-pass palette. This drawable
changes no input target, window flags, other overlay or brightness. The
white sample receives that same tint once; when the setting is off it keeps
its previous sample-only preview. This is not the historic system overlay:
other windows, dialogs, apps and platform UI do not get the new preview.
There is no new service, permission or art. Help and the same Home filter
on Back remain in their existing owners.

Focus loss, pause, detach, replacement and close retire only the current
window drawable. Focus and resume in either order restore the current
settings once the exact window is attached and laid out. A focus-only
return rereads the shared switch. Covered controls cannot write a new
setting. A failed toggle keeps the committed view, and programmatic slider
binding still cannot round the saved value.
[Focused host tests](../../tests/ci/test_settings_eye_comfort.py) reproduce
the old sample-only result and now check both passes across all modes,
focus/resize/teardown, another decor and an unrelated drawable. The actual
owner/filter and native focus callback compile against pinned API 35
with a compile-only settings store; ordinary default and zh-CN resources
link with AAPT2. Installed Android drawing, window transitions and paired
2.7.6 are **NOT_RUN**.

## Separate live percentage rows for strength and dimming

**PROVISIONAL #14.** The
[original M268 panel](../../reference/source/com/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity.java#L143-L157)
creates two independent 0–100 SeekBarPreferenceItem rows. The
[preference binder](../../reference/source/def/SeekBarPreferenceItem.java#L42-L78)
updates the summary after progress, and [kf](../../archived/decoded/res/layout/kf.xml)
puts that percentage under its fixed caption with the slider at its end.

Eye comfort now uses the same maintained native kf layout as M163, with
Strength first and Dimming second. Each caption remains fixed as its own
percentage and accessible slider value update. The Home tint scope, overlay
ownership, real input writes and truncation on display are unchanged. Opening a
panel or returning to a stored 0.53 must not write its displayed 52 percent back.
Both layout variants keep the panel's existing inset and an accessible slider
target; proportions and touch are not established on Android.

The [host probe](../../tests/ci/test_settings_eye_comfort.py) failed on exact
main 972deb51 because the sliders were independent full-width siblings. The
candidate passes the source/layout and real callback checks, including the
separate values, live preview, covered input and stored precision on reopen.
No art input changed. Android UI, TalkBack and paired 2.7.6 are **NOT_RUN**.

## Verification

[Four JVM tests](../../app/src/test/java/com/android/launcher3/HomeTintTest.java) cover palettes, malformed settings, two independently truncated alphas and slider reopening. A temporary host test compared the actual candidate controls and foreground layers to the four first-party L3 progress and alpha methods (invalidation stubbed) over 4 × 101 × 101 combinations. It also exercised the candidate tools and store against synthetic SQLite and the Home style method with recording UI doubles: all 256 masks in both directions, stale flags, failed read and failed write, disable, reopen and the same child callback. Reversing layers, ignoring the switch, replacing the transaction read with cached fallback, or publishing before a write failed those checks.

**Android NOT_RUN.** On an isolated target, check all four modes at minimum, midpoint and maximum on Home. Reopen after rotation and process recreation. Verify underlying scrolling, taps, long press, the secure notebook window and leaving Home; host callbacks cannot establish real touch dispatch, blending, display insets or window isolation. Compare the original on an authorized target before accepting parity.
