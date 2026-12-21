# Ordinary M150 Drawer icon selection

Source-backed design for #14/#12/#33. This checkpoint records the gap and
plan only. Installed Android and paired 2.7.6 remain NOT_RUN.

[The original dialog](launcher-settings-recovery.md#drawer-icon) supplies
a two-column grid in type order 0 / 1 / 2 / 4, separate Cancel and OK,
67 dp art and 13 dp checked mark. Its four static white marks are the
square ears and eyes, round ears and tail, play silhouette and roof
silhouette, from the existing frozen uw/ut/uu/uv records respectively.
Only the top image of the existing rank-reserved All Apps button is
updated. Original artwork is already qualified by the existing, explicit
local comparison profile; that does not qualify installed behavior.

The ordinary build currently cannot show the picker until a user supplies
the entire matching APK through its optional local document route. Make
the chooser usable directly, with four source-shaped vector renditions
when verified art is absent. Use the same selected type and drawing for
the choice and the existing All Apps button; standard preview contrast
may be adapted without tinting the actual Home mark. Keep the explicit
local import a separate option, and retain verified bundled/imported art
when available. No downloaded APK, private external material, new
permissions, rank changes, touch target changes, or vendor executable
processing is needed for the ordinary journey.

Focused checks should launch the actual chooser without a local bundle,
tap / Cancel / reopen and then choose / OK / return / cold rebind, check
0/1/2/4 order and exactly one publication, confirm no implicit import,
exercise the separate explicit local option and retire stale dialogs.
Host rendering and resource link are distinct from real Android visuals,
A11y, and the official comparison.
