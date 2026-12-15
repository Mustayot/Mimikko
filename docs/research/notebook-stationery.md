# P5 notebook stationery

**PROVISIONAL #14/#33.** Home Notes drawer and ordinary Notebook share an offline
choice with the maintained M252 note and M258 to-do editors. Android and official
interaction **NOT_RUN**. No effect on Home wallpaper, planner reminders, note text,
folder state or accounts.

## Reference

- [NoteListFragment.aoP](../../reference/source/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.java#L793-L834)
  stages a letter in a chooser and applies only on positive confirmation.
  [The presenter](../../reference/source/com/mimikko/mimikkoui/note/ui/list/b.java#L284-L288)
  passes the confirmed ID to its preference owner and rebinds the current paper.
  [bas](../../archived/decoded/smali_classes3/def/bas.smali) supplies default ID
  10000; [bay](../../archived/decoded/smali_classes3/def/bay.smali) reads and writes
  letter_id in the notebook preferences. No per-document mapping is inferred.
- [NoteEditFragment](../../reference/source/com/mimikko/mimikkoui/note/ui/edit/NoteEditFragment.java#L90-L91)
  and [NoteTodoFragment](../../reference/source/com/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment.java#L176)
  independently read the same setting for their new surfaces.
- Pinned [L1](classic-reference.md#reference-pins) file digest matched. Using AAPT2
  2.19-12782657, resource ID 0x7f150014 pointed to the official stationery XML.
  All 22 ordered entries and all their attributes matched the frozen
  [L3 XML](../../archived/decoded/res/xml/u.xml). The three ordinary color-backed
  rows are Default / Pink / Blue (10000/#FFFFFF, 10001/#FFE5E5, 10002/#CAE8FE).
  Ten other type-0 rows use images; nine type-1 rows are membership entries.
  The name of some free resources contains "vip"; that is not their entitlement
  classification. The three colors are the strict ordinary subset; patterned
  and membership availability is not fabricated. This is static resource
  agreement, not proof of L1 access, layout or behavior.

## Local contract

In the [Home Notes drawer](notes-drawer-recovery.md) or the ordinary Notebook, tap
**Choose stationery** during ordinary browsing (not search or Move). The
[secure native dialog](../../app/src/main/java/org/mimikko/launcher/planner/NotebookPaperPicker.java)
presents the three color swatches with selected-state radio controls. Cancel and
untouched confirmation perform no write. A valid changed confirmation includes
a compare with the opening preference and one successful private commit before
refreshing the Notebook canvas. The same color is read when opening either
editor or remounting the notebook. Browse path, editor contents, FAB choice,
alarms and launcher theme are untouched.

Unavailable or malformed read data renders the original default without
rewriting it. A changed snapshot, closed pane or obsolete dialog cannot write.
A failed commit restores the prior memory value, attempts a private rollback,
and shows failure or uncertainty. No data durability is asserted for interrupted
platform writes. Reopening the chooser starts fresh; it does not preserve
an unconfirmed choice across activity recreation. The radio list and painted
content area are native adaptations, not equivalents to the original grid,
tab layout, sheet thumbnails or patterned backgrounds. No archive image,
membership request or remote store is bundled by this change.

## Checks

The API 35 Java slice and focused AAPT2 bilingual resource link are host-only.
[NotebookPaperTest](../../app/src/test/java/org/mimikko/launcher/planner/NotebookPaperTest.java)
uses independent memory/disk doubles for defaults, cancellation, cold read,
concurrent sheets and failed write with rollback. The
[host UI checks](../../tests/ci/test_notebook_stationery.py) exercise the actual
picker callbacks and independently check the real Notebook and editor bindings.

On a disposable product build: P5 → Pink → Cancel; verify Default is unchanged.
Select Blue and confirm from inside a nested folder; verify the note and to-do
bodies open in Blue, and Back returns to the same folder. Reopen via Desktop tools,
check both bodies again, return Home and cold reopen P5. Change the setting back
to Default, and check that the planner list outside Notebook and Home wallpaper
never adopt the paper. Confirm screen security and readability with enlarged
text, IME, touch and TalkBack. No existing M46 replay checkpoint covers this route;
paired 2.7.6 render and runtime remain separate.
