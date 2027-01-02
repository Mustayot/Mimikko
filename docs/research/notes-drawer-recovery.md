# P5 start-edge Notes drawer

**Scope:** P5, [#14](https://github.com/Mustayot/Mimikko/issues/14). **Status:** provisional candidate with isolated host evidence. Physical Android and official classic 2.7.6 runtime: NOT_RUN.

## Source

- In archived L3, MimikkoLauncher.setContentView → ayi.bo (404–445) creates the outlet. ath.bJv is initially true; ayi.akf (62–109) installs manager 0; ayl (27–79, 215–293) enables its service for supported Android. The NoteDrawerServiceImpl registered for ILeftDrawerService yields the note plug-in, layout 0x7f0d0152, and NoteMainFragment. It resolves the content on the first slide above zero. ayi.onBackPressed (565–614) gives the showing manager first refusal.
- ayj.ls(0) returns START (0x800003), not physical left. In launcher3/views/b (167–185, 303–419, 1321–1389, 1495–1600), an integer DOWN must land in the strict rounded 20 dp edge; horizontal displacement is strictly above the drag slop. DrawerLayout$h (247–318, 437–535) uses a 160 ms peek, resolves only the matching unlocked drawer, and settles using a 400 dp/s minimum horizontal fling. Its sign reverses on RTL. Below the minimum, strictly greater than 0.5 remains open; exact half closes. ayl.z (536–630) gives an already-open panel's vertical movement priority above slop.
- GestureDrawerLayout includes additional 25 dp overscroll, tension 1.3 and a viewport-dependent panel width/insets implementation. These are not the trigger threshold; the candidate does not claim those visuals or settle interpolation.

## Host choices

Only an inward, dominant-horizontal, same-pointer gesture from a genuinely blank, settled Home cell can acquire P5 after existing resize or drag ownership. The real child-first DOWN callback rejects occupied widgets/shortcuts, the character's own touch target and the service page; blank companion space remains eligible for first-use layouts that have only one page. A new page, viewport or direction, other claimed owner, second pointer, outward stream, cancel, or lost Home state invalidate the pending attempt. The peek is a neutral noninteractive overlay and never opens or observes Notebook. There is no system gesture exclusion.

A committed opening creates a separate dialog Window. FLAG_SECURE is required before asking the existing app-private NotebookPane to mount and retained through detachment. The pane can handle Back first. The drawer also closes on a qualifying logical outward drag without blocking a vertically claimed notebook list stream. Cancel restores the already-secure view without touching the notebook. Activity pause, Home, detach and screen off close it. Focus loss to an editor or drawer dialog only cancels a pending gesture. Disposal is idempotent; unrelated Window flags are not changed.

The [private Notes edge gesture choice](notes-edge-setting.md) controls new edge
gestures and pending peeks, not the manually opened Notebook page.

## Refuse a queued native click behind a showing gesture layer (P3/P5/P6)

[Verified, L3 static] [MimikkoLauncher.aiC](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.smali#L78)
and [onClick](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.smali#L2236) check the showing gesture layer before delegating any click to the native
Launcher. [GestureLayer.akh/aki](../../archived/decoded/smali_classes3/def/ayi.smali#L310-L370)
returns the currently showing registered manager; its [registration](../../reference/source/def/GestureLayer.java#L74-L119)
includes the left drawer and selected Old/New Quick Menu. This is separate
from any touch interception or explicit action in the showing layer.

[Provisional candidate] The committed Notes drawer and Quick Menu already
own independent modal windows. The actual Launcher click listener now also
refuses a queued click while either exact current window is showing, without
depending on asynchronous launcher focus loss. A retired dialog reference
and an uncommitted edge peek do not qualify. The first legitimate click
after dismissal keeps the ordinary native route. A successor showing
layer still refuses a click. Bottom Panel, floating compatibility menu,
native folder/popup and other maintained routes are not added to this
historical gesture-manager gate. No change to pane dismissal, Home intent
handling, local Notes data, secure window construction or application
launch policy.

[Verified, host] The exact parent delivered all six tagged native callbacks
(shortcut, app info, folder, drawer icon/indicator and pending widget)
behind each showing layer, before focus loss. [The actual native
input probe](../../tests/analysis/run-overview-input-owner-probe.py) drives
the extracted Launcher listener and current pane showing queries using
isolated view/window doubles. Both layer controls and the six existing
Overview groups pass, including focus delivery, closed-but-retained owner,
replacement, unrelated compatibility dialogs and early optional-owner
absence. The [Home-intent probe](../../tests/analysis/run-home-intent-return-probe.py)
passes 71 adjacent controls; pinned native Launcher patch applies and
reverse-checks. The separate hardware Menu probe fails to compile on both
exact parent and candidate because its old fixture lacks companionScreenId()
and mHomeCompanion; that route is unchanged and NOT_RUN for this checkpoint.
These are synthetic callbacks, not a claim of actual
Android outside-touch or accessibility delivery. Installed Android,
TalkBack, application launch and paired official 2.7.6 **NOT_RUN**.
Retest opening each layer while a disposable desktop icon receives a
posted click, then close the layer and tap the same icon deliberately.

## Outward release in the committed secured drawer

**PROVISIONAL P5 / #14.** [L3 DrawerLayout.h.onViewReleased](../../reference/source/com/mimikko/mimikkoui/launcher3/views/DrawerLayout.java#L1402-L1418)
selects the open or closed offset from the direction, minimum fling and
current fraction, then calls the [native drag helper's settle](../../reference/source/com/mimikko/mimikkoui/launcher3/views/b.java#L225-L292)
from the actual position. Its [horizontal Smali branch](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/views/b.smali#L744-L848)
uses a 600 ms cap and a velocity-adjusted distance. The [gesture layout](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout.java#L97-L108)
selects tension 1.3. These establish the source settle rule, not measured
motion on official 2.7.6.

After an owned outward swipe, the maintained secure drawer continues from
its last drawn position toward fully closed or back to open. Without a
qualified fling, only that drawn fraction determines the target: a last
UP coordinate can affect velocity but cannot move the half threshold.
Cancel returns the same pane to open. If a second finger interrupts a
captured drag, the return keeps running while the remaining pointer
samples are consumed through the final UP or CANCEL. A vertical note
list still owns a vertical-first stream. Reduced motion settles
immediately. The candidate uses the horizontal duration and limits the
donor curve to first arrival so the modal does not sit empty after
closing or draw past the secure window. A new touch that begins while settling cannot
activate a row, even if its UP comes after settle. A later deliberate
touch is routed normally.

The exact secure window still owns the animation. Focus loss, detach,
resize, Home or a replacement window retires the continuation and its
callback; an old callback cannot close a replacement. This does not
change the neutral pre-commit peek, mount timing, secure flag ownership,
note access, save semantics or permissions.

Run `python3 -B -m unittest discover -s tests/ci -p test_notes_drawer_settle.py -v`.
The host runs the real secure drawer, gesture and animation callback logic
with synthetic platform windows; no real note content is read. Compare
slow and fling releases, both directions, rotation and touch exploration
on authorized Android. Device motion, Android rendering and paired L1
remain **NOT_RUN**.

## Release from the drawn opening strip

[Verified, L3 static] [DrawerLayout's release callback](../../reference/source/com/mimikko/mimikkoui/launcher3/views/DrawerLayout.java#L1402-L1418)
reads the captured drawer's current offset. Without a qualified velocity,
it opens only above half in both layout directions. The drag helper's
[`ACTION_UP` branch](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/views/b.smali#L3067-L3078)
releases the captured view without drawing another move. The maintained
closed-to-open edge stream now uses the same distinction: UP participates
in velocity and owner validation, but not in the visible fraction. Opening
settles on the same integer pixel extent that the preview draws, not its
raw fractional offset. A neutral peek still cannot open Notes. The secure
mount, settings gate and already open drawer are unchanged.

[Verified, host] The [P5 shell probe](../../tests/ci/test_notes_drawer_settle.py)
drives the real edge dispatcher, session and secure drawer with disposable
window doubles. A slow release drawn at 199 of 400 px previously opened
if only the UP coordinate reached 201 px. It now stays closed. A visibly
201 px strip still opens when the last coordinate moves back, exactly half
closes, and a qualified fling still wins in either direction. The real strip
draws 200 px from 200.00, 200.25 and 200.49 px and keeps Notes closed. It draws
201 px from 200.51 px and opens, for both 400 and 401 px viewports and both
directions. The pane factory remains untouched before commitment and requires
the secure window flag. Installed Android input and official paired 2.7.6
are **NOT_RUN**.

## Floating editor chooser

[verified, L3 static] Under `reference/source/com/mimikko/mimikkoui/`, the drawer plug-in (`fetaure_note/b.java`) mounts `NoteMainFragment`, a `NoteListFragment`. The list installs `layout_fab_menu`, listens for editor choice and collapses the menu on row interactions. See the [shared selector evidence](../../app/README.md#ordinary-notebook-floating-editor-chooser) for Note and To-do routes and timing.

[provisional] After attachment to the committed secure decor, P5 checks ownership again before loading the notebook. Its floating chooser moves with the drawer, outside the scrolling list and never on the Home window. Back consumes an open or animating choice before folder navigation or dismissal. Interrupted transitions do not commit a new editor kind. Exact Back ordering is a candidate interaction pending Android comparison.

[verified, isolated] `python3 -m unittest discover -s tests/ci -p 'test_notebook*py'` includes the P5 host probe. It exercises production mount and choice state plus extracted owner, Back and editor methods with window and editor doubles. Controls cover owner replacement, security loss, nested return, search, canceled selection, both editor handoffs and stale or incompatible folders. This does not exercise the Android view hierarchy or real SQLite writes.

## Verification in isolation

The pinned Launcher3 archive passes the repository's canonical tree check and the complete candidate patch applies with the same zero-context/whitespace checks as the build. Only the Launcher, CellLayout and DragLayer patch blocks change. 38 host tests qualify the timing, arithmetic, shell security and opening/closing ownership; five more exercise exact patched Launcher/DragLayer methods with synthetic Android and a no-data seam double. Negative controls reproduce unconfirmed blank/stale viewport capture, insecure mount, pre-detached Window, missing close swipe and child disallow handling before fixes. The 11 edge and settle cases are also maintained as JVM tests. A fresh joint run of production host and exact NotebookPane code passed 37 checks on a new synthetic SQLite database: wrong or insecure attach, nested Back, one synthetic edit on detach, RTL outward close, pre-draw invalidation and obsolete close. The pane stayed empty until attached to the matching secure decor. On exit it stops observers, attempts to save a changed draft, dismisses child dialogs and clears the shell; a rejected save leaves the prior record intact. No real note data, release shell, device, screenshots or vendor service were used.

Retest system and gesture navigation, RTL, occupied or widget-owned cells, P6, rotation, editor IME, secure recents, Back/Home and rejected saves on isolated API 27 and current supported Android. Check the neutral preview contains no content and compare original sizing, visuals and accessible navigation against an authorized L1 baseline. L1 defaults remain UNKNOWN and paired fidelity BLOCKED.

## Back from a note or checklist (M252 / M258)

[verified, L3 static] In the archived Java reading aid under
`reference/source/com/mimikko/mimikkoui/`, `fetaure_note/activities/NoteEditActivity`
forwards Back to `note/ui/edit/NoteEditFragment`. Its Back handler and toolbar
finish the Activity, and pause requests the current document. The toolbar in
`note/ui/todo/NoteTodoFragment` also finishes the Activity; pause requests the
checklist. Both show the stored title for an existing entry. This is not a
runtime observation of the official APK or proof of its write timing.

[provisional] Both P5 and Planner use a dialog, so closing the editor need not
pause the Activity. [NotebookEditorDialog](../../app/src/main/java/org/mimikko/launcher/planner/NotebookEditorDialog.java)
sends Back and OK through the editor’s existing save before closing. A rejected
write keeps the editor open. An outside tap no longer discards work. Cancel
still discards changes since the last successful save. Existing titles appear
inside the protected dialog, not as window titles. Pausing the host and
retiring a drawer keep their separate save and teardown paths.

[verified, host only] The [callback probe](../../tests/ci/test_notebook_editor_return.py)
exercises the production dialog against doubles, not Android dispatch.
No Classic replay checkpoint covers either editor. On a disposable device,
open both kinds from a nested folder in each host. Edit text and formatting
or check an item, hide the keyboard, press Back, then reopen after restart.
Check the parent folder, displayed title and saved contents. Repeat with
Cancel, a pause before Back and a stale write. Android Back gestures, IME,
secure rendering, lifecycle timing and paired 2.7.6 behavior remain NOT_RUN.

### Ordinary M258 fixed checklist title and return

[Verified, L3 static] [f3](../../archived/decoded/res/layout/f3.xml)
keeps the [ji](../../archived/decoded/res/layout/ji.xml) toolbar, editable
one-line title and divider above the scrollable checklist. The toolbar has
a start Back action and a centered 16 sp title. [NoteTodoFragment](../../reference/source/com/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment.java#L59-L134)
uses the existing entry title or the [new `TODO` label](../../archived/decoded/res/values/strings.xml),
resolved from `0x7f120522` to `a8w`. Its toolbar Back
finishes the owned editor. It asks for initial focus when making a new entry,
but the checked-in script does not establish automatic IME presentation.

[Provisional] The ordinary P5 drawer and Planner mount the same native
checklist editor with a fixed Back/title toolbar and an editable title
above the scrolling rows. The centered saved title stays in the protected
content, not the Window title. Visible Back uses the same guarded save
and dismiss as Android Back and the existing OK button. The original
[requestContent script](../../archived/decoded/assets/note_todo_edit/app.js)
emits `documentEmpty` when concatenated row contents trim to empty,
regardless of the editable title or checkmarks. The bridge's
[documentEmpty callback](../../reference/source/com/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment.java#L255-L260)
does not write. That result now permits return without creating,
deleting or replacing a durable checklist; ordinary cover keeps the
live draft. A nonempty rejected write keeps the editor open, and Cancel
remains the explicit native compatibility action for discarding unsaved
edits. The original title watcher and document callback update the mutable
title model without rewriting its visible field; the database manager can
uniquify the separate durable copy. The native editor preserves the same
distinction on pause, including the first-row fallback. Explicitly clearing
the field without changing the effective saved title/content does not write
or resolve the cleared live model; the next actual edit may therefore use a
different first-row fallback. Cold reopening reads the durable title. Paper covers the
fixed title and rows without a second selection or write. M252, folder
identity, protected visits and journal validation are unchanged.
The platform arrow and 48 dp target adapt the donor's 40 dp header.

[Verified, host] The [focused checks](../../tests/ci/test_notebook_editor_return.py)
first rejected the predecessor's missing fixed header. They now verify
donor and candidate layout containment and load the actual dialog callback
against window/view doubles: a failed visible Back keeps the same editor,
an accepted Back saves and dismisses once, and a retired toolbar is inert.
The actual checklist callback probe also verifies empty title-only,
checkbox-only and whitespace returns, a cleared existing checklist reopening
its previous saved content, and the live/durable title distinction across
cover, repeated save, intentional clearing and a duplicate-name resolution.
The host journal double mirrors admitted synthetic writes into disposable
SQLite files using the journal schema and checks their exact row state
(including unchanged versions and no empty insert); this is not Android's
SQLiteDatabase or production codec execution.
System Back, OK, Cancel, drawer and paper controls remain tested. Native
IME/show timing, Android-window measurement, scrolling, TalkBack and
official 2.7.6 comparison are **NOT_RUN**. Compare opening a saved and
new checklist from a nested folder in each host, scrolling a long list,
editing its title, and returning and reopening without losing folder
position or row changes.

## Notebook operations and return

[verified, L3 static] [NoteListFragment](../../reference/source/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.java)
binds search, the toolbar and a bottom action pair. Its method `g` orders
Delete, Move and folder-only Rename according to the [entry flags](../../reference/source/def/NoteModel.java).
Lock is conditional and not part of this ordinary local profile. The
[presenter](../../reference/source/com/mimikko/mimikkoui/note/ui/list/b.java)
uses modes 0, 1 and 2 for browse, search and move. Long-press is enabled
only in normal mode. In move mode it excludes the source, uses Back for
folder navigation and keeps the top of the category in place. Cancel
and commit return to ordinary browsing at the displayed destination.

[verified, L3 static] [Menu h](../../archived/decoded/res/menu/h.xml)
orders Search, New folder, Paper and a conditional Store. [Layout f1](../../archived/decoded/res/layout/f1.xml)
places the search field above a weighted list and the Cancel / Move here
pair below it, with equal widths and a 1 dp divider. Its [aj](../../archived/decoded/res/drawable/aj.xml)
surface uses a 7 dp lower-right corner. [bd](../../archived/decoded/res/drawable/bd.xml)
supplies the search field shape. See [colors](../../archived/decoded/res/values/colors.xml)
hv, hw and hx and [strings](../../archived/decoded/res/values/strings.xml)
v3, v5, v6, v8, vs and vt.

[provisional] Both secured hosts now use [one Notebook](../../app/src/main/java/org/mimikko/launcher/planner/NotebookView.java)
with a fixed title, a separate scrolling region and a fixed move bar.
The toolbar uses text actions and the search field retains an explicit
submit button. Ordinary entries expose the recovered operation order.
Keep Planner's separate Edit and Done actions in the Planner list.
Preserve confirmation before deletion, including subtree checks. Keep
untyped legacy files in place until edited, offer only destinations in
the same category and disable a no-op move. A prior bar cannot confirm
or cancel after navigation, even on return to the same folder. No
account, lock or Store operation is supplied.

[verified, host] Run `python3 -B -m unittest discover -s tests/ci -p 'test_notebook*.py'`
and `test_roster_confirmation.py` separately. Controls exercise the
actual list, operation and confirmation callbacks with synthetic views
and records, not a native window. A separate disposable SQLite check
used the existing FolderStore with a JDBC adapter: moving both folder
trees and typed children, refusing changed routes and preserving
renamed titles and document payloads across process restart.

[unverified] No existing Classic replay checkpoint qualifies this route.
On isolated Home and Planner installations, enter from a cold launch,
open a long category, rename a folder, move it into a second folder,
then move a formatted memo and a checklist within their own categories.
Check Cancel, Back, keyboard search, stale selections, repeated taps,
rotation, restart and TalkBack. Compare the exact skin, insets, button
placement, motion and visible options against official 2.7.6. Android
and paired L1 comparison NOT_RUN.
### Keep destination files visible during Move (P5)

[Verified, L3 static] The [original presenter](../../reference/source/com/mimikko/mimikkoui/note/ui/list/b.java#L331-L371)
loads the current folder contents in Move mode and removes only the selected source.
[Its tap and long-press branches](../../reference/source/com/mimikko/mimikkoui/note/ui/list/b.java#L70-L105)
and [folder-only click destination](../../reference/source/com/mimikko/mimikkoui/note/ui/list/b.java#L272-L283)
leave files visible without opening an editor or an actions menu.

[Provisional] In Home Notes or Planner, long-press a file, choose Move, then
browse a folder that already contains other files. Their normal rows provide
context but have no tap or long-press action. A folder with files is not shown
as empty. The selected source is hidden only in its own file or folder ID
domain. Locked file titles and dates remain redacted. Back, Cancel, the fixed
Move here control and its exact destination and write guards are unchanged.

[Verified, host] The [shared Notebook journey probe](../../tests/ci/test_notebook_search_navigation.py)
executes the maintained view callbacks, row-selection logic and move ownership
in both host shapes. Unchanged main `5c4d2730` drops the neighboring files in both
hosts. The candidate preserves populated destinations, genuine empty state,
inert file rows, locked labels, ordinary editor return and exactly one
user-initiated write. Installed Android, native animation and paired 2.7.6
remain **NOT_RUN**. The existing Classic replay does not cover the journey.

### Delete one file or an occupied folder from its live confirmation

[verified, L3 static] [NoteListFragment](../../archived/decoded/smali/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.smali#L2168-L2334)
offers Delete, Move and folder-only Rename in its long-press menu before
the [separate delete question](../../archived/decoded/smali/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.smali#L2442-L2534).
Its [foreground receiver registration](../../archived/decoded/smali/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.smali#L3166-L3206)
and [close callback](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/note/ui/list/NoteListFragment%241.smali#L33-L43)
dismiss the current question when system dialogs close. The maintained
route does not add that historical system broadcast subscription.

[provisional] In either the secure Home drawer or the standalone
Notebook, the live operation menu and its confirmation belong to one
foreground visit. Pause, Cancel, Back and replacement retire the
previous question. An affirmative callback must still belong to that
exact attached, focused, secure dialog and to the current Notebook row.
It is retired before committing so a late or repeated click cannot
delete anything. A covered dialog does not act. The existing exact
file version and prepared-folder transaction still own the deletion;
there is no change to editor save, list sorting, Move, Rename, PIN
checks or roster confirmation.

[verified, host only] On exact main `25c07a30` a queued affirmative
reached the actual file and occupied-folder delete owners after Cancel
or focus loss. The
[actual callback probe](../../tests/ci/test_notebook_delete_ownership.py)
rejects those same paths and covers background, replacement, detached
control, stale row, secure-window loss, live exact confirmation once and
unchanged Move and lock entries. This test uses platform and database
boundary doubles and does not exercise Android dispatch or prove
deletion on a real device.

[verified, host only] The
[API 35 alert controller](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/com/android/internal/app/AlertController.java#L134-L155)
queues its stock button dismissal. The initial recovery at `c54e17ae`
still allowed a queued Delete between Cancel and that dismissal. Both
the exact note and occupied-folder probes reproduced it. Cancel now
retires its own focused confirmation in the click callback, before
dismissing. The FIFO probe holds the window visibly attached until the
dismissal is delivered; the intervening Delete cannot act or affect a
replacement. A fresh explicit Delete still commits exactly once.

Candidate-only Android retest: reach ordinary Home via **Use Home
offline** on the supported post-Guide fixture, open P5 from the start
edge, and create a disposable note and a folder containing one
disposable note. Long-press each, choose Delete, then Back/Cancel and
reopen. Cover the confirmation with the shade; press Home or switch apps
while the question is visible, return and verify both records still
exist. From a newly opened focused question confirm once, then reopen
the list and cold-reopen the app to check only the chosen file or folder
was removed. Repeat from the standalone Notebook opened through Desktop
tools. Android and paired official 2.7.6 remain **NOT_RUN**.

## Read, edit and return to an ordinary note (M252)

[L3 static] In [f0](../../archived/decoded/res/layout/f0.xml) the toolbar
remains above one transparent, weighted editor and the formatting controls
remain below it. The [edit fragment](../../reference/source/com/mimikko/mimikkoui/note/ui/edit/NoteEditFragment.java)
initializes empty content differently from populated content, which makes the
parent focusable in touch mode. It binds the stored heading or the new-note
caption (0x7f120520 / a8u, 备忘录) and finishes on toolbar Back.

[Provisional] Ordinary notes from both Home and Planner now reopen at the
start of their document for reading. Tapping the document enters editing;
a blank note opens for input. The same native text field owns long-document
scrolling, selection and editing, over the selected paper rather than an
opaque white box. The fixed heading stays in protected dialog content;
visible Back uses the existing save-or-keep-open path. The native field
is not the original WebView. No persistence format or permission changes.

[Host only] The [editor probe](../../tests/ci/test_note_editor_format.py)
distinguishes blank creation from a 41-line saved note, edit-focus takeover,
toolbar return, and no write on an unchanged read. This does not measure
Android cursor scrolling, IME, displayed stationery, TalkBack, physical
navigation or official 2.7.6 visual parity; those remain NOT_RUN.

### Start typing in a blank Memo (M252)

[Verified, L3 static] The [empty document branch](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/note/ui/edit/NoteEditFragment.smali#L369-L411)
calls [bbc.apE](../../archived/decoded/smali_classes3/def/bbc.smali#L362-L371).
The bundled [initialFocus](../../archived/decoded/assets/note_edit/app.js#L968-L972)
focuses the editor and calls the Android bridge, which makes an explicit
[soft-keyboard request](../../archived/decoded/smali_classes3/def/bgx.smali#L20-L42).
A populated Memo instead loads its document with the outer view focusable.

[Provisional] **Home Notes or Planner → Add → Memo** now requests the
keyboard once when the blank editor's own secure window and field are
attached, visible and focused. It handles a dialog that attaches on the
first Android traversal rather than during `show()`, and posts the request
after Android's [window focus callback](https://developer.android.com/develop/ui/views/touch-and-input/keyboard-input/visibility#ShowReliably).
The previous native path focused the field but left opening to the
unspecified keyboard state. A populated Memo still opens for reading.
Pause, detach, Back and Cancel retire a pending request; a posted request is
never reused after a cover. The request also checks the field still owns
focus and is visible at dispatch. Android can decline it, for example with
a hardware keyboard. System Back keeps its existing behavior. No clipboard,
note content, storage, lock or write behavior changes.

[Host](../../tests/ci/test_note_editor_format.py) runs the actual shared
editor and dialog with synthetic Android focus and keyboard callbacks.
The baseline made no request after a focused blank opening. Candidate
controls cover delayed attachment/focus, an already focused window,
a single exact-field request, pause, detach, Back/Cancel, hidden or
redirected focus, late callbacks, no writes and populated reading entry.
Installed IME behavior (including Back while the keyboard is visible)
and paired official 2.7.6 are **NOT_RUN**.

## Note formatting dock (M252)

**PROVISIONAL #14/#33.** [L3 f0](../../archived/decoded/res/layout/f0.xml)
puts the weighted, scrolling document before the formatting controls. The
[chooser layouts](../../archived/decoded/res/layout/ih.xml) and
[size layout](../../archived/decoded/res/layout/ii.xml) put one control panel
above the permanent action row. [ControllerLayout.apI/apJ/apK](../../reference/source/com/mimikko/mimikkoui/note/widgets/ControllerLayout.java)
makes color and size exclusive and closes an open selector when reselected.
[NoteEditFragment.gR/aoA](../../reference/source/com/mimikko/mimikkoui/note/ui/edit/NoteEditFragment.java)
closes the selector on input. The color palette still comes from the
recovered local document model, with the [circle geometry](../../reference/source/com/mimikko/mimikkoui/note/widgets/CircleColorView.java)
and selected outer ring from L3. The size choices use L3's 18/24/32 sp
samples, selected/unselected colors and Chinese labels.

Both P5 and Planner already reach [the same native editor](../../app/src/main/java/org/mimikko/launcher/planner/NoteEditor.java).
Its document scrolls inside the existing protected dialog; the new fixed
footer stays separate, resizes with the keyboard and keeps the two choice
panels alive for the current draft. Selection reflection changes only the
indicators and labels, not the document; typing closes the current selector.
Color, size and alignment still apply through the existing field and save
through the existing owner. The 48 dp targets, native text actions and existing protected dialog are
adaptations. Original control icons remain NOT_IMPLEMENTED.

### Physical paragraph alignment (M252)

The bundled [editor JavaScript](../../archived/decoded/assets/note_edit/app.js)
calls `justifyLeft`, `justifyCenter` and `justifyRight` and the
[CSS](../../archived/decoded/assets/note_edit/app.css) sets physical
`text-align:left/center/right`. The Android memo now binds those same
physical settings per paragraph even when its base direction is RTL or
differs from the surrounding interface. It allows Android to lay out glyphs
bidirectionally; the fix changes anchors, not character order. Editing,
splitting and reopening paragraphs retains the existing stored alignment.
A trailing empty paragraph records the requested style and receives an
alignment span when text is entered, without inserting visible or hidden
characters.

[Verified, platform source + host] The projection uses public
[StaticLayout paragraph direction](https://developer.android.com/reference/android/text/StaticLayout#getParagraphDirection(int))
for the current editable content, with the same first-strong LTR fallback
as the field. It does not guess from Java's bidi base level or an SDK
threshold. The [API 35 source](https://android.googlesource.com/platform/prebuilts/fullsdk/sources/+/refs/heads/androidx-core-location-altitude-release/android-35/android/text/MeasuredParagraph.java)
contains both legacy and flagged migrated paths. The migrated path (also
present in Android 16) neutralizes embedded block separators for bidi
measurement, so digits + CR or U+2029 + Hebrew can acquire an RTL base;
the legacy path doesn't do this normalization. The app delegates to the
platform rather than doing either transformation itself. The
[host probe](../../tests/ci/test_note_paragraph_alignment.py) models both
outputs, with both pastes failing against the raw Java bidi projection on
the migrated path. It checks adjacent LF boundaries, all three alignment
choices, literal content and save/reopen encoding. Native layout and still
pending device checks include real paste/IME, caret motion, performance
on long notes and paired official 2.7.6; all are NOT_RUN.

### Focus-owned formatting (M252)

[Verified, L3 static] `f0` starts the function container hidden.
[NoteEditFragment.eg/aoB](../../reference/source/com/mimikko/mimikkoui/note/ui/edit/NoteEditFragment.java)
routes writable editor focus to show; blur hides and resets the chooser.
[AnimatorUtils baw](../../archived/decoded/smali_classes3/def/baw.smali)
animates the current translation/alpha to zero displacement/opaque, or down
by the container height/transparent, using 300 ms linear motion. The group
becomes gone after exit.

[Provisional] [NoteFormattingDock](../../app/src/main/java/org/mimikko/launcher/planner/NoteFormattingDock.java)
binds that group to the current attached native editor. Focus into the
already-open dock from the note stays inside the same owner for keyboard and
accessibility use; accessory clicks do not dismiss their own chooser. A blur
immediately retires actions, then closes any color/size selector when exit
finishes. Refocus cancels the prior exit instead of applying its queued
callback. Detach and dismissal retire the listener and animation; reduced
motion uses the same final states without waiting. This is presentation
only: existing focus-to-edit, format mutation, protected content and
pause/confirm-save ownership are unchanged.

[Verified, host] Run `python3 -m unittest discover -s tests/ci -p test_note_editor_format.py -v`.
Three tests cover the shared Home/Planner entry, layout, existing format/save
path, focus into the dock, blur and blocked outgoing actions, interrupted
exit, stale callback/observer after detach or reopen, and reduced motion.
The two exact layouts and English/Chinese labels linked with official SDK 35
AAPT2; actual NoteEditor, NoteFormattingDock and unchanged dialog compiled
against SDK 35 with only planner-side seams.

[Not run] Installed focus/IME resize, TalkBack traversal, actual motion or
scroll/rendering and paired official 2.7.6. Device
retest: from Home and Planner open a long memo, scroll to its end, select
a word and change color/size. Type, reopen the chooser, and verify the
existing save and cold reopen of the formatted memo.

## Returning from a folder or editor

[provisional] The Notebook keeps an in-memory position for each of its active
list, search, nested search-result and move surfaces. Back from a nested folder
restores its parent's position. Saving or exiting a memo/checklist returns to
the same still-owned surface without reissuing the search or switching folders.
The previous window and callbacks cannot restore onto a newer visit. A fresh
Notebook mount starts without old positions or search text. Exact scroll offsets
and keyboard focus in the official 2.7.6 app are not yet paired or measured.


### Stable checklist rows through Enter and Delete (M258)

[Verified, L3 static] The original [checklist script](../../archived/decoded/assets/note_todo_edit/app.js)
keys every rendered row by its entry ID (`wo` and `Eo`). Its update
cases 1 and 2 insert new IDs or remove exactly one row, retain the other
IDs and focus the inserted or adjacent entry. This is separate from the
checklist's document encoding and from its private optional reply rules.

[Provisional] From Home Notes or Planner, open a checklist, type in two
rows and use Enter or the row's remove control. Other rows keep the same
editor view, check control, editable and caret instead of rebuilding the
whole list. Their displayed ordinal labels rebind. A surviving IME/check
callback resolves its current row, not the old row number; a removed
row's callback or hidden remove action cannot affect the replacement.
Focus moves to the inserted or neighboring row, retaining the neighbor's
caret when that row already exists. Back/OK, explicit Cancel, pause-save,
the original row limits, local reply availability, serialized format and
protected owner do not change.

[Verified, host] The [checklist entry probe](../../tests/ci/test_checklist_entry.py)
compiles actual shared entry, editor, dialog and document code with an
in-memory journal. The exact predecessor replaces a surviving row and
fails the new Add/caret negative. The candidate keeps a later editor
through a middle insert, sends its existing newline/check callbacks to
the moved logical row, retires deleted callbacks, and preserves the
current draft/save/reopen and protected visit controls. Real Android
IME composition states, focus delivery, scrolling/TalkBack and comparison
against official 2.7.6 are **NOT_RUN**.

### Recognize and edit the original M258 checklist row controls

[Verified, L3 static] The [checklist script](../../archived/decoded/assets/note_todo_edit/app.js)
renders the empty rounded outline (`ro`), completed mark (`Vu`) and
focused-row remove glyph (`Xu`) at 16 layout units. The form's
[CSS](../../archived/decoded/assets/note_todo_edit/app.css) centers those
marks beside multiline entries and shows the remove mark while editing.

[Provisional] Both ordinary Home Notes and Planner checklists now draw
those three silhouettes through their existing native CheckBox and a
native image button, in place of the stock check and typographic “×”.
The 16 dp marks occupy the same 48 dp touch targets, with the existing
announced row numbers, accessible remove action and stray callback
rejections. The colors retain a darker candidate contrast treatment
instead of reproducing the original low-contrast paint. No change to
edit focus, row identity, IME, stored checklist schema, retention or
protected-window scope.

The [source and callback replay](../../tests/ci/test_checklist_entry.py)
checks the donor paths and native selector states. The exact
`87601c17` parent uses the stock checkbox; the candidate drives the
actual row binding, original glyph slots, check/uncheck, hidden-remove
refusal, surviving IME rows, save and reopen against synthetic views and
journal. Official Build Tools 35.0.0 AAPT2 compiles both XML resources.
Android raster output, large text, accessibility and paired official
2.7.6 observations are **NOT_RUN**. Check a long row and a
completed row under both ordinary and large text from each entry point.

## Search and return to the file list (P5)

**PROVISIONAL.** In L3 [NoteListFragment](../../reference/source/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.java),
`gV` reveals, focuses and explicitly requests the IME for the search field;
`aoD` clears and hides it on exit; the IME Search action submits the
trimmed text. The [list presenter](../../reference/source/com/mimikko/mimikkoui/note/ui/list/b.java)
toggles modes with `aoR` and changes the same toolbar action from Search to
File list in `apc`. `aoX` clears the query and lists the current folder.
`kR` can instead return from a browsed matching folder to the search.

[NotebookView](../../app/src/main/java/org/mimikko/launcher/planner/NotebookView.java)
uses that mode switch in both the ordinary Home drawer and Planner.
An explicit Search tap requests the keyboard only for the focused,
currently attached field. Back from a matching folder restores the
submitted query without a new keyboard request; File list leaves search
mode at the current folder, including a folder reached through results.
Leaving the field clears focus and requests IME dismissal using only
its current window. Delayed requests and callbacks from replaced fields
cannot affect later visits. Matching, access checks, the move mode,
note contents, and persistence are unchanged. The maintained separate
input row and labeled toolbar button do not reproduce L3 artwork.

[Host callbacks](../../tests/ci/test_notebook_search_navigation.py) cover
both entry windows, search submission, nested folder return, the mode
switch, and retired fields. The existing list, move and editor-return
host checks also pass. Installed keyboard behavior, focus, TalkBack and
official 2.7.6 comparison are **NOT_RUN**.

### Refine a search while browsing a matching folder

In the [L3 presenter](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/note/ui/list/b.smali),
`aoY` reveals the input on search-mode entry. Opening a folder in `p`
changes the current directory and calls `aoW` to replace the list, not
`ml` to leave search mode. `doSearch` uses the submitted title to replace
the list without assigning a new directory. The [fragment](../../reference/source/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.java)
trims only the submitted value and clears the input when leaving the mode.

Both Notebook hosts now keep the same native text field during a result-folder
visit. An unsubmitted edit remains editable across nested folder taps and Back;
browsing does not reopen the keyboard or implicitly search. Explicit nonempty
Search can show new global title results from that folder without changing its
toolbar title, even when nothing matches. A whitespace-only submission does not
clear the applied query or replace populated rows: only an existing empty
placeholder becomes the search hint. A new nonempty submission or deliberate
navigation renders its own empty state. File list returns to the current
directory; a deleted search origin drops its stale folder heading. The existing
local search filter, locked-title handling,
folder admission and storage paths are unchanged. The original and candidate
navigation stacks are not claimed identical in every repeated-search case.

The [host journey](../../tests/ci/test_notebook_search_navigation.py) first
failed against exact parent `40e98c8` for both Home and Planner when opening a
matched folder detached the search field and discarded a pending edit. It drives
the real navigation, fields and row binder with synthetic folder data, including
nested refinement, covered-input refusal, stale rows and exit without writes.
The second exact checkpoint `94ba1be` failed six independent regressions for
both hosts (matching and missing title refinement, and whitespace at an empty
nested folder); the repair passes these plus blank submit with populated rows,
root search, new search, Back, retired fields, and deletion of a search origin.
Installed keyboard, composition, focus, and paired official 2.7.6 are NOT_RUN.

## Naming and renaming a Notebook folder

[L3 static] [NoteListFragment.aoH and i](../../reference/source/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.java)
focus the name field and request the keyboard. Rename loads the original
folder title and places the caret at its UTF-16 end. New folder uses IME
Done to submit the same trimmed text as OK; Rename confirms with OK.

[Provisional] From Home Notes or Planner Notebook, open a category or folder
and tap New folder. Type a name and press Done or OK. Blank input keeps the
secure prompt open. For an existing folder, touch and hold its current row
and choose Rename; edit from the end of the existing name and select OK.
Cancel/Back does not save. Both confirmation paths use the existing folder
store and the named parent; no draft is restored into a new visit. A retired,
replaced or unfocused prompt cannot write, even after navigating back to the
same folder. Existing Notebook and storage protection checks are unchanged.

[Host callbacks](../../tests/ci/test_notebook_folder_name.py) cover prompt
focus request, Done and OK, blank input, exact UTF-16 caret, cancellation,
replacement, retired page and duplicate actions. The actual New folder
button in [both Notebook hosts](../../tests/ci/test_notebook_search_navigation.py)
keeps only the launching presentation. Android keyboard, Back, storage and
paired official 2.7.6 interaction are **NOT_RUN**.
