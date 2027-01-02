# Photo selection and editor return

**PROVISIONAL, #14; M300–M304.** Local album, ordered review and single-photo editor. No gallery access outside
explicit Android picker grants and no change to existing permissions.

## Source and implementation

[verified, L3 static] [AlbumActivity](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity.java)
returns its selected list only on completion and returns cancellation separately.
[GalleryActivity](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity.java)
and [GalleryAlbumActivity](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity.java)
show the selection with an explicit Finish action and a Back cancellation path.
The caller's [M304 crop](square-crop.md) has its own result boundary; a crop
or filter must not overwrite the input.

[provisional] Desktop tools → Photo studio → Android Photo Picker or local
document chooser → in-app Album → ordered preview → Use this photo → existing
crop/filter editor. The donor [main album](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity.java)
uses a folder view and a separate completion callback. Its [album fragment](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/b.java)
receives a grid span count from the caller. This recovery keeps an initially
empty selection, folder chooser, media grid (provisionally three columns),
selection order badges and explicit Finish. Switching folders leaves the selection intact. Back
from preview returns to the same selection; Back from Album leaves edits intact.
The camera continues through its existing one-photo private-capture review.

Only the existing bounded picker-result list is a source; no folder, library,
child, or document-tree query runs. The app reads each explicitly granted item's
display name and tries MediaStore's stable image bucket ID/label on exact
MediaStore item URIs, including API 27/28. Providers that omit album metadata
fall back to an all-granted photos view, never an invented device folder. Empty,
undecodable or revoked results cannot stage an editor input. If a selected grant
is lost before album Finish, the remaining items need a new confirmation. A
revocation within the preview likewise prevents committing a decoded bitmap.
Album publication and foreground/folder re-entry recheck item grants; revoked
cards, display names, and empty folder groups are retired. Focus loss clears the
album surface and an active folder overlay is closed before it can show stale
metadata. Closing the album cancels its optional item-metadata query off the UI
thread. No temporary image, thumbnail, URI, folder label or selection is persisted.

In ordinary result delivery, the pending request accepts its request code once.
This is not a unique identity between separate launches of the same picker. A
consistent data URI or a bounded ordered clip list is accepted; conflicting or
non-external results do not become album input. The camera continues to accept only the
previously allocated private capture file. System and camera results are
decoded under the existing byte and dimension limits outside the UI thread.

Crop changes the confirmed base, filters change its displayed copy and Reset
returns to the confirmed original. Saving a PNG uses the particular edited
bitmap captured when the user opened the destination chooser. It cannot
overwrite the same input URI. A return with a different request code, or a
return after the pending result has already been consumed, does not write. Do not persist an image, URI or write snapshot for process
recreation. A recreated owner can recognize the pending request, but a
copy without the original in-memory bitmap writes nothing. The document
provider may already have left an empty destination. To make a copy, reopen
the photo, repeat any desired edit and explicitly start a new export. The app
does not resume the old write or discard its destination automatically.

### Browse a visible folder from its thumbnail

[L3 static] [AlbumFragment.a(Bundle, View, int)](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/b.java)
opens the active folder's item list and starts at the tapped index. It passes
the same checked selection used by the separate Preview button. The candidate
now has two native controls per readable card: the thumbnail/title opens its
folder at that image, and the corner mark selects/deselects without opening it.
The preview does not select the clicked image. Its own check and Finish use
the same live ordered selection; Back preserves edits and returns to the same
album. The footer's selected-only Preview still starts at the first selected item.

Only readable cards from the exact current filter and explicitly granted
picker sources enter a fixed preview window. A retired or different-folder
tile cannot open it; if the tapped grant is revoked, it does not open another
image in its place. A later revocation retires that image's selection and
requires a fresh Finish. This includes a checked item from another folder which
a queued thumbnail callback retires while the parent album is hidden. A
manual uncheck does not count as a revocation. The secure window, prior editor, photo permissions,
bounded read mechanics, and final **Use this photo** boundary are unchanged.
No broad storage scan or new grant is requested.

The [folder host checks](../../tests/ci/test_photo_folder_preview.py) compile
the actual album item callbacks and selection over disposable host doubles.
The [reader replay](../../tests/analysis/PhotoReviewProbe.java.in) checks exact
start, checked edits, Back and no editor write. Android touch, native
provider/permissions, layout, TalkBack and paired official are NOT_RUN.

### Selected-only preview before Finish

In the L3 [Album fragment `b.bQ` and result handler](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/b.java), Preview (count) opens request 100 with selected files as fixed page inputs and the same ordered live selection. [AlbumPreviewFragment `d.aqM/aqS`](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/d.java) checks the current page, updates the count, and leaves the revised selection with the album on Back. Its Finish returns success to the album's own completion branch.

The maintained album now provides **Preview (count)** alongside **Finish (count)**. Preview starts at the first selected photo and permits paging and checking/unchecking from that fixed group. Rechecking appends to the album's order; Back keeps the edits without choosing anything for the editor. Finish follows the same album completion boundary as the original. For the maintained single-image editor this advances to the existing **Use this photo** confirmation, never replacing the editor on its own. Both dialogs are secure. Preview rejects an unfocused or retired window, clears pixels and pending decode on focus loss, and checks exact grants again when finishing. Unchecking the last photo leaves Finish available. Pressing it returns to the same album with a choose-at-least-one message and does not change the editor. This is separate from losing a grant: the remaining selected photos then require another explicit Finish. The work adds no media permission, gallery scan, persisted URI, camera or video change.

### Ordinary full-window Album preview

[L3 static] [AlbumPreviewFragment](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/d.java)
mounts [cd](../../archived/decoded/res/layout/cd.xml), a dark full-window image
pager with upper toolbar and a lower check/unavailable layer. Page selection
publishes the ordinal and current item's check value and availability; the
separate [Finish action](../../archived/decoded/res/menu/c.xml) shows checked
count versus limit. When a check exceeds the limit, the fragment rejects it,
keeps the previous check order and shows local feedback. The [page-change listener](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/album/ui/d$2.smali)
uses the current AlbumFile’s enabled state; [the pager adapter](../../archived/decoded/smali_classes3/def/bcr.smali)
loads the displayed image separately. The maintained checkbox therefore works
while a granted photo’s full-size read is pending. A failed read disables that
page's checkbox; a late tap cannot toggle a different page. The final editor
confirmation still needs a decoded bitmap. These are host checks, not a paired
official Android observation.

[Provisional] Both a folder thumbnail and the checked-only Preview now open
this secure full-window stage instead of sharing the small final confirmation.
The toolbar keeps Back, photo ordinal and Finish above the photo; the lower
overlay keeps the current photo's check, loading/unavailable status and native
Previous/Next alternatives. Back returns with the same live checks, but cannot
confirm the group. Finish uses the existing album grant/reconfirmation boundary.
A denied check in the single-photo theme album leaves the original choice
alone and reports the limit. Covered or detached controls do not act;
focus loss clears the staged pixels and check presentation without changing
the album. The status overlay and translucent toolbar improve contrast and
the step buttons preserve accessibility alongside the native pager. See the
[connected native page journey](photo-review.md#native-album-page-journey) for
current-first, bounded neighbouring reads and the focus/permission boundary. The final **Use this photo** dialog,
camera, picker and any actual editor/crop remain separate.

The stage is direct match-parent content in a nonfloating Dialog, not the
custom panel of an AlertDialog. [AOSP's Material AlertDialog layout](https://android.googlesource.com/platform/frameworks/base/+/refs/heads/main/core/res/res/layout/alert_dialog_material.xml)
wraps its custom panel; [its measurement code](https://android.googlesource.com/platform/frameworks/base/+/refs/heads/main/core/java/com/android/internal/widget/AlertDialogLayout.java)
can pass down AT_MOST, so expanding only the Window can leave the two bars
overlapping around a missing or tiny drawable. The host replays the
production mount against those two sizing paths, with loading, unavailable,
tiny and ordinary drawable sizes and both bars aligned to the usable window.
This is not an Android layout measurement.

Host layout and transaction controls exercise both entrances, exact page and
count, Back, same-window Finish, current and hidden grant loss, and the
single-choice rejection. Destination grants, Android drawing/focus/back,
TalkBack and paired official 2.7.6 are **NOT_RUN**.

## Checks and limits

The selected-preview checkpoint passed six focused host groups, including 18,015 existing fit/zoom/paging checks and actual preview code over synthetic URI/drawable/window doubles. The new probe verifies fixed ordered pages, live checkbox edits, focus retirement, return without applying a photo, and a second explicit Finish after permission revocation. Device interaction and official visual pairing remain NOT_RUN.

[verified, host] The current album selection and PhotoReview host probes check
selection order independent of album presentation, duplicate/foreign exclusion, explicit
reconfirmation after a revoked entry, editor preservation, Back from preview,
and denial when a loaded but not yet accepted preview loses its grant. Actual
API 35 scoped Java compile and AAPT2 resource linkage passed without assembling
an APK. These controls do not measure Android provider or visual behavior.

[verified, host] [Exact Photo Activity methods](../../tests/ci/test_photo_session.py)
with picker, dialog and resolver doubles passed 18 journey controls. Three
negative mutations detect implicit selection approval, consuming a wrong
request and writing to the same input URI. The original non-exported portrait
session and narrow camera provider controls also passed.

[verified, scoped compile] API 35 Java for Photo Activity, selection, camera and
crop passed with the official pinned SDK and four locked support/test inputs.
The external-URI check was compiled from the maintained method with the
app provider IDs. AAPT2 linked the 19 referenced localized strings and array;
17 selected JUnit tests passed. No new application APK was assembled.

[unverified] Compare an authorized clean Android and official 2.7.6 separately:
pick and preview, cancel an edit, confirm a different photo, crop and reset,
save a copy and check original bytes, cancel a capture, revoke a grant, and
return from a provider after recreation. Browsing the ungranted library, video selection and native camera UI are not
implemented by this bounded restore. Original layout/timing, Android permission
and rendered/paired fidelity remain NOT_RUN.
