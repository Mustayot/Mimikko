# P5: Notebook Add editor and destination

**PROVISIONAL #14 / #33.** Original L3 destination routing, not installed Android or official 2.7.6 parity.

- [Floating Add callback and selected category](../../reference/source/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.java#L188-L199) call the presenter with no existing record; [the current chooser](../../reference/source/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.java#L637-L641) owns the requested editor type. Switching type is not creating or moving a note.
- [Presenter category mapping](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/note/ui/list/b.smali#L670-L753) identifies Memo mode 2 and Checklist mode 3. [Executable q(null) dispatch](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/note/ui/list/b.smali#L2389-L2521) sends a same-category Add from a nested folder to that folder. Checklist from Memo goes to Checklist root (-101); Note from Checklist goes to Memo root (-100). From the all-files root or diary, the ordinary note/checklist choices use their own roots. Java's generated q method loses branches: use the Smali.
## Local journey

[Shared Home Notes/Planner Add](../../app/src/main/java/org/mimikko/launcher/planner/NotebookView.java)
now opens the selected editor, preserving a matching nested folder or using the
selected editor's own category root. This does not change the visible folder:
after leaving that editor, the view returns to the original list. Add itself
never writes, moves an existing row or overrides a saved editor choice. The
existing editor/save path binds a new record to the selected destination.

The Note/Checklist choice retains its existing separate action. Search, move,
a stale ancestor, an unavailable source or destination, or a retired or
unsecured host cannot start this Add action. A still-admitted same-category
folder retains the existing visit scopes; choosing an alternate editor does
not transfer that scope to its root. No new data, permission, diary editor,
store or backup path.

## Verification

[Focused host probe](../../tests/ci/test_notebook_drawer_choice.py) first
failed on the old Checklist-from-Memo Add behavior. It now executes the
actual Add action, Notebook destination routing, and `FolderStore.editorParent`
with synthetic window/editor doubles. It checks both hosts, both cross-category
directions, matching nested folders, all four root states, refusal boundaries
and write-free empty cancellation. The disposable host fixture records
explicit saves and reads them back into their original or selected category;
it is not the app's SQLite engine, real IME, device cold start or paired
official comparison. The existing independent editor save and Back tests
remain applicable. Android and official 2.7.6 checks are **NOT_RUN**.

## Clearing an existing Memo

The [archived editor bridge](../../archived/decoded/assets/note_edit/app.js#L935-L960)
returns the first nonblank rendered line and trimmed HTML. In headless desktop Chromium,
the unmodified script returned an empty title and empty document for the fresh editor;
Select All/Delete on a populated contenteditable returned an empty title and `<br>`.
An explicit `&nbsp;` or `<div><br></div>` remained distinct. These are desktop DOM
observations, not installed Android observations. The [ready/writable fragment](../../reference/source/com/mimikko/mimikkoui/note/ui/edit/NoteEditFragment.java#L488-L501)
compares title and content, and the [database update](../../archived/decoded/smali_classes3/def/bat.smali#L444-L594)
retains the row. A distinct [empty-request title resolver](../../archived/decoded/smali_classes3/def/bat.smali#L670-L917)
uses the highest same-parent match to `LIKE ''` or `LIKE '(%)'`, excluding the
current file; the archived query builder specifies `COLLATE NOCASE DESC`.
If that match is empty or a bare parenthesis pair, the result stays empty.
A nested suffix such as `(Inbox)(1)` instead produces `(2)`; the
[integer parser](../../archived/decoded/smali_classes3/def/bat.smali#L2122-L2149)
returns zero for nonnumeric/out-of-range numbers, and signed increment can wrap.
The move path updates the parent before invoking the same database update with
the current stored title, not a re-derived document title. Nonempty moves retain
the existing literal nonblank disambiguation policy.

The native editor preserves its own exact typed document (including whitespace,
paragraph and run styles), not the original HTML byte stream. Clearing an existing
ordinary typed Memo does not create a new record, delete the old record, or invent
a fallback title for display. The actual resolved title (including a numeric suffix)
is shown verbatim. Reopens, moves and private Notes copies preserve the separation
between stored list title and typed document. MNB1 uses a dedicated wire tag for
an erased Memo independent of title emptiness so older readers fail closed; the
new tag accepts only empty or canonical generated numeric suffix chains and an
erased typed document. Ordinary non-erased archives keep their original encoding. Folder and Checklist names,
fresh blank editors, damaged records and protected scopes are not relaxed.
[File-backed regression](../../tests/analysis/MemoClearSqliteProbe.java.in) and
[codec controls](../../tests/analysis/NotebookArchiveProbe.java.in) use synthetic data.
Official paired Android, IME, pixel and accessibility service comparisons are **NOT_RUN**.
