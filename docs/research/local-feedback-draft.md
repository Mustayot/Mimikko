# Offline feedback draft

**PROVISIONAL #17/#33, M213 → M207 and a local M211-style preview.**
The original endpoint and history are not used. No login, submission,
video playback, contacts, device model, shared cache, photo export or network calls. Only
text, a type and a module are retained in the private draft.

## Source and verification

- [Original Mine](../../reference/source/com/mimikko/user/function/main/a.java#L120-L133)
  includes Feedback in its card order and routes to /user/feedback. The [Help
  toolbar](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity.java#L150-L163)
  also routes there. M154–M157 depends on original data and web content; this
  slice connects the real local Mine entry and does not invent a Help corpus.
- [M207 FeedbackActivity](../../reference/source/com/mimikko/user/function/feedback/edit/FeedbackActivity.java#L123-L145)
  initializes Bug, then chooses among Bug, Suggestion and Thoughts. Thoughts
  hides the module area. [The text watcher](../../reference/source/com/mimikko/user/function/feedback/edit/FeedbackActivity.java#L427-L435)
  counts UTF-16 units up to 500.
  [The presenter](../../reference/source/com/mimikko/user/function/feedback/edit/d.java#L51-L90)
  defines the ordered 18-module list. Its [attachment branch](../../reference/source/com/mimikko/user/function/feedback/edit/d.java#L94-L153)
  budgets six cells including the add footer. The [M207 picker call](../../archived/decoded/smali_classes2/com/mimikko/user/function/feedback/edit/d.smali)
  passes `6 - list.size()` to [`bbh.mx`](../../archived/decoded/smali_classes3/def/bbh.smali),
  which stores the remaining selection count. It returns an array. The
  maintained branch accepts mixed photos and video posters in one visit, up to five
  attachments in total. It does not restore the original media scan, playback, retries or upload.
  [On destruction](../../reference/source/com/mimikko/user/function/feedback/edit/FeedbackActivity.java#L355-L369),
  M207 passes the unfinished form to the [presenter's local writer](../../reference/source/com/mimikko/user/function/feedback/edit/d.java#L240-L257).
  The presenter keeps the unsent draft and [reads it on the next open](../../reference/source/com/mimikko/user/function/feedback/edit/d.java#L71-L79).
  This supports draft recovery, not the old submission, contact fields or receipt history.
- The [M207 form](../../archived/decoded/res/layout/aj.xml) specifies three
  columns. [Attachment](../../archived/decoded/res/layout/fv.xml) and
  [footer](../../archived/decoded/res/layout/fw.xml) frames are 96 dp with
  8 dp margins. Presenter `q` toggles delete state across the list and
  `r` removes the chosen item. The local equivalent drops only a temporary
  in-memory image and never a file.
- [M211 PhotoBrowserActivity](../../reference/source/com/mimikko/user/function/feedback/PhotoBrowserActivity.java)
  enables zoom and finishes on an outside tap or single fling. Its
  [fling listener](../../archived/decoded/smali/com/github/chrisbanes/photoview/j$1.smali)
  gates on minimum scale and pointer count, and the
  [tap listener](../../archived/decoded/smali/com/github/chrisbanes/photoview/j$2.smali)
  checks the transformed photo bounds. The local M207 → M211-style viewer
  is an offline adaptation, **not** a claim that a tap on an unfinished
  local attachment opened that original remote route.
- AAPT2 2.19-12782657 checked both [pinned package
  digests](classic-reference.md#reference-pins). Ordered typed XML matched
  across L1 and L3 for aj (draft), b4 (browser), fv/fw (attachment/delete and add
  footer). The seven selected Chinese entries (si/a88/a89/a8_/a8a/a8b/a8d)
  matched. This does not establish original reachability without an account.
  The original contact/order prompts aren't reused.

## Local path and boundary

Open **Mine → Feedback**. The activity is private and screen-secure. The native
form retains the original type order, count and module choices; Feedback has
no session dependency. Keeping
the draft or leaving via Back performs an exact private commit. A supplementary
character uses two units without being split at the limit.

### Reading and keeping the form

The pinned L1/L3-matched [M207 layout](../../archived/decoded/res/layout/aj.xml)
gives the three choices one weighted row and puts its commit control below
the form scroller. The original [module callback](../../reference/source/com/mimikko/user/function/feedback/edit/FeedbackActivity.java)
uses the tapped row immediately and dismisses the picker. The form requests
a fixed toolbar with Back via the original base activity.

[PROVISIONAL] From Mine or Help, Back/title and the local Keep action stay
outside the scroll. Bug, Suggestion and Thoughts share one row when their
native labels fit; a narrow window or larger text stacks the same controls
without resetting the selection. A valid module tap sets the form's value
and closes the native dialog. Cancel, replacing the dialog and covered or
retired callbacks leave the draft unchanged. This is not a submission: the
existing Keep or lifecycle boundary still controls private persistence.
Thoughts still hides the module row. Delete, attachment limits, secure
windows and offline disclosure are unchanged.

Host layout, chooser ownership and private draft controls passed. Installed
layout with native fonts and IME, actual window dispatch and paired 2.7.6
are **NOT_RUN**. The missing original submission/history remain missing.

### Recovering a draft after leaving the screen

[Provisional] Type in Feedback from Mine or Help, switch apps, then reopen
Feedback from a fresh launcher task. The regular stopped-screen callback
checkpoints the same text, type and chosen module before Android may reclaim
the Activity. This can also happen while the system document picker covers
the form. The app reads the committed private draft on a fresh open or
recreation, not text carried in an Activity instance-state bundle. This is
a maintained lifecycle adaptation of the donor's destruction/write boundary,
not an observed exact callback match. An untouched blank visit does not write,
and attachments still exist only during the current visit.

An acknowledged checkpoint advances that visit's exact revision. A competing
write or explicit Discard retires older snapshots, even if the text later
returns to the same value or to empty. Discard does not leave text behind
and is never followed by an implicit save from that visit, even on failure.
A failed write attempts rollback. The prior confirmed draft remains the
fallback; if the same Activity returns, it reports a failed or uncertain
checkpoint and allows leaving without overwriting the current draft. An
uncertain rollback suppresses further automatic saves from that visit.
A force-stop or kill before Android runs the stopped callback is not promised
to preserve edits.

[Host](../../tests/ci/test_feedback_draft.py) runs the actual sampled
Activity callbacks and private-store implementation against simulated Android
lifecycle/preferences. It checks fresh reopen, no instance-state text,
unchanged stops, Keep, Discard, an older owner after a change back to empty,
write failure, and rollback uncertainty. [JVM storage checks](../../app/src/test/java/com/android/launcher3/FeedbackDraftTest.java)
also cover an intervening change back to identical text. Installed task
recreation, actual disk-failure timing and paired official 2.7.6 are **NOT_RUN**.

### Reviewing a long draft

[L3 static] [Layout aj](../../archived/decoded/res/layout/aj.xml) uses a
140 dp multiline field within a separate scrolling form.
[FeedbackActivity.b and a(EditText)](../../reference/source/com/mimikko/user/function/feedback/edit/FeedbackActivity.java)
give touch ownership to the overflowing field without replacing native
text gestures.

[Provisional] Long drafts scroll within the same bounded field, while
scrolling elsewhere still moves the form and a short draft does not
block it. The focused field's native text selection and scrolling keep
a gesture until it ends. Up, cancel, losing focus and leaving the
screen release the original parent. Attachment controls, count,
draft storage and explicit Keep/Discard are unchanged.

[Host callbacks](../../tests/ci/test_feedback_text_scroll.py) pair the
donor height with the maintained field and replay native callback
ownership with synthetic scroll ranges. Actual Android scroll
physics, IME, selection handles, TalkBack and paired 2.7.6 are
**NOT_RUN**.

### Attachments

[Verified, L3 static] The mixed AlbumFragment
[camera tile and popup](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/b.java#L99-L161)
open image or video capture only after an explicit choice and within its
remaining limit. A valid enabled capture is checked and appended to the
existing selected list (cFY), while
[e](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/b.java#L452-L473)
inserts it at the beginning of the current/all album rows, after the camera
tile. Choice 1 does not complete on capture. Ordinary check/uncheck,
Preview and Finish operate on the same selected list (cFZ, bQ, aqR).

[Provisional] **Add photos or videos** now opens one
[secure granted-only Album grid](../../app/src/main/java/com/android/launcher3/FeedbackAlbumDialog.java).
Its [visit state](../../app/src/main/java/com/android/launcher3/FeedbackAlbumVisit.java)
accumulates explicitly chosen documents and camera image/video posters
before any draft attachment is committed. The checked limit is five **including already committed attachments**.
As in AlbumFragment.cFV/cFZ, unchecking frees a selection slot while the tile remains available.
Grid and pager operate on the same checked order: a full-set recheck is refused in place.
Sources accept the entire offered group or nothing, within both available bounds.
The local explicit-source adaptation also caps retained poster **inventory** at seven
across committed attachments and this visit (five original selection slots plus two
extra poster slots). With four committed, one can be checked and three staged tiles
can be retained. A full inventory tells the user to Remove a tile; it never silently
evicts or rereads a neighbor. Inspecting or checking an already retained tile needs no inventory slot.
Seven 768×768 edges represent at most 4,128,768 retained pixels (15.75 MiB at
4 bytes/pixel, 31.5 MiB at 8). These are pixel-storage figures, not a process-heap
cap: codec temporaries, stride, views and queued draws are not included. Documents append in
the chooser receipt's order (not assumed tap order); a newly captured
image/poster appears directly after the camera tile, and its checked order
appends after earlier selections. A native camera popup offers the two
original source branches. No collection enumeration, gallery-wide access,
or persistent URI grant is needed.

When more than one slot remains, the document chooser accepts a group;
the last slot uses the single-document path. Count is validated against
the exact launch's capacity. Oversized, contradictory, non-content,
same-app, cross-user, malformed and staged/committed duplicate receipts
open no files. Redundant leading direct data matching the first ClipData
item is not a duplicate. A failed or canceled source returns to the same
staged visit, retaining earlier valid frames and choices. The permitted
private camera output continues to be revoked/deleted by its capture
owner; only the in-memory still or video poster and duration survive.

The actual read runs only for the exact focused, resumed Album visit using the
[bounded still decoder](../../app/src/main/java/com/android/launcher3/PhotoActivity.java),
read-only descriptors, cancellation, and a 768 px preview cap. For videos the API 27+ retriever checks an explicit local descriptor range and video
track, reads duration and requests one bounded sync-frame poster; an unavailable or
unknown-length descriptor cannot be used as a URL or playback fallback. An unreadable
item rejects the whole offer. No decoder is started for an unrelated MIME type.

The [L3 gallery](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity.java#L39-L57)
initially checks every offered page. Its native ViewPager selected callback
updates the exact checkbox, ordinal and type-2 video duration; the
[checkbox listener](../../reference/source/com/mimikko/mimikkoui/photo_process/album/ui/GalleryAlbumActivity.java#L103-L127)
only changes that item's membership and the count. The
[preview adapter](../../archived/decoded/smali_classes3/def/bcr.smali) loads
an ImageView poster, not a playback session.

[Provisional] The [maintained mixed review](../../app/src/main/java/com/android/launcher3/FeedbackMediaReview.java)
now mounts the full-window native Support28 pager for this same prechecked
offer. Independent retained page views display only already-admitted
bounded stills and video posters. GalleryAlbumActivity.aqV retains one
page on each side by default, two for exactly three entries and three
for larger offers. Matching that native offscreen limit keeps a zoomed
photo's transform across ordinary page returns within the donor radius;
outside it the view retires. All decoded frames remain bounded by the
same seven-poster inventory, including committed items, with at most five selected; there is no second provider read or
permission request. The [shared photo gesture owner](../../app/src/main/java/com/android/launcher3/PhotoReviewPager.java)
retains fit/zoom inspection, gives a qualifying horizontal edge drag to
the native pager before release and cancels a paging gesture that gains
a second finger. The same selected callback drives the step controls and
accessibility navigation. Check/uncheck updates membership and Finish's
count without republishing the image or losing the current zoom/pan.
The duration format follows bcv.cy (optional hours, two-digit
minutes/seconds), and only the video poster shows it.

Cover retires every mounted image and page/control callback. Focused return
creates a fresh pager at the retained ordinal and checked state. If any
offered item's grant is lost, the whole review refuses: clear frames
before a draw, disable actions, and dismiss safely after native traversal.
A queued old checkbox, Back or Finish cannot act on a newer page or
owner. A tile opens its exact staged page and the Preview button opens the checked
sequence. Native preview check edits update the same Album visit; Back
from preview returns to its grid without appending anything. A grant lost
even outside the currently previewed subset refuses the whole staged
visit. Back from the Album discards every staged frame. Only explicit
Finish from the grid or its preview appends the exact checked ordered
subset to the existing draft transaction; all items unchecked commits
nothing. The draft does not change on Back, grant refusal or canceled
source; local camera identity and the
separate committed M211 still/poster inspection are unchanged. No video
playback, storage access, attachment persistence, or transmission was added.

[Verified, host] Mixed review tests now exercise the actual maintained
image viewport, pager gate, dialog/adapter and selection controls together
using synthetic stills/posters and a native-pager callback contract double.
The parent failed the zoom-retention assertion after unchecking. Forward
checks include moving adjacent pages before release, canceled drag/pinch,
video-only metadata, stale checkbox/Finish/Back, cover and revocation,
and exactly one explicit chosen-subset receipt. The separate codec probe
continues to test bounded poster read/cancel and copy-only capture
admission. Real Android event delivery, codec, installed and paired
official 2.7.6 remain **NOT_RUN**.

Expected local document/camera activity cover retains only that exact
Album visit in memory, with no visible staged frames. Receipt before
resume waits for the focused unlocked owner. An unrelated pause cancels
the outstanding read and retires the unpublished visit even if its
delivery callback is queued; rotation and destruction always retire it.
A brief focus cover clears mounted thumbnails/posters and does not permit
stale controls or decoder publication. No staged media is restored across
process or Activity recreation. Rejected or
replaced raw decode buffers and unadmitted previews are explicitly recycled.
An admitted bitmap, shared thumbnail or visible preview is not recycled by
the decoder, even on late callback or removal. An old picker result cannot
enter a new visit or a recreated screen. Thumbnail and photo preview exist
only in memory. The three-column grid reserves the
last used cell for Add, disabled while choosing, decoding, or at
capacity. Cells can shrink to fit. Hold an attachment or choose Manage attachments
to show removal controls, then confirm a single removal. Back leaves this
mode before leaving the draft. Picker cancellation retains every prior committed and staged row. The
actual Activity callback probe reproduces the old separate-commit defect
and drives two documents plus still and video capture in one bounded
visit; native grid/popup, selection, removal, shared preview, cap,
duplicates, grant refusal, canceled/failed sources and late receipt/camera
callbacks are exercised with synthetic content. Android provider/camera,
installed and paired official behavior remain NOT_RUN.

Tap to inspect the in-memory still in a full-window, translucent, screen-secure viewer. The M211 minimum is 0.6 times fit; the sequence from fit is 1.75, 3, then 0.6, distinct from the regular gallery's 1.0 minimum. Pinch, double-tap or drag via the
[shared photo control](photo-review.md). Tap outside the transformed image
or fling at fit scale to dismiss; multi-touch is not a dismissal. There
is no adjacent photo navigation or read. The viewer is read-only and clears its image when covered. It can show the same poster again only with the same live dialog, attachment and read grant. Only the
grid's confirmed removal drops an attachment, matching the exact in-memory
snapshot rather than a possibly stale index. The live draft uses the URI
as an in-memory key; it does not persist the URI or modify the source file. A recreated
screen may restore the text draft but clears photos; no personal identifiers,
media or provider details are logged.

[Host source and receipt replay](../../tests/ci/test_feedback_draft.py) and
[draft tests](../../app/src/test/java/com/android/launcher3/FeedbackDraftTest.java)
cover labels and current ownership, remaining capacity, ordered batch and
duplicate handling, malformed/canceled/stale results, partial decode rejection,
pause/visit retirement, cold text, stale draft, rollback and discard.
The [attachment probe](../../tests/analysis/FeedbackInspectionProbe.java.in)
checks the actual grid bindings for zero through five stills, edit mode,
viewer dismissal, cancellation and owner-bound removal with host doubles. It does not exercise
Android layout or event dispatch. The grid update compiled against API 35
with resource and external glue stand-ins and checked EN/ZH resource keys;
no APK build or resource link was run for this delta.
[Mixed synthetic peer checks](../../tests/ci/test_feedback_mixed_review.py) exercise page turns,
video-only duration, selected count, secure layout setup, Back/Finish, grant loss and
cancellation at the bounded poster reader. This is not a native codec or installed run.
On a disposable target use throwaway text and generated image/video only: walk from
P9 to Mine, exercise all three types and module cancellation, 499 units plus a
supplementary character, picker cancel, add several stills in one visit, reject excess or an unreadable receipt,
fill the last slot, inspect and zoom,
fling at fit and while zoomed, manage and remove, Back and cold reopen,
recreate during picker/decode, and confirm discard. The app must never send a
request or display a server result. Android and paired 2.7.6 are **NOT_RUN**.

### Explicit still camera attachment

The [source trace and private capture owner](camera-output.md#m213-avatar-and-m207-feedback-still-capture) describe the donor's camera-enabled mixed Album and remaining capacity. The local **Take a photo** and **Record a video** controls are separate from the existing Add documents cell. The donor's mixed album explicitly offers both camera actions (`AlbumFragment` cFV/cFW, requests 102 and 103). A successful bounded decode enters the same prechecked local review; Back or an unchecked Finish does not change the prior attachment grid. Explicit Finish admits a unique in-memory identity, not a file or URI grant. Removing that row retires the identity. The temporary camera output is discarded; neither capture pixels nor identity survive Activity destruction. A video capture is bounded to a 32 MiB / 60-second / 4096-pixel-per-axis returned file before poster admission: camera duration and size extras are hints, not enforcement by the external camera. Only its validated, scaled local poster and duration survive in the current draft; no clip playback, submission, persistent source grant or exported video is added. The same explicit Finish, existing five-attachment cap, cancellation and current-visit review checks apply to both still and video. This is a local source-based adaptation, not the donor's original upload pipeline or a claim of native capture parity. The earlier [still-camera candidate host CI](camera-output.md#m213-avatar-and-m207-feedback-still-capture) passed the actual capture-offer, current-dialog and commit callbacks over synthetic peers and the actual review controls (prechecked selection, Back and explicit Finish), plus cap, stale-owner, focus and attachment-identity controls. The video-capture extension has additional scoped host checks with recording camera/retriever boundaries and synthetic files. Actual Android camera, codec, resolver and official comparison remain NOT_RUN.
