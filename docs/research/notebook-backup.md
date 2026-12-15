# M159–M161: Notes-only backup copies

**PROVISIONAL #14/#33.** This is separate from DesktopSnapshot v1/v2.
It does not decode or import original `.shed` archives, expose locked
or authenticated Notes, or claim mixed-scope transactional restore.

## Original scope

- In [M161 `ay`](../../archived/decoded/res/layout/ay.xml), the Notes
  checkbox `fo` (`@string/er`, 备忘录) is initially checked. The same
  control starts disabled and unchecked in [Restore `bb`](../../archived/decoded/res/layout/bb.xml).
- Tracked [NewBackupActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity.java)
  validates the name and selected sections, offers `CREATE_DOCUMENT`
  for an explicit destination, and sets bit 8 when Notes is checked.
  [RestoreBackupActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity.java)
  enables Notes when metadata includes bit 8, except v1 required both
  Home (bit 1) and Settings (bit 2). That format and its wider data
  ownership are not inferred from the checkbox.

## Connected local path

Open **Backup and restore → Notes backup and restore**. **Save Notes
backup** takes a consistent snapshot of the ordinary Notebook, shows
folder/memo/checklist counts and warns that the copy is unencrypted.
**Choose a new document** invokes the normal system create flow. The
provider controls local-only presentation. The app requires a writable
regular, seekable, empty file, locks it before the check, never opens
a descriptor in truncating mode, and verifies exact readback. Cancel
writes nothing. The app does not delete an incomplete provider file.

**Open Notes backup** opens only a user-selected external document
read-only. A separately versioned Notes-only MNB1 payload is capped at
2 MiB, with bounded rows, hierarchy and fields, strict UTF‑8 and a
corruption checksum (not authentication). Preview shows counts and
generated destination folders, not note bodies or filenames. Only
**Restore as new copies** writes; it compares the previewed Notebook
generation and current room in the same SQLite transaction. It inserts
fresh IDs and category folders and never updates or removes an
existing row. Confirmed failure does not justify an automatic retry;
after interruption check Notebook or the new document first.

Ordinary v8 folders, inert memo text/formatting and checklist text/order/
completion are supported. Imported copies get fresh modification times
and checklist layouts reflow; no raw SQLite database, settings, dates,
alarm data, lock metadata, credentials or timestamps enter the format.
The store refuses unknown schema versions and holds no persistent
provider grant. Existing Home/Settings documents and the managed shelf
are unchanged. Typed archives can be untrusted; restore only files you
know, using the visible count and destination confirmation.

## Verification boundary

The synthetic [codec probe](../../tests/analysis/run-notebook-archive-probe.py)
covers round trip and strict data rejection. The
[SQLite store probe](../../tests/analysis/run-notebook-backup-store-probe.py)
uses a disposable database to check stale refusal, transaction rollback,
new folder and record identity, and reopen. Android document provider,
real Android behavior and paired official visuals remain **NOT_RUN**.
Do not exercise this feature on personal Notebook records when qualifying
the new route.
