# M301: review selected photos before editing

[Partial #14](https://github.com/Mustayot/Mimikko/issues/14), M300–M302 → M301 → M304. The review stage is local. It is not the remote wallpaper gallery or a restore of every original album.

## Reference

[verified, L1 static] In the [pinned official 2.7.6 APK](classic-reference.md#reference-pins), with its whole-file digest verified, `classes2.dex` `com.mimikko.mimikkoui.photo_process.album.ui.GalleryActivity` accepts an ordered list and a starting position in `onCreate` (0x1a148c). It binds the pager to that position in `mQ` (0x1a13ac), then routes Finish (`aqX`, 0x1a1270) and Back (`aqY`, 0x1a1304) separately. Finish returns the filtered checked list and RESULT_OK; Back returns RESULT_CANCELED. The [L3 control flow](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/photo_process/album/ui/GalleryActivity.smali#L339) retains the same split at lines 339–445 and the pager placement near line 587. These observations establish the selection/preview/confirmation structure, not the original pixels or the result of a running album.

## Local path

[provisional candidate] Photo studio keeps the Android photo picker and document picker rather than scanning storage. The Android picker limit and document-result cap are eight for this adaptation, not a recovered original constant. Both request local items; an external provider controls what it presents. The editor accepts only the result's explicitly selected external content URIs, deduplicated in order. An empty, oversized, mixed-invalid or inconsistent result fails without reading any item. The candidate does not request broad storage access, persist a URI grant, enumerate albums, call a service, or log inputs.

[Review](../../app/src/main/java/com/android/launcher3/PhotoReviewDialog.java) stages the current bounded preview in a secure window. Previous/Next move within the returned list. Confirm installs the displayed bitmap and selected source as the editor base. Cancel or Back leaves the prior original, crop/filter state and source unchanged. Invalid or revoked content cannot be used. A replaced page, dismissed dialog or destroyed activity cannot apply a late decode. The picker returns only one editable image even if several were staged; buttons, one-slot editing and the external album provider are adaptations to the maintained Photo studio. M304 crop, filters, camera and explicit Save copy retain their existing paths. Ephemeral review state is discarded on activity destruction. Only the outstanding picker-request flag is retained for a platform-delivered result on recreation.

## Verification

[verified, isolated] Linux and JDK 21. The [host probe](../../tests/ci/test_photo_review.py) compiles and drives PhotoActivity, the review dialog and result parsing with synthetic content and doubles. It covers both pickers; single and multiple results; invalid, duplicate and revoked inputs; new and prior editor state; real-worker delayed completion after navigation and Cancel; confirmation and return; recreation/disposal; and the equal-source Save copy guard. Focused AAPT2 link of the two new locale resources and API 35 Java compile of the photo, crop and camera slice passed with stand-ins for Launcher3/support plumbing. No new dependency, manifest entry or permission.

[unverified] Android install, actual system picker/provider, image decoding, original L1 behavior, visual comparison and TalkBack NOT_RUN. On a disposable device choose multiple synthetic photos, move to the later page, return without confirming, confirm a different image and run the existing crop/copy path. Verify preserved prior state, source pixels, rapid navigation, permission loss, enlarged text and rotate or recreate. Classic replay does not cover this route.
