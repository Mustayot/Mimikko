# P9 → M235 → M234 local wallpaper settings

**PROVISIONAL #17/#14/#33.** This is the native offline branch of the
original Wallpaper tile. It is not the existing substitute scene gallery
and does not replace wallpaper scrolling, contrast or workspace settings.

## Source

- The P9 wallpaper quick tile routes to `/wallpaper/main`.
  [M235 WallpaperMainActivity](../../reference/source/com/mimikko/wallpaper/activity/WallpaperMainActivity.java)
  opens the native `/wallpaper/setting` top action separately from the
  [original Search route](wallpaper-search.md#maintained-journey) and remote
  wallpaper lists. In the candidate, the fixed catalog toolbar offers Search
  at the start and Settings at the end; Android Back still returns to the
  caller. Unavailable content remains explicit rather than importing fixture art.
- [M234 WallpaperSettingActivity](../../reference/source/com/mimikko/wallpaper/activity/WallpaperSettingActivity.java),
  [layout c6](../../archived/decoded/res/layout/c6.xml) and
  [slot layout hq](../../archived/decoded/res/layout/hq.xml) put Local
  Wallpapers above the weekly and rotating switches. Hidden account rows
  remain absent. Local Wallpapers opens Android's Gallery role/app.
  Seven Monday-first slots and seven numbered slots are independent.
  The settings mode is initially off; enabling either mode deselects the
  other without losing either deck. The original receives one picked file
  for the exact request/position. On that result, the original
  `WallpaperSettingActivity.n` calls `bgq.b` with `bhk.gl/gm` display
  dimensions. [bgq's bitmap overload](../../archived/decoded/smali_classes3/def/bgq.smali)
  scales uniformly to cover the frame, centers both axes and clips the
  overflow; it does not stretch the image.
- Tracked [bmo](../../reference/source/def/WallpaperUtils$bmo.java)
  reads the weekly index in `Asia/Shanghai`, with no fallback when that
  slot is empty. The rotating helper advances from a saved cursor, checks
  six possible positions of the seven and skips empty/missing copies.
  [Home start](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java#L93-L111)
  invokes the weekly service check. The weekly utility compares the selected weekday image
  with the last applied path and ignores absent slots. The legacy tips also describe midnight
  and rotating gestures, which are outside the foreground weekly recovery below.

## Services task entry

The [original quick-card provider](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider.java)
marks the Wallpaper tile as a fresh-task entry: its click passes 268468224
(NEW_TASK | CLEAR_TASK). In the [archived manifest](../../archived/decoded/AndroidManifest.xml),
M235 uses singleTask and shares @string/qw with 17 other activities, including
the Bangumi and News centers. In the reconstruction, the Services tile starts
a non-exported, standard-mode activity with the unique application affinity
.service_wallpaper. This is a deliberate isolation adaptation: the fresh launch
targets the previous Services wallpaper task rather than a shared feature task.
P6 retains its ordinary caller and SINGLE_TOP dispatch. Neither entry opens M234
or applies wallpaper. Cross-feature task replacement, Back and Recents need
paired device comparison; process identity, transition art and the official
catalog are not established.

## Home shortcuts

[verified, static] Both P6 shortcuts resolve to the same `/wallpaper/main`
as Services. [Old x.xml](../../archived/decoded/res/xml/x.xml#L3) starts
with 壁纸库. [New y.xml](../../archived/decoded/res/xml/y.xml#L5) names the
one-span tile 兽耳壁纸. New's [stock order](shortcut-pool-recovery.md#recovered-contract)
puts it third after two unsupported wide entries and before Schedule. It
is not a package alias, an external URI or the demonstration gallery.

[provisional, #12/#17] On a clear workspace, open Quick apps and choose
Wallpaper. Old keeps its six positions. In New, existing private edits,
including an intentionally empty menu, are not backfilled. Each menu can
restore the shortcut through its own editor. Only the active window may
request launch. Dismissal hands off to the same focused, settled Home
page after checking the saved selection again. A removed choice,
replaced page or rejected activity starts no substitute. Entry opens
only the existing private M235. Back from idle M234 returns to M235;
another Back returns to the caller. No picker, import or system write is
requested on entry. The explicit actions below remain separate.

[verified, host] Run `python3 -B tests/analysis/run-shortcut-local-tools-probe.py`
for the production dispatch, extracted intent and Back handlers with
window, preferences and Activity doubles. Both versions passed default
and changed orders, re-add, delayed focus, stale and denied cases.
`python3 -B -m unittest discover -s tests/ci -p 'test_wallpaper*.py'`
exercises the existing store, explicit transport and interruption controls.
No device wallpaper changed. [unverified] On Android compare both menu
versions with P9 after a cold launch, confirm the same saved deck,
try canceled picking and Back, then compare default labels, artwork,
gesture and focus transitions separately with L1 and L3. The platform
gallery glyph is provisional. Android and paired 2.7.6 remain NOT_RUN.

## View local wallpapers in the Android Gallery

[Verified, L3 static] [M234's explicit Local wallpapers action](../../archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSettingActivity.smali#L387-L485)
resolves the Android Gallery category. Zero or one visible result retains
the category launch. With multiple results it opens the first Gallery's
package-scoped launcher entry. A failed query or launch falls back to one
plain `ACTION_VIEW image/*` with no image URI or grant.

[Provisional] Services or Quick apps → Wallpaper → Wallpaper settings →
View local wallpapers restores those native launch paths. Android may still
decline either intent. Retired or covered settings cannot start another
app, and a terminal failure stays in Settings with the existing unavailable
message. Android 11+ discovery adds only the Gallery category; no media
permission, document pick, import, slot change or wallpaper write occurs.

[Verified, host] The [transport suite](../../tests/ci/test_wallpaper_slots.py)
runs the exact M234 callback through synthetic resolver and Activity routes.
Unchanged main `04f0e945` fails the multiple-handler route. The candidate
passes zero/one/multiple handler, fallback, owner retirement and
double-failure controls. Android app resolution and returning from an actual
Gallery, visual parity and paired official 2.7.6 remain **NOT_RUN**.
Classic replay does not exercise this action.

## Help before enabling a deck

[verified, L3 static] [Layout c6](../../archived/decoded/res/layout/c6.xml) places
a separate 14-dp help mark and an end-aligned switch on each weekly/rotating
row, outside the conditional horizontal deck. On the supported system
versions, [M234's `aP` and `aO`](../../reference/source/com/mimikko/wallpaper/activity/WallpaperSettingActivity.java#L297-L313)
open the distinct weekly and rotating explanations with a dismiss-only
action. The former explains midnight and leaving the previous wallpaper
in place when no image is set; the latter explains cycling on page swipes.
Neither handler changes a setting.

[provisional] Both deck headers expose independent, labeled Help and
Switch controls even when neither deck is enabled. The 14-dp platform
help mark has its own 48-dp touch target; the end Switch announces its
deck name and current checked state. The two dialogs distinguish the
original explanation from today's separate opt-in: the weekly check
runs on eligible Mimikko Home returns, and rotation follows an eligible,
settled Home swipe. Opening or dismissing help neither changes a mode
nor grants automation, picks media or changes wallpaper. Back dismisses
help to the same Settings view; configuration recreation discards the
read-only dialog without reporting an interrupted write. Active mode,
private slot decks and explicit operations are unchanged.

[verified, host] The new native-header probe tests layout parameters and
labels, both disabled/active mode explanations, focus and stale control
rejection, dismissal and saved interruption state. The explicit Switch
still writes through the existing store; Help leaves that store alone.
Actual glyph pixels, large-font/RTL layout, accessibility events,
installed Back/recreation and paired 2.7.6 are **NOT_RUN**.

## Recognizing a saved slot before replacing it

The L3 [weekly](../../reference/source/com/mimikko/wallpaper/adapters/WallpaperSettingWeeklyAdapter.java)
and [numbered](../../reference/source/com/mimikko/wallpaper/adapters/WallpaperSettingRandomAdapter.java)
adapters bind each position's saved picture to its own day image. The picture
opens selection for that position; the separate clear action is not a picture tap.
The [original portrait tile](../../archived/decoded/res/layout/hq.xml) is 140 × 249 dp.

[Provisional] Both active decks now show reduced images of their own saved
private still images. Tap the image to choose a replacement for precisely that slot;
cancel keeps the saved picture. The separate Preview and Clear controls retain
their existing confirmations and scope. Selecting another deck, rerendering,
pausing or retiring the Activity discards obsolete image deliveries. Thumbnail
reads do not start a picker, apply wallpaper, change the rotation cursor, or
touch the original import URI. A missing or invalid picture never borrows
another slot's image. The portrait panel uses the original outer dimensions, six-dp corners,
a 47-dp weekly caption over the image and separate top-end clear artwork.
Numbered cards keep their ordinal in the accessible labels, not in an
added visual caption. Clear retains the private confirmation and uses
a stock glyph in a 48-dp hit target; explicit Preview remains a separate
button below the tile. Placeholder art, bitmap sizing/fitting, page chrome,
accessibility behavior and actual screen pixels are not paired evidence.

[Host only] The checked-in thumbnail probe exercises sparse positions, both
decks with different art at the same position, one unreadable picture,
decode bounds, superseded deliveries and pause before/during/after decode.
Its Android decoder is a synthetic double. For the grouped device comparison:
save two distinct pictures across both decks at the same position, identify
each without opening Preview, cancel a replacement, switch away during load,
then reopen. Test actual decode, focus, scrolling and comparison to official
2.7.6 separately; all are **NOT_RUN**.

## Keep the open deck position when a slot returns

[Verified, L3 static] [M234's layout setup](../../archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSettingActivity.smali#L1322-L1345)
mounts two independent horizontal lists. A successful picker result
[replaces the exact adapter row](../../archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSettingActivity.smali#L212-L236);
clearing a [weekly](../../archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSettingActivity.smali#L1034-L1048)
or [numbered](../../archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSettingActivity.smali#L1144-L1158)
card updates its own row without recreating either list.

[Provisional] Scroll to a later day or numbered slot, then cancel the
document picker, open/close a preview, save a replacement or clear the slot.
The active deck keeps its horizontal reading position through those rebinds
instead of jumping to the first card. Weekly and Rotating keep independent
positions until leaving Wallpaper Settings. Offsets are measured from logical
start, clamped to the measured viewport, and carried through a replacement
that has not yet been laid out.

The two L3 RecyclerViews have distinct, state-enabled IDs in
[layout c6](../../archived/decoded/res/layout/c6.xml#L17-L23). The original
horizontal layout managers support native saved anchors. The reconstructed
decks are mounted after loading, so Activity state retains only their two
logical positions and the old tile pitch. Recreation preserves the slot
and displacement at a new density or layout direction; a wider viewport
can clamp the result. A fresh Catalog or Settings entry still starts at
the beginning. No value is added to the private deck file. Picker
receipts, pending writes, previews, applied images and the rotation cursor
are not part of this presentation checkpoint.

The [host probe](../../tests/ci/test_wallpaper_deck_position.py) reruns the
actual viewport and owner callbacks on layout doubles, covering later slots,
multiple rebinds before layout, RTL, clamping, independent decks and fresh
entry. On the exact predecessor, recreating with a changed density lost
the later Rotating slot and started at zero. The updated callback probe
keeps both positions even if the visible replacement has not measured,
rejects malformed anchors, and checks that a pending picker remains
interrupted rather than resuming. Installed gesture/focus behavior,
pixels, recreation and paired official 2.7.6 remain **NOT_RUN**.

## Connected path

Open P9 **Wallpaper → Wallpaper Settings**. Pick one still image for a
slot by opening its source sheet. Both weekly and rotating slots offer
**Choose image** (Android's document picker) and **Take a photo**. The
[L3 caller](../../reference/source/com/mimikko/wallpaper/activity/WallpaperSettingActivity.java#L266-L323)
opens a single-image album with its camera enabled on both routes. The
source sheet adapts that choice without enumerating the user's library.
The camera accepts only its own temporarily granted private output file;
returned URIs and thumbnails are ignored. Canceling, an invalid output,
or losing the Activity does not replace the old slot. Both sources enter
the same display-framed preview and require explicit **Save**. Neither
sets the Android wallpaper at capture time. No permissions, stored slot
formats or backup formats change. The source sheet, private provider and
explicit save are local adaptations, not original UI parity. Host route
and shared-owner tests use synthetic images; Android camera/codec and a
paired official comparison remain NOT_RUN.

For documents the app uses a single
read-only result owned by that view and exact slot generation, with no
persisted URI, metadata or storage permission. Its existing bounded
M234-specific decoder orients the image from the same granted bytes. New and
replacement imports center-fill the owning display at its actual dimensions
where the target fits 2,073,600 pixels and a 2400-pixel edge. Input dimensions
remain bounded to 16,384 per edge and 64 million source pixels before sampling,
with the existing 12 MiB encoded input limit. The actual decode is capped to
one 2,073,600-pixel raster; oriented input and the crop are independently
bounded to the same raster scale. A large source can still be downsampled.
The 2 MiB encoded output limit is enforced while writing, not after an
unbounded compressor buffer grows. A larger display or an over-limit encoded
picture uses the previous 1024-edge framing (if distinct); the preview labels
the smaller copy. If even that copy is too large, the import fails without
replacing a saved slot. Native encoder workspace and device peak memory are
not measured by these source bounds.
The secure preview decodes the exact staged WebP bytes that **Save** writes;
Cancel leaves both decks unchanged, and Save itself does not apply the
wallpaper. Opening a saved slot retains its original bytes and uses the
separate **Set Home wallpaper** confirmation. The bounded fallback,
possible source sampling, Android document grant, and explicit private Save
preview are maintained adaptations, not original media parity. Existing
JPEG slot files, IDs, scheduled state, and the v3 JPEG-only backup contract
remain unchanged; browsing and reopening never reencode an old file. The
ordinary preview and backup review still decode bounded display previews;
saved and acknowledged bytes remain the original staged private bytes.
A host codec round trip is not evidence of installed alpha compositing or paired parity. No source URI
is retained or reopened after the draft,
and the source is never changed or removed. Committed copies live in private
no-backup storage and survive ordinary reopen. Clearing a slot asks
confirmation, removes only its now-unreferenced managed copy and
does not change the active wallpaper.

Review a saved slot directly or use the configured deck's
**Preview today’s slot** / **Preview next slot**. Preview honors the source day/cursor selection without applying anything by itself.
Only a further explicit **Set Home wallpaper** confirmation calls
the [Android WallpaperManager](https://developer.android.com/reference/android/app/WallpaperManager)
with `FLAG_SYSTEM`, no separate lock-screen request and no OS
backup permission for that image. Gallery or apply refusal is visible.
No existing scene, source file, or wallpaper is read or trimmed, and the
deck switches alone do not grant any automation. For the explicit rotating operation the cursor advances only
on Android's nonzero acceptance ID; this intentionally does not advance
on an unsupported/failed application. Configuration changes invalidate
stale drafts and confirmations. Each confirmed write requires its own focused, attached settings or confirmation
window and an unlocked foreground owner at the point of publication or
system handoff. Pausing, losing that window's focus or detaching retires
the grant permanently. The document picker and read-only preview do not
inherit a write grant. The date/slot is rechecked again before apply.
A call already submitted to Android can finish after leaving and cannot
be recalled: an acknowledged wallpaper change is reported as such,
even when a retired grant prevents saving the rotation cursor. A
confirmed local record that already committed is not rolled back.
The independent scene preview setting may still cover the system wallpaper in Mimikko.

### Bounded display-resolution new import

[L3 static] The source `WallpaperSettingActivity.n` uses `bhk.gl/gm`
(real display width/height) and the center-fill `bgq.b` method; `bgw.a`
passes quality 100 with the selected WebP encoder. These statements are
from the archived Smali; no L1 installed-pixel equivalence is inferred.
New imports request the same Android `Bitmap.CompressFormat.WEBP` quality 100.
[Android documents](https://developer.android.com/reference/android/graphics/Bitmap.CompressFormat#WEBP)
that the encoder is lossless at 100 from API 29 onward; on earlier supported
versions it is lossy. The existing bounded center crop, preview before Save,
and deliberate smaller fallback are unchanged.

The opaque slot ID resolves to one private file: historical `.jpg` or new
`.webp`. Opening a deck does not convert files. New WebP wallpaper snapshots
use MMD10; mixed snapshots containing one use MMD11. Historical JPEG MMD3
and its MMD4/6/8 mixed envelopes retain both their byte layout and their JPEG
restriction. MMD9 can wrap either generation without re-encoding media.
The reader checks the bounded still container and intrinsic dimensions;
Android preview decoding is separately required before a user applies it.
No wallpaper grants, Home receipts, or lock-screen behavior changed.

The synthetic host probes cover both display orientations, unchanged fallback
dimensions, source-header sampling bounds, encoder overflow even when the
compressor catches a stream exception, explicit reduced framing, and the
unchanged private slot/backup/restore byte contract using generated raster
doubles. [The test-only parent](https://github.com/Mustayot/Mimikko/actions/runs/52770950449/job/163335278037)
failed the new framing assertion on the unchanged 1024-edge implementation.
[Repository integrity](https://github.com/Mustayot/Mimikko/actions/runs/52772847607/job/163341769272)
on `d7ce4ebc` passed 629 tests with one skip, including the M234 synthetic
framing, bounded import, owner and HD-byte backup controls. These are host
checks, not codec or device evidence. Native Android JPEG/WebP encoding,
allocation peaks, current-device wallpaper rendering and paired 2.7.6
remain NOT_RUN. The new-format probes additionally use generated opaque and alpha WebP files, mixed records with three desktop configurations, malformed records and version mismatches with valid checksums.

## Weekly wallpaper on Home

[provisional] In **Wallpaper Settings → Weekly**, the separate **Apply the weekly wallpaper
on Home** switch grants future system Home wallpaper changes for the saved weekly deck.
The previous configuration, and selecting Weekly alone, grant nothing. Turning the new
switch off, disabling Weekly, or selecting Rotating revokes that permission without
deleting any images. An existing app-private record in MWS1 remains readable; the enum,
slot order and private filenames are unchanged. MWS2 marks an explicitly armed Weekly
record; revoking permission returns to MWS1. An older candidate build cannot read the
armed record until the switch is turned off in this build.

On each resumed, focused, settled Mimikko Home visit, a single worker checks the Shanghai
weekday and uses only that day's existing private copy. Missing, unreadable, malformed
or out-of-directory material never falls back or changes wallpaper. The start of drawer
or widget transition, Overview, native drag/pre-drag or workspace lock invalidates the visit
synchronously; focus loss, pause, replacement and detach also retire it. No worker reads
View state. Device lock and the authorized Shanghai date are rechecked at the Android
handoff. Only the existing HOME-only wallpaper call is used. A positive OS receipt
records the last app-applied private slot, so ordinary reopening does not repeat an
acknowledged change. If receipt replacement fails, the latest positive acknowledgement
outranks the stale durable receipt across recreated stores in this process. Only a
successful durable write is restart evidence.

The [L3 weekly Help](../../archived/decoded/res/values/strings.xml#L1723-L1727)
describes switching to the configured image at midnight and retaining the existing
wallpaper if no image is configured. [The L3 utility](../../reference/source/def/WallpaperUtils$bmo.java#L66-L87)
checks the current slot and skips unchanged paths; [its calendar](../../reference/source/def/WallpaperUtils$bmo.java#L194-L202)
uses Asia/Shanghai. The old service's precise midnight wake mechanism and installed L1
behavior have not been established.

For a Home that stays visible across the day change, the same opt-in now rechecks
at the next [protected Android clock signal](https://developer.android.com/reference/android/content/Intent#ACTION_TIME_TICK).
The listener is registered only by the live foreground Home and removed with its
existing ownership fences. Both weekly and rotating setter leases are revoked before
platform unregistration, even if that call blocks. Same-day signals and repeated draws do not queue another
lookup. If the worker is busy, the next protected signal can retry; a draw cannot.
An old day's in-flight request is revoked before the new day's check. An empty or
unarmed day changes nothing. This adds no permission, background service, alarm,
manifest receiver, or lock-screen write. It does not restore the day while Mimikko
is closed. Rotating is separate.

The [host rollover probe](../../tests/ci/test_weekly_wallpaper_home.py) drives the
production foreground owner and clock callbacks with synthetic Android events.
Unchanged main `b9e18a1d` did not check the next day while Home stayed open.
Controls include old-day retirement, no same-day repeats, empty or unarmed
behavior, covered/stale receivers, a clock correction into another week and a full
worker queue. A deterministic unregistration seam also holds the UI call open while
workers reach the setter fence: Weekly focus loss, Weekly pause, and Rotating focus
loss must all refuse the write. The private store and Android setter boundaries are independently
covered by the existing host tests; installed clock delivery, actual wallpaper
changes and paired official 2.7.6 remain **NOT_RUN**.

## Rotate after a Home page switch

[verified, L3 static] [MimikkoLauncher.kn](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.java#L748-L759)
checks the leading `bhq.cD(500L)` window before notifying
[the controller](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java#L426-L437).
[bhq](../../archived/decoded/smali_classes3/def/bhq.smali) uses elapsed realtime
and does not renew the window on suppressed notifications.
The [wallpaper utility](../../reference/source/def/WallpaperUtils$bmo.java#L327-L355)
advances a persisted numbered position and tries at most the following six slots.
An empty deck never selects another source.

[provisional] In **Wallpaper Settings → Rotating**, separately enable **Rotate
wallpaper on Home page changes** and save the desired numbered slots. The
finger route applies only to a genuine one-finger Home release that makes Launcher3
snap to a different attached page. The same exact page must finish settling.
Opening Home, a canceled or same-page swipe, restoral, a programmatic page
change, a replaced page, an ineligible window, and repeating the draw do not
advance the deck. A new Workspace touch retires queued rotation from the
previous page before movement or another snap. Both a tap and a native thumb
drag update the saved opt-in; the switch displays only the confirmed choice
until the write succeeds. This is the maintained foreground finger route.
The explicit non-touch routes below share its same destination and store;
automatic or programmatic page movement stays outside the maintained opt-in.

The existing six-slot order, private copies and system HOME-only write remain.
Each accepted turn tries the next readable saved image, once, using the same
foreground/device-lock check at Android handoff. A missing or refused image
does not advance. A positive Android receipt advances the cursor; if the
owner retires before the cursor is saved, the same recorded image is not sent
again and a fresh eligible turn can reconcile the cursor. No wall clock, alarm,
network, lock-screen operation or external image offer is introduced.

A normal MWS1 or authorized Weekly MWS2 record never opts into Rotating.
MWS3 represents separately armed Rotating, without changing slot ordering,
filenames, cursor encoding or Weekly receipts. Turning off the switch or
switching mode revokes it. Earlier builds do not read an armed MWS3 record;
turn it off before using the same data with an older candidate.

Focused host tests exercise the real slot owner with a simulated Android
acknowledgement and the real turn owner against lifecycle and lock doubles.
They check the production Workspace hook but are not Android dispatch, image
rendering or paired official 2.7.6 evidence. These remain NOT_RUN.

### Rotate after a deliberate non-touch Home page change

[Verified, L3 static] [PagedView.dispatchUnhandledMove](../../reference/source/com/android/launcher3/PagedView.java#L832-L855)
maps physical left/right (including RTL) to an animated snap.
[The forward/back accessibility actions](../../reference/source/com/android/launcher3/PagedView.java#L1699-L1715)
use that same native path. In spite of the log text “preFlingSnapPage”,
[the common method](../../reference/source/com/android/launcher3/PagedView.java#L1480-L1509)
passes the earlier pending page to [MimikkoWorkspace.at](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L153-L160)
for any non-immediate snap. A changed destination can notify the same
rotating wallpaper controller, not a second picker or setting. The installed
donor [hotseat listener](../../reference/source/com/android/launcher3/s.java)
and [workspace icon listener](../../reference/source/com/android/launcher3/u.java)
also route actual directional keys through [FocusHelper p](../../reference/source/com/android/launcher3/p.java).
The hotseat path can snap directly; a focus request to an occupied page reaches
the [pager's child-focus snap](../../reference/source/com/android/launcher3/PagedView.java#L1380-L1386)
inside the explicit key dispatch.

[Provisional] When M234 already has the rotating opt-in, the Workspace’s
native page-boundary keyboard moves and explicit accessibility page scrolls
now count on both sides of the current page. Directional or Page Up/Down
key-down from a live focused hotseat or workspace shortcut is also eligible
when the actual native focus handler turns to one of the prior attached neighbors.
FocusHelper still decides navigation, focus, orientation and sound; bare
focus callbacks and the fullscreen and folder listeners do not gain authority.
The native handlers still decide
whether to move and which direction to use. The exact attached starting page
and adjacent target must own the synchronous command and its non-immediate
snap; only that destination may consume the single receipt after settlement.
An unhandled action, focus-only movement, edge, active finger, modal or
retired window, replacement page, or unrelated programmatic snap does not
advance the deck. The ordinary finger route, 500 ms admission window, current
HOME-only write, saved slots, mode and write acknowledgement are unchanged.
No private image is opened except through the existing, separately opted-in
local slot owner. The switch description now names both supported ways to turn the page.

[Host evidence] On the pinned native source, a genuine D-pad action settled
the next page without delivering a candidate rotation before the change.
[The applied-native probe](../../tests/analysis/run-wallpaper-native-navigation-probe.py)
runs the actual Workspace/PagedView callback chain, LTR/RTL and both
accessibility directions, repeat draw, replacement/covered owners, immediate
snap and unrelated input with synthetic views and a recording deck callback.
[The focused-key probe](../../tests/analysis/run-wallpaper-focused-key-probe.py)
likewise runs the actual installed key listeners, FocusHelper, FocusLogic and
native pager focus callback: both hotseat directions and both occupied
workspace directions settled on the earlier candidate without a deck turn.
The corrected probe covers the native focus path, RTL, duplicate native
snaps, no-op, locked or covered Home, exact replacements during and after
the key, canceled/late input, and direct programmatic focus.
Run both with the applied `app/.launcher3/src/com/android/launcher3` directory.
The existing private cursor/lifecycle tests use disposable state and fake
Android write receipts. The first-run and two-app folder emulator fixtures
do not enable M234; installed Android and paired 2.7.6 are **NOT_RUN**.

## Evidence

[Host fixtures](../../tests/ci/test_wallpaper_slots.py) use generated
miniature images and Android method doubles only: 22 state, 32 private
store, 22 Android transport, 12 framing/raster, and 12 result/preview receipt
controls, plus 10 bounded-import controls and a synthetic HD-byte backup journey. Synthetic decoding and Canvas doubles exercise centered rows and
columns, portrait/landscape size bounds, grant denial, same staged bytes
through preview and Save, and late-result recycling. The exact queued
Activity owner probe adds pause, focus, lock, cancel, fresh re-entry,
discarded-preview and receipt controls. The new
weekly controls cover old-record opt-out, explicit authorization, shadow-free Shanghai
selection, lost ownership and day rollover at the Android edge, positive-receipt
deduplication, refusal, symlink/missing input, and revocation without deleting a deck.
The dedicated foreground probe compiles the actual owner against Android signatures
and exercises pause, detach, lock, focus regain and absent repeated pre-draw writes.
The P9 owner harness separately checks exact dispatch and stale,
locked, unfocused and disposed tiles. Scoped Java compilation used the
real wallpaper, Photo and P9 sources against API 35 with Launcher
seams; AAPT2 compiled both locales. The exact system
effect, picker/denied-provider behavior, launcher-versus-system visuals,
focus and paired 2.7.6 comparison remain **NOT_RUN**. Verify these with
isolated synthetic imagery before acceptance. No historic catalog, background schedule, automatic rotating gestures, account
state or backup migration beyond the app-owned record is claimed.
