# Photo selection and editor return

**PROVISIONAL, #14; M300–M304.** Single-photo local journey. No gallery access
beyond the Android picker selection and no changes to the existing permissions.

## Source and implementation

[verified, L3 static] [AlbumActivity](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/AlbumActivity.java)
returns its selected list only on completion and returns cancellation separately.
[GalleryActivity](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity.java)
and [GalleryAlbumActivity](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity.java)
show the selection with an explicit Finish action and a Back cancellation path.
The caller's [M304 crop](square-crop.md) has its own result boundary; a crop
or filter must not overwrite the input.

[provisional] Desktop tools → Photo studio → Android Photo Picker, local
document chooser or private still capture → secure one-photo preview.
Use this photo explicitly installs the confirmed image in the existing
crop/filter editor. Back, cancellation, a rejected picker result, revoked
read access or an unavailable preview leave the previous edits intact.
Only the current preview can commit. The app runs no gallery scan, requests
no bulk or persistent grant and does not enumerate other album items.

In ordinary Android result delivery, a pending request accepts its matching
request code once. This is not a unique identity between separate launches of
the same picker. A single consistent data URI or a single matching clip URI is
accepted; conflicting or multiple results do not become editor input. The camera continues to accept only the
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

## Checks and limits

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
return from a provider after recreation. Original bucket browsing, paging,
video selection, native camera UI and appearance are not reproduced by this
bounded adaptation. Android and paired fidelity remain NOT_RUN.
