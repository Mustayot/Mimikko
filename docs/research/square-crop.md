# M304: square photo crop

**PROVISIONAL #14 / #31 / #33.** The original caller here comes from M213, not a generic filter or a freeform editor. The [local entry](../../app/src/main/java/com/android/launcher3/PhotoActivity.java) does not upload anything, set an avatar or represent a successful account update. Neither the original service nor a personal photo is needed. Android NOT_RUN.

## Source trace

- [L3 caller](../../archived/decoded/smali_classes2/com/mimikko/user/function/main/a$3.smali#L141): the [Mine page](../../archived/decoded/smali/com/mimikko/user/function/main/a.smali#L355) opens a picker. The first chosen image goes to `bec.a(Activity,String,String,IIII)` with **200, 200, 1, 1**. Do not infer an initial local selection or permission to call the remote continuation.
- [L3 request](../../archived/decoded/smali_classes3/def/bec.smali#L177) selects PNG, quality 100, gestures 3 and request 200. The [controller enable bit](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/Controller$a.smali#L125) is **false**. The [activity](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/DurbanActivity.smali#L534) hides the controller row even though the individual options are true. Do not apply the generic 500 × 500, source-aspect, JPEG/90 fallback to this request.
- [L3 gesture and frame setup](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/DurbanActivity.smali#L276): scale and rotation enabled, multiplier 10, fixed rectangular frame, two internal lines per axis. [Scale and centering](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/view/CropImageView.smali#L121) distinguish the initial covering scale from the minimum scale. [Double tap](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView.smali#L190) multiplies by the fifth root of the scale range. [Crop task](../../archived/decoded/smali_classes3/def/bdr.smali#L304) downsizes when necessary; a smaller image need not fill 200 pixels.
- [SDK checks](../../tests/ci/test_reference_resources.py): compare ei and ej hierarchy and qualifiers, ep/eq/er dim, frame and grid colors, g_ stroke and gc inset. Resources alone do not establish caller arguments or rendered pixels.
- [Material boundary](../development/third-party-material.md#before-reuse): the [upstream Durban project](https://github.com/yanzhenjie/Durban#license) describes an Apache-2.0 license. Exact provenance, version and changes in the bundled code were not established. The maintained implementation uses independently written geometry and platform drawing; no copied library code, resources, binary or new dependency.

## Candidate and replay

Select a local image in Photo studio, then **Square crop**. Move the image, pinch and twist around the midpoint, or double tap. The dedicated secure crop uses the original [ei.xml structure](../../archived/decoded/res/layout/ei.xml): a pink album toolbar above the charcoal crop viewport, with Back, crop title, and Done. The palette comes from `ek` and `eo`/`el`. Android text controls are a provisional accessibility presentation, not a claim of identical icons or system bars. The M213 caller disables the permanent controller row; a tap on the crop surface still opens the labeled accessible alternatives (zoom, quarter-turn and directional movement). Back or Cancel leaves the current preview alone; Done creates a new temporary square bitmap. The separate settings-theme crop still uses its previous adjustable dialog. Filters now use that accepted result as their base; Reset returns to the originally decoded preview. Save a separate PNG through the existing document picker. No new media permission, broad storage path, persistent grant or account write.

[Geometry](../../app/src/main/java/com/android/launcher3/SquareCrop.java): map the gesture anchor into source space before applying scale and rotation. Order each pair by contact ID, not the event's mutable pointer index. Rebase on ID changes, pointer departure, a third contact or cancellation. Bound all four inverse-projected corners, keeping coverage even on panoramas where a strict scale ceiling would expose blank corners. [Rendering](../../app/src/main/java/com/android/launcher3/SquareCropView.java) uses the same transform for the preview and the copy but never exports the grid. Unlike the historical two-stage resampling, the output is resampled once. The crop view corrects live drag bounds on release;
see [the square release contract](#square-drag-release-and-done). Compare interpolation, angle, edge pixels and gesture timing separately. Existing input caps and provider behavior still apply. On relayout within the retained Photo activity, the frame follows the new viewport while the same bitmap and selected source geometry remain. An unfinished touch stream or pending tap is canceled on relayout or a handled configuration update even at the same dimensions; the view waits for a fresh touch. A detached view also discards its pending input. The same-process relayout and fixed export geometry passed on Android doubles; actual rotation, multi-window, activity recreation and official runtime remain NOT_RUN.

- [Host tests](../../app/src/test/java/com/android/launcher3/SquareCropTest.java): all nine exact geometry tests passed after the toolbar change. The SDK 35 crop class and localized AAPT2 resources compile. The focused host route checks preserve Back/Done and keep the settings-theme controls separate. Cover centered dimensions, scale controls, quarter turns, pivot movement, swapped indices, identity changes, rebase and 10,000 deterministic projected corner checks including extreme aspect ratios. These do not measure Android's renderer.
- [Verified, temporary host doubles] Actual activity and view with an authored 600 × 400 four-color alpha pattern and Java2D-backed bitmap calls: read back a 200 × 200 PNG after a quarter turn, 133 × 133 after pan/pinch/twist, preserved alpha samples and unchanged source bytes. Also checked cancellation, allocation failure then retry, equal input/output URI rejection, denied write, subsequent filter, Reset, stationary and moving pointer swaps, replacement, third touch, cancel/redown and owner disposal. Reversing turn direction or removing equal-URI rejection failed. Not a platform codec or provider test.
- [NOT_RUN] Repeat on an isolated device: picker/camera cancellation and revocation, transparent edges, rotation/process loss, single-pointer adjustments, narrow screens, font scaling, TalkBack and keyboard focus, failed output and separate-document readback. Check that the original remains byte-identical. A failed provider may leave a partial new document. Recheck the actual authorized M213 path separately; no service requests here.

## JPEG orientation

[PROVISIONAL #14 / #33, L3] [TransformImageView](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/durban/view/TransformImageView.smali#L828) loads through [bds](../../archived/decoded/smali_classes3/def/bds.smali#L202) before editing. [bdt.np/nq](../../archived/decoded/smali_classes3/def/bdt.smali#L260) maps orientation to rotation and mirror. [Matrix.postScale](https://developer.android.com/reference/android/graphics/Matrix#postScale(float,float)) multiplies **after** rotation. Reversing these operations exchanges transpose and transverse.

| EXIF orientation | Clockwise degrees | Mirror output X | Six labeled source cells, row order |
| --- | ---: | --- | --- |
| 1 / absent | 0 | No | ABC / DEF |
| 2 | 0 | Yes | CBA / FED |
| 3 | 180 | No | FED / CBA |
| 4 | 180 | Yes | DEF / ABC |
| 5 | 90 | Yes | AD / BE / CF |
| 6 | 90 | No | DA / EB / FC |
| 7 | 270 | Yes | FC / EB / DA |
| 8 | 270 | No | CF / BE / AD |

[Candidate](../../app/src/main/java/com/android/launcher3/PhotoActivity.java) requests only the orientation value via the [platform EXIF reader](https://developer.android.com/reference/android/media/ExifInterface) on the exact bounded JPEG bytes already decoded. Apply [the transform](../../app/src/main/java/com/android/launcher3/PhotoOrientation.java) to the sampled bitmap before preview, crop, filters and Reset. Do not reopen the source or carry metadata into the separate PNG. Non-JPEG, unavailable or unrecognized metadata leaves the decoded pixels alone. Extending this to the local camera and document entry is a compatibility choice. Existing input caps remain. Unlike [bdt's allocation fallback](../../archived/decoded/smali_classes3/def/bdt.smali#L89), a failed bitmap allocation goes through the existing failure path, preserving the prior preview.

- [Host] [JVM checks](../../app/src/test/java/com/android/launcher3/PhotoOrientationTest.java) cover all eight cases and unknown values. Actual activity code against temporary recording APIs with a test-only APP1 reader and Java2D: one asymmetric generated JPEG, eight orientation variants plus missing, corrupt and unknown cases through both input paths. Verified row order after PNG readback, no copied EXIF, one picker open, canceled capture, crop cancel, filter/Reset and transparent PNG. Swapping matrix order or omitting orientation failed.
- [NOT_RUN] Android platform EXIF parsing, codecs, actual camera output, picker transcoding and original reference observations. Repeat with an isolated fixture set, including sampled phone images, malformed metadata and a picker that strips metadata. Check the displayed orientation and saved pixels, not just the tag.


## Square drag, release and Done

[Verified, L3 static] [GestureCropImageView](../../reference/source/com/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView.java)
cancels a prior correction on DOWN, allows the live transform, and requests
coverage when the finger lifts. [CropImageView](../../reference/source/com/mimikko/mimikkoui/photo_process/durban/view/CropImageView.java)
uses a default 500 ms correction and distinct [cubic position and scale curves](../../archived/decoded/smali_classes3/def/bdu.smali).
Its export cancels the animation and immediately covers the frame before
sampling pixels.

[Provisional] In Photo studio → Square crop, or the local guest avatar
crop from Mine, panning/pinching/twisting now previews the live gesture
without clamping every pointer step to the crop frame. A released pose that
does not cover the frame returns to a covered projection using the two
cubic curves. An already-covered pose keeps its current scale and position,
even after untwisting a narrow panorama. If translation alone can cover
the frame it nudges only as needed at the same scale; if the image is too
small it centers both axes before scaling. A new contact continues from
the last drawn frame and retires the old animation. Android's disabled-motion mode, canceled touch,
lost focus and viewport retirement settle immediately. Done samples only
the fully covered projection even during motion. The distinct M202
[display-aspect crop](settings-theme-recovery.md#release-a-drag-and-zoom-the-display-aspect-crop)
uses that same gesture behavior with its existing frame and confirmation.
No change to source files, photo access, output limits or the avatar
editor's explicit Save.

The native port keeps its existing corner-projection arithmetic, adds a
finite drag envelope, and does not claim the donor's exact intermediate
translation/scale, texture sampling, drawing or frame timing.
[Host callback checks](../../tests/ci/test_square_crop_release.py) distinguish
the old continuous clamp, correction, new-touch takeover, retired frames,
immediate covered Done, reduced motion, twist coverage, both centered and
off-center panorama untwist, and M202's separate display-aspect route. Android
gesture/animation frames, accessibility and paired official 2.7.6 are **NOT_RUN**.

## Double-tap to frame a square crop

[Verified, L3 static] [GestureCropImageView](../../reference/source/com/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView.java)
uses five steps in its scale ratio; its double-tap listener sends the
tap's pixel coordinates and a 200 ms interval to the [zoom
runnable](../../reference/source/com/mimikko/mimikkoui/photo_process/durban/view/CropImageView.java).
The runnable applies [`bdu.k` cubic-in/out](../../archived/decoded/smali_classes3/def/bdu.smali)
to displayed scale and then wraps the crop bounds. A new DOWN removes
both posted callbacks.

[Provisional] In the ordinary **Square crop** gesture surface, the tap's
source pixel remains anchored while zoom eases into the next step within
the retained scale range. An already tighter panorama is never zoomed
out to meet the scale floor. After the zoom, correction is requested
only if coverage needs it. A new contact, real drag or second pointer
takes over from the drawn crop during either stage. Below-slop motion
and the second-tap release do not disturb the zoom or restart the
already-running correction. **Done** stops motion and uses the latest
drawn, covered pose. Reduced motion immediately chooses the covered
target; cancellation, focus loss and viewport retirement ignore queued
frames. The maintained code applies its exact target on the final frame;
this is not a recording of the donor's frame scheduling. **M202**
uses the same anchored zoom without changing its display aspect, source
file, access, output limit or separate Apply.

[Host callbacks](../../tests/ci/test_square_crop_release.py) replay the
native double-tap listener and real touch/crop methods using a synthetic
recognizer and clock. Controls include tap anchoring; held drag, pinch
and release in the follow-on correction; margin coverage; cancellation;
tight panorama; and M202.
Installed Android gesture recognition, rendering, accessibility and
paired official 2.7.6 remain **NOT_RUN**.
