# M203 and M202: Settings appearance

**PROVISIONAL, #14/#31.** This is the app's Settings theme, not the
companion wardrobe, Home-only eye tint or Android system wallpaper.

## Source

- [P9 user card](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L154-L158)
  binds Custom skin to `aD`, not the shop or wardrobe. The [L3 route](../../archived/decoded/smali/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.smali#L238)
  spells the destination `/user/skin/seleted`. Its [click window](../../archived/decoded/smali/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.smali#L1045-L1048)
  accepts the first tap per 500 ms.

- [SelectedSkinActivity](../../reference/source/com/mimikko/user/function/skin/SelectedSkinActivity.java)
  and [layout bh](../../archived/decoded/res/layout/bh.xml) show separate
  Default and Custom choices. `aca` loads the active mode, `bh/aCc` selects
  Default, and `aCb` enters the custom editor via the historical permission route.
- [CustomSkinActivity](../../reference/source/com/mimikko/user/function/skin/CustomSkinActivity.java)
  and [layout ah](../../archived/decoded/res/layout/ah.xml) expose the background
  preview, change picture, theme colors, opacity and blur. `aBO` applies;
  moving the controls is not an apply. `pj` applies opacity plus 51 and the
  [presenter](../../reference/source/com/mimikko/user/function/skin/b.java)
  quantizes blur progress by 0.1 before the original filter.
  [Array d](../../archived/decoded/res/values/arrays.xml#L36) contains the 17
  colors in order. The source presenter uses the screen aspect for crop, checks
  for a chosen color, and can apply through local or account-backed paths.
- [Display helper](../../archived/decoded/smali_classes3/def/bhk.smali) `gj/gl/gm`
  reads the real display width and height, not the dialog. The presenter
  passes both pairs to [crop dispatch](../../archived/decoded/smali_classes3/def/bec.smali):
  one path, size and aspect, Durban request 200. The result flows through
  `CustomSkinActivity.onActivityResult` → `u` → `O` before a separate Apply.
  On a missing background, `aBY` sets `dtr` and opens the album; its cancellation
  calls `onFinish`. This is distinct from dismissing the crop itself.

## Local journey

**Services → Custom skin** opens M203 directly. **Desktop tools → Settings
theme** still opens the same private selector. **Mine → Custom skin**
now opens that selector too; the original [MinePageFragment card
list and item dispatch](../../reference/source/com/mimikko/user/function/main/a.java)
put `/user/skin/seleted` before Feedback. Original Mine is account-gated:
making only the existing local Settings theme available in guest Mine is a
maintained adaptation, not historical logged-out behavior. The current
attached, focused Mine must own the launch, with no profile editor above it.
A denied launch leaves Mine in place. Back returns to the same Mine visit;
modes, picker permissions, saved images and which surfaces the theme paints
are unchanged. [Host Mine callbacks](../../tests/ci/test_local_mine.py)
exercise the real selector intent, missing/denied target and current-visit
return. Installed task/Back handling and official 2.7.6 remain NOT_RUN. The current user card must
belong to a focused, settled Services page. A missing or denied destination
leaves the user there; no external fallback or automatic retry. M203 Back
returns to the caller without replacing the Home task.

[SelectedSkinActivity.fA](../../archived/decoded/smali_classes2/com/mimikko/user/function/skin/SelectedSkinActivity.smali#L412-L428)
projects the active mode into complementary checks. Each whole column is a
single accessible action; only a successful save changes the checks. The
isolated Classic profile displays the two static examples from bh.xml
(default a0z then custom a0y, each 138 × 247 dp at full size), not a user's
photo. Ordinary builds have labels and checks without the original images.
The Default display change retains explicit local confirmation and the saved
custom photo; the distinct removal action below is the deliberate erase.
The Custom choice enters M202.
With no saved
custom image, entering Custom opens a source sheet. Choose image opens Android's local image picker before the
[private single-choice album](#choose-a-theme-photo-from-the-album). A saved
image reopens without a grant. Canceling the initial picker or album returns
to the selector; a canceled replacement leaves the draft intact.
Frame the selected image in the private [crop editor](square-crop.md):
move, pinch, rotate or double-tap; Adjust has equivalent step controls.
The frame follows the display aspect at selection, independent of dialog size.
Back from framing preserves the previous draft. Confirming the frame renders
a temporary preview, not a saved theme. Adjust the source palette, opacity range and
quantized blur in the preview. Apply requires an actual chosen color and image.
Canceling the picker or losing read access does not replace the prior draft.
Back from the editor discards uncommitted changes. The saved mode and appearance
return to the same selector and survive cold reopening. Applying Default
switches the display without removing the saved custom image.

Only one confirmed image is read through its temporary `content:` grant. It
uses the same size-checked decoder and JPEG orientation as the existing photo
tool, then stores a bounded downsampled JPEG without source URI or metadata.
Preparation, blur, verification and save run off the UI thread. The saved record
contains the display mode, image and three validated settings. It is verified
before atomic publication; a stale or failed apply leaves the current setting intact.
After rotation an in-flight authorized save may already have committed; reopen
to see the actual record. Unconfirmed drafts or picker results are not replayed
into the replacement screen.

The active theme paints the settings shell backdrop and toolbar accent. The
picker preview/editor and a shell showing a private background opt out of
Android window capture. The preview fits the entire confirmed frame; the
actual shell fills its bounds. The shared framing controls, local 640-pixel
long-edge cap, JPEG encoding and CPU fallback blur are provisional, not an
exact Durban export or RenderScript pixel comparison. Shell labels retain their
reviewed fixed contrast overlay. Default leaves the previous shell paints unchanged.
No global wallpaper, broader gallery/storage permission, remote account write,
new provider, wardrobe or snapshot category. Local images are not
included in the existing settings backup.

### Editable M202 shader and radius-dependent CPU filter

**PROVISIONAL #13/#14/#33, L3 static M202.** The source
[CustomSkinActivity.pj](../../reference/source/com/mimikko/user/function/skin/CustomSkinActivity.java)
passes progress + 51 to DiyImageView's background shader. The original
[DiyImageView](../../reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView.java)
draws the charcoal shader over its bitmap background; the archived toolkit
color ID for skin_bg_shader_color is 0x7f060189, decoded jw (#ff191919).
[SkinProcessHelper](../../reference/source/def/SkinProcessHelper.java) likewise
draws the bitmap first and the shader second. Higher progress darkens a bright
pixel, rather than making the photo more opaque over white. The maintained
editable preview now paints the full confirmed frame and overlays the exact
source shader alpha, including the already-bounded fit area. This intentionally
does not change the existing readable native shell's light contrast policy.

The original presenter quantizes blur progress into radius 0–25.
[SkinManager.oh](../../reference/source/def/SkinManager.java) uses radius buckets
1–6 at full sampled dimensions, 7–12 at .8, 13–18 at .6, 19–21 at .4,
and 22–25 at .2. BlurUtil's archived bhx raster uses floored width/height
and filtered, uniform centered source scaling. The maintained processor
uses these buckets, preserving the same zero-radius object and the bounded
private 640-pixel source; degenerate scaled dimensions are clamped to one
pixel rather than allocating an invalid bitmap. The source bhx first attempts
the API-18+ RenderScript blur (bhz) and falls back to FastBlur (bhy).
The maintained CPU implementation recovers this fallback's separable triangular
weights, clamped edges, per-axis integer division by (radius+1)^2 and unchanged
source-raster alpha. The moving weighted and left/right sums are linear in
sampled pixels. No deprecated RenderScript invocation or claim of its device
Gaussian pixels is made.

On pinned parent 749589b the actual image probe failed both the full-opacity
bitmap-before-charcoal-shader assertion and the source radius-1 640×319
floor-raster assertion (actual 320×159). Forward tests execute actual
SettingsThemeImage against deterministic drawing signatures: exact draw order,
shader alpha/monotonic direction, fit and readable-shell preservation; ten
bucket boundaries, actual center transform, zero identity, immutable source,
and independent direct weighted convolution of impulse, step, checkerboard and
photo-like RGB/alpha patterns across every bucket and tiny dimensions. A
disposable uniform-box mutation with the corrected scale fails the radius-1
impulse kernel assertion, independently of the parent raster-size failure.
The connected pixel probe executes the actual panel requestBlur, drawPreview,
canApply, applyCustom, commit and worker methods with the real SettingsTheme
private record and actual image processor: stale radius callback rejection,
unchanged progress values on Apply, cold reopen, canceled replacement and
independent committed replacement. Its decoder and Canvas samples are
synthetic; existing camera/URI and compare-and-swap controls remain intact.
Skia interpolation, installed editor pixels, RenderScript comparison and
paired official 2.7.6 are NOT_RUN.

### Release a drag and zoom the display-aspect crop

[Verified, L3 static] The [skin presenter](../../reference/source/com/mimikko/user/function/skin/b.java#L162-L173)
passes the real display dimensions and aspect to the
[one-path crop overload](../../archived/decoded/smali_classes3/def/bec.smali#L20-L147).
It selects the same Durban gesture mode as the square request.
[GestureCropImageView](../../reference/source/com/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView.java#L65-L83)
lets the image follow the live drag before correcting its coverage on UP;
the [tap listener](../../reference/source/com/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView.java#L116-L121)
zooms about the tap over 200 ms. The [crop view](../../reference/source/com/mimikko/mimikkoui/photo_process/durban/view/CropImageView.java)
supplies the 500 ms return to coverage.

[Provisional] **Settings theme → choose a photo → frame it** now uses the
same gesture lifecycle as square crop, rather than clamping each drag
sample or jumping on double tap. The image follows the finger, settles
after release if needed, and retains its existing display-aspect frame.
Double tap eases into the next zoom step around the tapped source pixel.
A new gesture takes over the drawn frame; window loss or cancellation
retires old animation callbacks. Reduced motion immediately uses the
covered pose. Done accepts only a covered geometry for a temporary
preview; the separate theme Apply remains the sole publication step.
No chooser, UI layout, source access, output cap or storage changes.

[Host](../../tests/ci/test_square_crop_release.py) runs the actual M202
factory and gesture methods with a synthetic portrait image and clock.
The prior route clamped a held drag and jumped to full zoom; the recovered
path checks frame-by-frame return, tap anchoring, focus retirement, and
covered Done at the same output aspect and limit. Existing square-crop and
[theme owner tests](../../tests/ci/test_settings_theme.py) remain separate
controls. Installed Android gestures and paired official 2.7.6 are **NOT_RUN**.

#### Stop zooming at the display-aspect scale ceiling

[Verified, L3 static] [Durban's crop limits](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/view/CropImageView.smali#L121-L183)
take the minimum of all four frame-edge/image-edge ratios and cap scale
at ten times that minimum. The [tap scale step](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView.smali#L190)
uses one fifth of that multiplicative range. In crop geometry, the
maximum magnification corresponds to a minimum source span of the longer
image edge divided by ten times the shorter normalized frame edge.
The shorter edge is 1 for a square and less than 1 for a display rectangle.

[Provisional] Repeated double taps, inward pinches and the existing Zoom
In alternative no longer frame a smaller region than that rectangle allows. The tapped source pixel and
the existing coverage correction are unchanged. A narrow source or a
completed rotation can leave a covered frame already tighter than the
ceiling. The adjustment buttons keep that span for Move and Rotate unless
coverage requires tightening, leave Zoom In without a visual change, and
let each Zoom Out widen by just its requested amount. The square range,
640-pixel theme output cap,
private JPEG admission, temporary preview and explicit Apply are unchanged.
This restores the magnification limit, not Durban's exact per-event pinch
rejection or every wider-end/rotation case.

[Host](../../tests/ci/test_square_crop_release.py) opens M202 through the
maintained display-aspect factory with 300 × 500 and 500 × 300 synthetic
displays. On parent `0ea4906`, repeated taps reached a 100-pixel long crop
span in both orientations and a crossing pinch reached 150 pixels; the
same controls now stop at 166.67 pixels for a 1000 × 900 source. The probe
also checks the unchanged first tap step, covered Done/rounding, an
already-tight image, the Zoom In/Out alternatives and the existing square
100-pixel limit. Rotating and untwisting transposed 110 × 1000 fixtures
also exercises all four Move directions, both Rotate directions, and
the Zoom adjustments: the earlier implementation jumped from 110 to
166.67 pixels, while the corrected path holds at 110 for Move, Rotate
and Zoom In and widens to 122.09 on the first Zoom Out. Rotation still
tightens the wider crop when necessary to cover the frame. Installed
gesture delivery and paired official 2.7.6: **NOT_RUN**.

## Choose a theme photo from the album

[GalleryPickerUtils](../../reference/source/def/GalleryPickerUtils.java) and
[AlbumSingleWrapper.start](../../reference/source/def/AlbumSingleWrapper.java)
start M300 in its single-choice mode (count 1, result mode 2). In the
[L3 album fragment](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/b.java),
a grid check immediately completes the album in that mode. A preview has a
separate Finish. The [theme presenter](../../reference/source/com/mimikko/user/function/skin/b.java)
sends the selected item to the display-aspect crop, not to Apply.

The existing Android document picker may grant multiple candidates, but only
one can leave the app-owned secure album for crop. A grid check selects and
returns immediately. Tapping a thumbnail still opens preview and does not
select it. A single checked photo in preview can return through its explicit
Finish. Back from preview returns to the album; canceling the album follows
the same initial-versus-replacement branch as canceling Android’s chooser.
Crop and Apply remain separate. Photo Studio still uses its multiple-selection
album and additional review. No media scan, persistent URI grant or new
manifest capability is added.

[Verified, L3 static] The same `GalleryPickerUtils.a` used by the theme
presenter explicitly enables the single-still camera (`aqk().ep(true)`).
The local source sheet also offers **Take a photo** for initial and
replacement backgrounds. This reuses the existing bounded private camera
output, ignoring receipt URIs and thumbnails. The same live panel owns the
capture, its display-aspect crop and the separate **Apply** command.
Canceling an initial capture returns to the selector; a replacement cancel
preserves the current draft. A refused launch rebinds usable controls after
the sheet closes. Duplicate/foreign receipts and retired owners cannot
replace a draft. A delayed accepted receipt waits for the foreground owner;
interruption during decode retires it. The source sheet is a platform
adaptation, not the original album's exact visual UI. No background image
is applied on capture or crop alone. Installed camera/codec, actual Android
focus, layout and paired official 2.7.6 remain NOT_RUN. Album publication and theme decode
recheck the exact URI grant. Back, close or Activity pause retires the exact
reader synchronously, so queued work does not open the provider. If a read
already started, descriptor cancellation and stream closure are requested
off the UI thread; a provider may delay or ignore cancellation. Its result
cannot open crop after retirement. On returning from pause the previous
theme draft is still editable; choose a photo again to retry.

[Host checks](../../tests/ci/test_settings_theme.py) drive the actual editor
and theme store with recording chooser/album/decoder doubles. The [album
probe](../../tests/ci/test_photo_folder_preview.py) runs the grid callback
and exact grant-checked completion proof for single and multiple modes.
Installed picker results, Android touch/keyboard focus, media providers and
paired official 2.7.6 remain NOT_RUN.

## Evidence and remaining gaps

[verified, host only] The [P9 ownership probe](../../tests/ci/test_my_assistant_entry.py)
checks direct private routing, stale cards, focus, pager transitions, the
499/500 ms boundary, both handler failures and re-entry. Selector controls
cover both saved modes, disabled and retired cards, and both resource profiles.
A scoped API 35 compile used the actual P9 adapter, selector, theme panel,
extracted Settings entry and unrelated stand-ins. An isolated Groovy extraction
and AAPT2 link resolved zero ordinary and two Classic examples. This is not
an APK or device check. Compare the Home → Services → Custom skin → editor →
selector → Services stack, TalkBack, scaling, art and cold return on Android
and the paired official build. M46 launcher replay does not cover these.

[verified, host] The [composed Settings probe](../../tests/ci/test_settings_theme.py)
runs the candidate picker, Apply, owner checks and shell behavior against
synthetic images with Android UI doubles and the actual private theme store. It
checks canceled/denied picks, duplicate callbacks, commit, reset, stale handoff,
scope and no draft transfer on recreation. The reference palette and EN/ZH
resources are checked separately. Five JVM store tests and the existing
Photo/shelf/system-route checks passed. Scoped API 35 Java compilation covered
the actual DesktopTools, theme, Photo and shelf sources with unrelated app
signatures as stand-ins; isolated AAPT2 linked the EN/ZH strings. No APK build.

Injected host-only allocation failures escaped all three previous worker
boundaries. Now import keeps the live editor usable, preview falls back to the
last drawn blur and cannot apply an unseen effect, and the shell keeps its
previous or default paint. Only the current owner gets a recovery message.
The probe also checks retry, stale owner and no committed change on failed
import. It throws dummy errors instead of allocating large images.

[verified, host] The screen-crop delta exercises initial versus replacement
picker cancellation, dismissing and replacing a frame, a duplicate result,
dialog/encoding failure, Back during encoding and closing an active editor.
The probe uses the production geometry and selection transitions with UI and
codec doubles. [JVM geometry tests](../../app/src/test/java/com/android/launcher3/SquareCropTest.java)
cover non-square display ratios, pan limits and rotated source bounds while
retaining the existing square Photo contract. Scoped API 35 compilation
covered the theme and photo sources with generated resource identifiers,
DesktopTools and FileProvider stand-ins. This is not a device result.

Android, actual chooser/media permissions, layout and matched 2.7.6 behavior
are **NOT_RUN**. Compare the original two-card thumbnail art and theme selection,
image crop gesture/preview, alpha and blur appearance, palette selection
accessibility, Back, failure/rotation, active settings scope and cold reopen on
an explicitly authorized disposable target with synthetic pictures. The app-owned
shell is only part of the original skin scope. No account or live service contact.

### M202 palette, focus return and toolbar Apply

[CustomSkinActivity.ahA/v/onWindowFocusChanged](../../reference/source/com/mimikko/user/function/skin/CustomSkinActivity.java)
creates the palette from the ordered colors, outlines only the selected color,
and scrolls to its x coordinate on focus return, not on an ordinary tap.
[ThemeCircleView](../../reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView.java)
draws a 10 dp filled disc and a selected 12 dp ring with a 0.5 dp stroke.
The local editor retains 48 dp accessible targets instead of the donor's
30 dp cells; Android clamps the scroll at either end. No source art is copied.
The same activity binds its top action to aBO; M202 now keeps Apply in the
fixed toolbar, separate from either slider and from Back, and removes it on
return to the M203 selector. A photo, a chosen color and the current blur
preview are still required. Neither selection, focus return nor leaving the
editor applies an unconfirmed draft. No system, account or permission changes.

The focused host probe exercises paint geometry, selection, tap versus
window return, layout readiness, absent selection and stale/disabled input.
The fixed-toolbar placement and dispatch are checked against XML/source,
not measured on Android. Original screen composition, font scaling, RTL,
TalkBack and paired official 2.7.6 appearance/interaction remain NOT_RUN.

### Replacement picker cancellation during preview recovery

[verified, host] A saved image can start a blur worker before a replacement
picker opens. If the worker fails while the picker owns focus, the fallback
preview is re-rendered with controls disabled. The picker cancellation now
restores those controls for the current editor. Ordinary cancellation retains
the mounted controls and their current selection. Neither path applies the
draft; Apply still requires a matching visible preview. The full controller
and palette were exercised with deterministic executor, picker and decoder
doubles for a concurrent blur failure, an ordinary cancel, a missing handler,
and a retired replacement decode. Installed picker and Android focus are
NOT_RUN.

### Default display, Custom reuse and deliberate removal

[L3 static] [SelectedSkinPresenter.aCc](../../reference/source/com/mimikko/user/function/skin/d.java#L21-L35)
uses the local skin reset when signed out. [SkinLoadHelper.gz](../../reference/source/def/SkinLoadHelper.java#L45-L52)
selects the non-custom display, but [SkinProcessHelper.avg](../../reference/source/def/SkinProcessHelper.java#L130-L141)
passes the same color, alpha, blur and image locator through [the settings
write](../../reference/source/com/mimikko/common/b.java#L112-L125). The saved
mode and image are distinct: [CustomSkinPresenter.aBX/aBY](../../reference/source/com/mimikko/user/function/skin/b.java#L233-L274)
reloads the saved controls and image, requesting selection only if the picture
is absent or cannot load. This is evidence for the local guest path, not the
signed-in upload or sync path.

[Provisional] **Settings theme → Default → Custom** restores the existing
image and three values after a cold reopen. Default requires the maintained
local confirmation and paints only the stock shell; neither the Default
shell nor the selector decodes a retained image. An explicit Custom tap
previews the saved image in the existing secure editor without opening a
picker. The original picture and values become active again only on Apply.
A failed decode keeps the saved copy and permits replacement or return to the
selector, where removal remains available. Another Settings owner changing the
private record retires the stale editor, preview, dialog and callbacks. A
covered owner's return, a new Custom action and pending decode all revalidate
the owning record before showing private pixels. No earlier provider URI is
reopened. A committed Default, Remove or replacement retires the Settings
shell's old private backdrop and accent on the UI thread before the active
selector acknowledges the change. Other visible Settings shells observe the
same store revisions; they also clear obsolete paint before requesting new
pixels, and reject decoder results for a different revision. A pending or
failed write leaves still-current paint alone. Pause, view detachment and
close retire subscriptions and pending results; recreation reads the current
choice. Only the shell's own drawables and secure flag are restored, not
unrelated chrome or a preexisting secure policy.

**Remove saved custom theme** is a separate local privacy affordance, not a
historical row. Its own confirmation permanently removes the custom image
and its settings from the app's record and selects Default, whether Custom is
active or not. Cancel, Back, focus loss and stale callbacks cannot submit
either change. The exact earlier snapshot, including its mode, must still
match at commit; a failed or competing write does not show a successful
change. Removal replaces the private file with an empty Default record and
does not promise forensic erasure. It does not modify system wallpaper,
accounts, providers or backup categories.

Active and empty records retain their existing on-disk format. Dormant
mode uses a distinct checked marker in the same atomic private file. It
does not create a second private copy, use a source URI or enter desktop,
Settings or Android autobackup. Older builds do not understand the dormant
marker; the new reader continues to accept existing records without
rewriting them on load.

[Host callbacks](../../tests/ci/test_settings_theme.py) run the actual panel
and display methods with synthetic image/UI doubles and the actual filesystem
store. Checks cover cold reuse, explicit Apply, unrequested decode, undecodable and
structurally corrupt exact records, distinct and canceled removal, covered and
pending-decode owners after Remove/Replace, identified crash copies, unrelated
files and links, injected deletion failure and retry, existing formats, a
damaged mode marker and backup isolation. The full-shell host probe also
checks acknowledgement before its observer/decoder can run, two independently
visible shells, replacement, old decoder delivery before removal notification,
failed writes, attach/detach/recreation, teardown and unmodified base chrome.
Actual Android focus, compositor/rendering and paired official 2.7.6 remain
**NOT_RUN**.


## Committed skin across Mine, Personal info and Feedback

**PROVISIONAL #14/#15/#17/#33, local M213 → M203/M202 → M188/M207.**
The retained [BaseSkinActivity.aeq/a](../../reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity.java)
applies the committed Custom bitmap to the owned decor and passes palette
values to the derived page's o callback. In the [Mine fragment aeq](../../reference/source/com/mimikko/user/function/main/a.java#L487-L504)
the fixed character header is explicitly hidden for Custom. The
[UserInfoActivity.o](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java#L255-L265)
colors specific field icons rather than their editable values; c0 maps the
locally reachable launcher-name, gender, region, career, birthday and
introduction icons to gv, gx, h1, gu, gs and jj respectively. The
[FeedbackActivity.o](../../reference/source/com/mimikko/user/function/feedback/edit/FeedbackActivity.java#L66-L84)
colors section compound-drawable markers, the checked radio mark and the
commit control. These are L3 static observations; the [lineage](version-lineage.md#53-result-of-m2--smali-level-diff-of-l1-against-l3)
records Mine name/ID changes separately. No signed-in state, server
feedback acceptance or remote profile field is inferred.

The existing local Mine launches the same M203 selector. Explicit Custom
Apply continues to commit only the app-private M202 settings record. On
return, Mine's confirmed photo uses the shared readable backdrop instead
of the fixed header; the truthful local guest label uses dark readable
ink. The original local Mine header/card structure and exact previous
scroll background and ink return with Default. Personal info binds the
same committed color/background to the actual full-page dialog; only the
six existing field rows receive their exact hash-pinned original vectors
in the opt-in art profile. This does not add unavailable registration or
account-title fields. The ordinary build does not install substitute
icons. Feedback marks only its retained type/content/attachment headings
using the original simple m8 marker geometry, checked radio mark and local
commit control. The unchecked/disabled states, actual body text and
selected type remain unchanged. The local commit's ink retains contrast
against the chosen accent. There is still no remote submission.

[PrivatePageSkin](../../app/src/main/java/com/android/launcher3/PrivatePageSkin.java)
owns the exact attached, resumed and focused Activity or Dialog window
and uses the existing revision-fenced SettingsThemeSurface to decode
and retire asynchronously. Custom admission must confirm FLAG_SECURE
on that window before any private frame or accent is submitted; a failed
acquisition does not paint. Covered, paused, detached, closing and retired
windows invalidate their generation and unobserve. The publication itself
checks the real window focus even before its focus callback arrives. A
committed change/Default/Remove withdraws old paint before waiting for a
decode; secure protection is sticky once acquired, including while Default
is drawn and until window destruction. Profile dialogs own a different
window from Mine. These read-only bindings never publish image bytes or
source URIs, write a draft, mutate the user's profile or alter permissions.
The approved settings-store deletion and existing feedback/profile Save
and Discard owners remain unchanged.

[Verified, host] The real M203 panel/store + native product-skin replay
exercise Mine on Default → covered → explicit Custom Apply → same Mine,
profile dialog cover and retirement, replacement/new profile, stock
fallback, Feedback markers/checked state/local commit, Default and
deliberate Remove. Prior WIP reproduced a late private picture despite
lost native focus; focus and secure-refusal controls block it. Existing
local Mine route, editable draft/recreation and Feedback media/draft
controls pass independently; they do not treat synthetic views as
installed Android. Official AAPT2 scoped actual stock and pinned Classic
resource linking and Java source/target 8 compilation cover the changed
native classes with their generated R tables and checked support-compat
dependency. Full local Gradle, installed pixels, real-device focus/IME
timing, paired official 2.7.6 and signed-in behavior remain **NOT_RUN**.

### Assistant profile, settings and qualified chooser windows

**PROVISIONAL #11/#15/#33; M122/M123/M124/M126/M127 on Home and dedicated M128.**
The archived [BaseSkinActivity](../../reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity.java)
paints committed Custom on its own decor, then delivers its four color roles.
[MyServantActivity.o](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
sets seven ListItem icon colors, two section marks, the conditional upgrade icon/text
and exchange normal/pressed colors. The exact archived ax/h3 row mappings are
ud/f3 role, ue/dg outfit, uf/dh color, uk/l6 voice level, uj/gl language,
ul/l7 nickname and ui/eg settings. Original h3 style fk is 20dp, with default
color ge (#fff7657c). The debug-only existing private-art projection pins each
source vector; stock keeps its existing no-icon fallback. No substitute
art is introduced.

The maintained profile now colors those admitted row icons and section marks,
and applies the selected accent to its existing exchange pill, retaining its
native ripple and refusal semantics. The press-color interpolation of the
original StateButton remains provisional. The hidden upgrade indicator is not
invented; the separate Lv 1 label and read-only values remain unchanged. Existing
white information/data panels are kept as in archived ax. M123
[MyServantSettingActivity](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java),
M126 ServantNoticeSettingActivity, M124
[ServantChooseActivity](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java)
and M127
[AppearanceListActivity](../../reference/source/com/mimikko/servant/function/appearance/AppearanceListActivity.java)
inherit the committed page decor. M123's conditional original shake-slider
accent does not imply recoloring the candidate's existing native switches.
M124 declares an empty color callback; neither chooser selection marks nor
status controls are recolored without evidence. Lightweight rules/voice/color
dialogs remain unchanged.

Each exact full-screen dialog binds the existing PrivatePageSkin owner,
observes committed revisions while attached/focused, withdraws the private
paint on cover/detach and closes the lease at dismissal or route retirement.
Its own window must acquire sticky FLAG_SECURE before private pixels or
custom chrome are submitted; Home, M128's GL renderer, and unrelated dialogs
are not painted. This does not admit a role, change its checked outfit,
promote progression, or modify voice/renderer ownership. The same local
committed image can reappear on a fresh qualified profile/child owner.

The actual Assistant route's Android-signature harness reproduced the parent
failure "M122 did not bind committed skin to its exact dialog" on both-route
navigation. The forward route and chooser probes assert exact separate
window binding, disposition and existing role/checked/reading-position
controls. The real PrivatePageSkin/SettingsThemeSurface host scenario
exercises M203 Apply, original row icons/tints, parent cover, the four child
windows, late return after native focus loss, secure refusal and Default.
These are static archived-source and host observations, not installed Android
pixels, physical role playback, or paired official 2.7.6 acceptance (NOT_RUN).
