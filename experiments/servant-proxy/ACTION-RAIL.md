# Private M266 Assistant page action rail

**PROVISIONAL #11/#33.** The existing local-only floating servant opens
an Assistant page with the original end/bottom action rail. Schedule uses
the existing all-tasks route, Exit finishes, and system Back retains its
native behavior. Assistant and Bangumi are explicitly unavailable. The
full-size character is still unavailable. None of this alters the
ordinary build or the floating control's focus rules.

[Verified, L3 static] `activity_servant_page` / `res/layout/bl.xml`,
style `hu`, dimension `du`, colors `ji`–`jl`, and the two helpers
`ServantPageActivity.cb` and `bgr.nV` fix the row order, 48 dp
footprint, 24 dp bottom margin, 28 dp icon, original tints/pressed
subtraction and 11 sp text. `anim/ak`–`an` preserve the four 280 ms
open/close fades. The status note, disabled feedback, insets and English
abbreviations are explicit adaptations; no original full-size view,
server routes, permission or legacy task identity is recreated.

Use the [existing isolated offline M266 build](README.md#optional-android-companion-proxy-comparison).
The action-rail staging script pins nine already checked-in loose resources
and uses its own resource subtree under the existing private build output.
It does not add a tracked copy of any original vector or transition or
include them in an ordinary build. The optional mute vectors retain a
separate source directory.

`python3 -B -m unittest discover -s tests/ci -p test_m266_action_rail.py -v`
passed all three focused tests, including 16 assertions against exact
maintained code using host Android-signature doubles for both supported
transition branches. Nine source digests were checked and XML parsed.
AAPT2 linking, full opt-in APK assembly, real installed navigation,
wallpaper/insets, animation and official comparison are **NOT_RUN**.
