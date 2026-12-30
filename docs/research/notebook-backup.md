# M159–M161: Notes-only backup copies

**PROVISIONAL #14/#33.** This independent Notes-only MNB1 journey remains separate from desktop documents. The [Notes-inclusive private MMD9 device backup](selective-snapshot.md#notes-inclusive-private-managed-copies) reuses the same ordinary Notes codec and one-use additive restore, without exposing it through the general desktop document or share route. Neither path decodes original `.shed` archives, admits protected/authenticated Notes, or claims cross-store transactional restore.

## Original scope

- In [M161 `ay`](../../archived/decoded/res/layout/ay.xml), the Notes
  checkbox `fo` (`@string/er`, 备忘录) is initially checked. The same
  control starts disabled and unchecked in [Restore `bb`](../../archived/decoded/res/layout/bb.xml).
- Tracked [NewBackupActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity.java)
  validates the name and selected sections, offers `CREATE_DOCUMENT`
  for an explicit destination (see the [exact Android dispatch](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity.smali#L850-L872)),
  and sets bit 8 when Notes is checked.
  [RestoreBackupActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity.java)
  enables Notes when metadata includes bit 8, except v1 required both
  Home (bit 1) and Settings (bit 2). That format and its wider data
  ownership are not inferred from the checkbox.

## Connected local path

Open **Backup and restore → Notes backup and restore**. **Save Notes
backup** snapshots the ordinary Notebook and shows folder/memo/checklist
counts. **Save on this device** creates a separate, unencrypted copy in app
storage excluded from Android automatic backup. Cancel writes nothing.
A new private slot is reserved for every device save; the app verifies
the staged bytes before an atomic commit in that slot. Device save opens
no external destination or preexisting copy. A full shelf refuses a new
copy and never evicts a saved one.

**Save to a file** is a separate explicit choice in that same count-only,
secure confirmation. It offers Android's system `CREATE_DOCUMENT` picker
with an editable `Notes.mnb` suggestion and the same generic MIME type as
Notes Share, not the original `.shed` type. Only the exact current visit and one
matching write-granted external document can receive the already reviewed
MNB1 copy. No URI, contents, success, or request is retained for replay after
recreation; a new attempt requires another user choice. The document is
unencrypted and outside Mimikko's private shelf. No provider receives
backup data merely by opening the picker.

Android 15 [delivers pending Activity results before resume](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/app/ActivityThread.java#L5295-L5299).
The picker round trip keeps one reviewed result in memory, without opening the
file until the same attached, visible Notes page is resumed and focused.
An ordinary cover, focus loss or owner detach retires active export before it
can hand off any further chunks or show a late success. A later provider
return cannot reuse that authority. Bytes from an already-issued write
cannot be recalled. The exact Notes page receives the platform
[window-visibility callback present on API 27](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-8.1.0_r1/core/java/android/view/View.java#L12132-L12152);
the same fence does not depend on the API 34 view-tree listener.
Provider I/O holds no Notebook monitor; the existing
lock revision and output owner are rechecked before open, after a blocked
return and at write boundaries. A file failure does not delete or retry the
user-selected destination. Android may leave an empty or unfinished document;
the checksum still rejects a partial copy. No legacy format, mixed-scope
archive, implicit destination, new permission or retained grant is added.

Saved copies are still listed after reopening the app. **Review for restore**
reads a saved copy; **Delete saved copy** requires confirmation and removes
only that managed file, never any Notebook entry or separately shared copy.
**Share unencrypted copy** is optional: it stages a separate verified cache
file and opens Android's chooser with one read grant through the existing
private backup provider. Mimikko does not pick a recipient, touch the managed
file through the provider, or save into another app's documents. The receiver
controls what it does with the copy. Uninstall removes the managed shelf.

**Open Notes backup** reads only one user-selected external document
read-only. A separately versioned MNB1 payload is capped at 2 MiB, with
bounded rows, hierarchy and fields, strict UTF‑8 and a corruption checksum
(not authentication). Preview shows counts and generated destination
folders, not note bodies or external document filenames. The existing codec
limits each path to depth 32 including a terminal item. Preview rejects input
that would exceed 32 after adding one managed copy folder per used category;
the same projected-depth check is repeated in the confirmation transaction.
A valid depth-32 file can be read as MNB1, but cannot be restored under an
additional wrapper. A depth-31 file is eligible and its restored copies can
be exported at depth 32.

Only **Restore as new copies** writes to Notebook. It checks the previewed
generation and capacity in the same SQLite transaction, then inserts fresh
IDs and category folders. It never updates or removes an existing row. A
confirmed operation may finish while the user leaves the screen, but there is
no automatic retry. After interruption, check the saved copies or Notebook
before trying again.

Ordinary v9 folders, inert memo text/formatting and checklist text/order/
completion are supported. Imported copies get fresh modification times
and checklist layouts reflow; no raw SQLite database, settings, dates,
alarm data, lock metadata, credentials or timestamps enter the format.
The v8 to v9 migration adds only an alarm vibration flag, which is not
part of the archive. The store accepts only v9 and holds no persistent
provider grant. Existing Home/Settings documents and the Desktop backup
shelf are unchanged. Notes file output retains the maintained MNB1 format
and requires the native write grant for that one device-selected document;
it is not official storage-picker or archive parity. Typed archives can be
untrusted; restore only files you know, using the visible count and
destination confirmation.

## Verification boundary

The synthetic [codec probe](../../tests/analysis/run-notebook-archive-probe.py)
covers round trip and strict data rejection. The
[SQLite store probe](../../tests/analysis/run-notebook-backup-store-probe.py)
uses a disposable database to check stale refusal, rollback, fresh IDs,
a depth-31 → depth-32 saved/copy round trip and refusing a depth-33 result
without writes. The [managed-file probe](../../tests/analysis/run-notebook-backup-files-probe.py)
checks equal-byte private saves, a bound without eviction, cold re-list,
explicit exact-slot deletion and the separately cached chooser's read-only
grant with host doubles. The [owner probe](../../tests/analysis/run-notebook-backup-owner-probe.py)
checks import cancellation, result ownership, preview confirmation and no
unfocused chooser launch. The [file-output probe](../../tests/analysis/run-notebook-document-output-probe.py)
exercises the exact system-picker request, write grant and URI admission,
current result in either resume/focus order, Cancel-before-dismiss, late
locks, focus/window/owner loss during provider open and active writes, stale
success and a synthetic round trip of the reviewed bytes. The import's
read-only controls remain separate and unchanged. No actual external
provider or recipient was contacted. The existing hosted fixture does not
cover Notes document picking; real Android Save/Open/Share, provider grants
and paired official visuals remain **NOT_RUN**. Qualify only on synthetic
records.
