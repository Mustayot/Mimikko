# P5 start-edge Notes drawer

**Scope:** P5, [#14](https://github.com/Mustayot/Mimikko/issues/14). **Status:** provisional candidate with isolated host evidence. Physical Android and official classic 2.7.6 runtime: NOT_RUN.

## Source

- In archived L3, MimikkoLauncher.setContentView → ayi.bo (404–445) creates the outlet. ath.bJv is initially true; ayi.akf (62–109) installs manager 0; ayl (27–79, 215–293) enables its service for supported Android. The NoteDrawerServiceImpl registered for ILeftDrawerService yields the note plug-in, layout 0x7f0d0152, and NoteMainFragment. It resolves the content on the first slide above zero. ayi.onBackPressed (565–614) gives the showing manager first refusal.
- ayj.ls(0) returns START (0x800003), not physical left. In launcher3/views/b (167–185, 303–419, 1321–1389, 1495–1600), an integer DOWN must land in the strict rounded 20 dp edge; horizontal displacement is strictly above the drag slop. DrawerLayout$h (247–318, 437–535) uses a 160 ms peek, resolves only the matching unlocked drawer, and settles using a 400 dp/s minimum horizontal fling. Its sign reverses on RTL. Below the minimum, strictly greater than 0.5 remains open; exact half closes. ayl.z (536–630) gives an already-open panel's vertical movement priority above slop.
- GestureDrawerLayout includes additional 25 dp overscroll, tension 1.3 and a viewport-dependent panel width/insets implementation. These are not the trigger threshold; the candidate does not claim those visuals or settle interpolation.

## Host choices

Only an inward, dominant-horizontal, same-pointer gesture from a genuinely blank, settled Home cell can acquire P5 after existing resize or drag ownership. The real child-first DOWN callback rejects occupied widgets/shortcuts, the character's own touch target and the service page; blank companion space remains eligible for first-use layouts that have only one page. A new page, viewport or direction, other claimed owner, second pointer, outward stream, cancel, or lost Home state invalidate the pending attempt. The peek is a neutral noninteractive overlay and never opens or observes Notebook. There is no system gesture exclusion.

A committed opening creates a separate dialog Window. FLAG_SECURE is required before asking the existing app-private NotebookPane to mount and retained through detachment. The pane can handle Back first. The drawer also closes on a qualifying logical outward drag without blocking a vertically claimed notebook list stream. Cancel restores the already-secure view without touching the notebook. Activity pause, Home, detach and screen off close it. Focus loss to an editor or drawer dialog only cancels a pending gesture. Disposal is idempotent; unrelated Window flags are not changed.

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
