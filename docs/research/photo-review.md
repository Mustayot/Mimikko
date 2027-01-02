# M301: review selected photos before editing

[Partial #14](https://github.com/Mustayot/Mimikko/issues/14), M300–M302 → M301 → M304. The review stage is local. It is not the remote wallpaper gallery or a restore of every original album.

## Reference

[verified, L1 static] In the [pinned official 2.7.6 APK](classic-reference.md#reference-pins), with its whole-file digest verified, `classes2.dex` `com.mimikko.mimikkoui.photo_process.album.ui.GalleryActivity` accepts an ordered list and a starting position in `onCreate` (0x1a148c). It binds the pager to that position in `mQ` (0x1a13ac), then routes Finish (`aqX`, 0x1a1270) and Back (`aqY`, 0x1a1304) separately. Finish returns the filtered checked list and RESULT_OK; Back returns RESULT_CANCELED. The [L3 control flow](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity.smali#L339) retains the same split at lines 339–445 and the pager placement near line 587. These observations establish the selection/preview/confirmation structure, not the original pixels or the result of a running album.

## Local path

[provisional candidate] Photo studio keeps the Android photo picker and document picker rather than scanning storage. The Android picker limit and document-result cap are eight for this adaptation, not a recovered original constant. Both request local items; an external provider controls what it presents. The editor accepts only the result's explicitly selected external content URIs, deduplicated in order. An empty, oversized, mixed-invalid or inconsistent result fails without reading any item. Gallery rejects empty, cross-user and app-private authorities before any provider read, following the existing Feedback boundary. The candidate does not request broad storage access, persist a URI grant, enumerate albums, call a service, or log inputs.

[Review](../../app/src/main/java/com/android/launcher3/PhotoReviewDialog.java) stages the current bounded preview in a secure window. Horizontal swipes and Previous/Next move within the returned list. Confirm installs the displayed bitmap and selected source as the editor base. Cancel or Back leaves the prior original, crop/filter state and source unchanged. Invalid or revoked content cannot be used. A replaced page, dismissed dialog or destroyed activity cannot apply a late decode. The picker returns only one editable image even if several were staged; buttons, one-slot editing and the external album provider are adaptations to the maintained Photo studio. M304 crop, filters, the separate private camera review and Save copy retain the grouped [PhotoSession ownership](photo-journey-recovery.md#source-and-implementation). This includes the pending request kind and captured live copy snapshot. Recreation retains only the request code and any private capture basename, not gallery grants, URIs, decoded images or write snapshots.

[Gallery read cancellation](../../app/src/main/java/com/android/launcher3/PhotoReviewLoad.java) passes Android's CancellationSignal when opening a read-only descriptor and separately attempts to close any established stream. Both aborts run away from the UI. Decode and abort worker pools and queues are bounded, so a retired provider need not finish before a fresh page can start. A provider can ignore an abort; if the bounded workers remain occupied the next page can fail rather than retain an unbounded queue. A retired result cannot update a page or commit an edit.

## Inspecting the selected photo

[verified, L3 static] GalleryActivity installs the
[path pager](../../archived/decoded/smali_classes3/def/bcu.smali). Its
[page adapter](../../archived/decoded/smali_classes3/def/bct.smali)
attaches the original photo viewer. The
[attacher](../../reference/source/com/mimikko/mimikkoui/photo_process/album/widget/photoview/d.java)
fits the image centrally, constrains translation, and hands outward drags
to the pager. [Double tap](../../reference/source/com/mimikko/mimikkoui/photo_process/album/widget/photoview/b.java)
cycles through medium, maximum and minimum scale around the tap; the defaults
are 1.75, 3 and 1, with a 200 ms transition. This does not establish L1 timing.

[provisional] The [review image](../../app/src/main/java/com/android/launcher3/PhotoReviewImage.java)
supports those stops, pinch and bounded pan. An accessibility click cycles
about the center. Only unconsumed outward horizontal drag can change pages;
pinch, cancellation, and a normal pan cannot confirm a photo. The
[viewport](../../app/src/main/java/com/android/launcher3/PhotoReviewViewport.java)
uses a local release threshold in the separate final editor/attachment
inspection route; Album Preview delegates horizontal movement to Support
ViewPager instead (below). It resets on a new image or size. Zoom is display-only: Use still
chooses the full bounded preview, not its visible rectangle. Previous and
Next also work when an image cannot be read. The final editor confirmation does not prefetch adjacent photos.

[verified, L3 static] The same attacher’s inner fling runnable sets horizontal and vertical
scroll bounds from the cropped display rectangle and translates by each scroller update. It
skips the fling if both starting coordinates are already at their maxima; a fitting
axis uses a fixed coordinate and already counts as being at its limit.
[provisional] After a one-finger fling on a zoomed photo, M301 continues to pan only
inside that photo, retaining that same limit check. Edge drags that already turned
a page take precedence. A new touch,
image, size or detached viewer cancels the movement. No frame reads another photo,
changes selection, or saves the visible crop.

### Continue inspecting after a pinch

[Verified, L3 static] The [active-pointer detector](../../archived/decoded/smali_classes3/def/bdc.smali)
adopts the surviving pointer and its coordinates when the active one leaves.
The [attacher's drag callback](../../reference/source/com/mimikko/mimikkoui/photo_process/album/widget/photoview/d.java#L329-L346)
translates the image when the scale detector is no longer scaling.

[Provisional] In the maintained editor, pinch a granted photo, lift either finger,
and drag the remaining finger without touching down again. Its own last position
anchors bounded pan; neither that lift nor the eventual release can select, fling
or page to another photo. A fresh single-finger edge swipe can still change pages.
The host picker regression drives the actual view and dialog with synthetic
pointer samples for both lift indices, UP and CANCEL, and checks movement,
bounds, the unchanged editor and provider read order. The previous view froze
on the first remaining-finger move. Android detector delivery and paired 2.7.6
gesture/visual parity remain **NOT_RUN**.

### Finish a pinch that crosses the fitted scale

[Verified, L3 static] [PhotoViewAttacher.f](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/album/widget/photoview/d.smali#L1690)
tests the current scale before applying the pinch factor. From above fit,
one inward step can cross the fitted scale. Starting at fit or lower cannot
shrink the photo further. Its [touch terminal branch](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/album/widget/photoview/d.smali#L1952)
animates back to fit around the photo center on UP or CANCEL, not when only
one finger lifts. The default 200 ms interpolation belongs to the attacher.

[Provisional] In the maintained Photo review, zoom in and then pinch
inward across fit. The picture follows that last step, then returns
to fit over 200 ms when the gesture ends. It never starts paging, a pan
fling, or selection. A new touch may interrupt the rebound and starts at
fit; replacing or detaching the viewer retires the animation. The maintained
path retains its existing hard upper limit and a one-pixel defensive lower
bound for extreme samples; no new gesture is offered at the fit stop.
Provider, decode, selection, and Save are unchanged.

[Host] The [photo review probe](../../tests/ci/test_photo_review.py) drives
the actual view callbacks. A 1.5× preview pinched by 0.5× previously
stopped immediately at 1.0×. The candidate displays 0.75×, keeps it when one
finger lifts, then displays 0.875× on the middle rebound frame and returns
to fit. UP, CANCEL and a late frame after interruption do not turn a page
or add any provider read, pan fling or edit. Android gesture recognition,
animation frame timing, TalkBack and paired official 2.7.6 are NOT_RUN.

### Native album page journey

[Verified, L1 static structure / L3 static detail] The pinned GalleryActivity
mQ attaches a Support ViewPager adapter and sets its selected item; the
[L3 Java listener and bounded offscreen policy](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity.java)
synchronize the current check and toolbar ordinal on onPageSelected.
The folder preview uses its own [page adapter](../../archived/decoded/smali_classes3/def/bcr.smali).
The album-specific [attacher's drag callback](../../reference/source/com/mimikko/mimikkoui/photo_process/album/widget/photoview/d.java#L329-L346)
releases the parent intercept at a horizontal boundary, but not while scaling.
The original [FixViewPager](../../reference/source/com/mimikko/mimikkoui/photo_process/album/widget/photoview/FixViewPager.java)
guards invalid pointer indexes in interception.

[Provisional] Both maintained granted Album Preview entrances now mount
[PhotoAlbumPager](../../app/src/main/java/com/android/launcher3/PhotoAlbumPager.java)
over the existing secure full-window stage. Its Support28 adapter hosts
independent photo views, so a qualifying horizontal drag moves the native
page instead of replacing a single bitmap only after release. Native
selection, Previous/Next and accessibility paging share the same ordinal,
checkbox and Finish update. Pinch and consumed zoom-pan remain
photo-owned; an outward zoom edge rebases the native intercept sample so
already consumed motion cannot turn the page. A second finger after a pager
drag cancels it to its selected page. These safeguards are provisional,
not measured original touch thresholds.

The admitted current page receives read priority, followed by at most
one adjacent source on each side of that selected index. One admitted album read
is outstanding at a time in the existing bounded executor; a retired provider
may still be finishing an aborted read. This is a
deliberately narrower pre-mount limit than the original; page order and
membership remain immutable for the visit and never enumerate other
content. Off-range frames are cleared, cancelled reads cannot publish,
and each presentation checks current grants, including neighbours. A revocation
that cancels the admitted read refills the eligible queue immediately; an
interrupted neighbour cannot strand the other still-granted adjacent page
until selection changes.
Cover closes the owner and removes every frame; a focused return creates
a fresh pager at the remembered ordinal. Explicit Check, Back, and
the second Finish after a grant loss retain the current selection
transaction. The separate final Use this photo editor confirmation,
camera, crop and attachment review retain their single-image behavior.
No new grant, permission, media playback, or provider destination.

[Verified, host and scoped compile] The photo-review probe exercises actual
candidate adapter/read/gesture/selection callbacks with synthetic URI,
motion and pager contract doubles: distinct adjacent frames, offset
before release, selection on snap, CANCEL/second-finger and zoom-pan
ownership, rapid reversal, cover/reopen, revoked/stale adjacent frames,
and explicit Finish. The parent mounted only one photo view and failed
the native mount assertion. The pinned Support 28.0.0 AAR digest matches
the repository dependency verification metadata; an isolated JVM
witness executed the actual library target-selection arithmetic
(six cases) and OnPageChangeListener dispatch (1, 0, 1), and bytecode
inspection establishes MOVE scroll/selection separation. Android
window/event delivery, real provider/codec pixels, native gesture
physics and paired official 2.7.6 remain **NOT_RUN**.

## Verification

[verified, isolated] Linux and JDK 21. The [host probe](../../tests/ci/test_photo_review.py) compiles and drives PhotoActivity, the review dialog and result parsing with synthetic content and doubles. It covers both pickers, single and multiple results, invalid/duplicate/revoked sources, stale results and camera confirmation without replacing the prior edit on Back. It also checks the pending copy snapshot, duplicate and out-of-order returns, the equal-source guard and recreation without write authorization. Synthetic providers stop a blocked open from the cancellation signal and a blocked read from stream closure. The next valid selected page loads without a manual release. These controls establish the app's abort and ownership requests, not real provider interruption. Focused AAPT2 link and API 35 source compilation pass for the gallery, crop and camera slice with stand-ins for Launcher3/support plumbing. No new dependency, manifest entry or permission.

[verified, isolated] The host controls also drive the actual image callback and
dialog using motion, animation and detector doubles. The
[geometry probe](../../tests/analysis/PhotoReviewViewportProbe.java.in) checks
fit, tap stops, focal point, edge handoff, reversal, cancel, and 6,000 seeded
zoom/drag pairs. The review probe also injects a recognized fling and drives a deterministic two-frame
scroller through the actual picker and image callbacks. It checks both axes, clamped bounds,
new-touch cancellation, no momentum after pinch or page handoff, and the original
maximum-coordinate guard against an injected inward velocity, with an off-corner
positive control. Neither probe
measures Android touch recognition, device friction, or frame timing.

[unverified] Android install, actual system picker/provider, image decoding, original L1 behavior, visual comparison and TalkBack NOT_RUN. On a disposable device choose multiple synthetic photos, move to the later page, return without confirming, confirm a different image and run the existing crop/copy path. Verify preserved prior state, source pixels, rapid navigation, permission loss, enlarged text and rotate or recreate. Classic replay does not cover this route.
