# M159–M161: selective local backup

**PROVISIONAL #14 / #31 / #33.** A private managed copy can include any nonempty subset of Home, Settings, Mimikko’s current still Home wallpaper and supported ordinary Notes. When loading a compatible local snapshot, select only present categories, review the affected items and confirm. Wallpaper uses the [app-owned still-image path](#wallpaper-only-current-home-picture). [Notes-inclusive copies](#notes-inclusive-private-managed-copies) are device-only; the independent [Notes-only MNB1 journey](notebook-backup.md) remains available. Neither is a legacy archive importer or a complete backup.

## Category evidence

- [L3 NewBackupActivity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity.smali#L919) rejects empty names and selections. The [initial name](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity.smali#L1153) uses a local timestamp. [Layout ay](../../archived/decoded/res/layout/ay.xml#L10) initially checks Home, Settings, Wallpaper and Notes. The [save task](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b.smali#L399) ORs **1, 2, 4, 8** respectively. These bits select categories, not personalization switches.
- [Layout bb](../../archived/decoded/res/layout/bb.xml#L13) has separate restore controls. [RestoreBackupActivity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity.smali#L1933) enables and checks Home, Settings and Wallpaper from the available mask. Notes also has a version-dependent path. The [restore task](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b.smali#L376) combines selected bits again. [Signed resource checks](../../tests/ci/test_reference_resources.py) compare ay and bb independently; they do not verify runtime masks.
- The [L3 manager](../../reference/source/def/MimikkoBackupManager.java) and [writer](../../reference/source/def/BackupImpl.java#L229) include wider database and preference groups. The local Home and Settings versions deliberately do **not** copy service or user preferences, arbitrary databases, images or notes. Do not import an original .shed archive, map classic bits to local switch bits, or assume one settings file contains every launcher control.

## Local contract

- [Picker and preview](../../app/src/main/java/com/android/launcher3/DesktopTools.java): default Home and Settings on, Wallpaper opt-in; never proceed with none. The [named copy form](#named-backup-creation) owns the output document. The [M160 panel](#restore-preview-and-result) reads and validates the selected local source before offering supported sections and requiring a separate confirmation.
- [Format](../../app/src/main/java/com/android/launcher3/DesktopSnapshot.java): without explicit native visual options or repeated app placements, both sections retain v1 byte-for-byte. Single-section v2 changes the version word to 0x4d4d4402 and adds one category byte before the v1 flags byte. Only **1** (Home, flags zero) and **2** (Settings, widget bit and pin count zero) are valid. Both retain the existing bounded fixed-width positions, duplicate checks and SHA-256 trailer. No category widening. A legacy settings-only file is 41 bytes. The checksum cannot authenticate a file. Component fingerprints can reveal which apps are pinned.
- [Apply](../../app/src/main/java/com/android/launcher3/DesktopStore.java): only Home resolves the current profile's individually pinned apps and reads a widget reminder. Still-pinned matches use the existing allocator. With no matches, Home alone shows a notice without an apply action. A widget reminder is shown only for a restorable Home scope. A mixed restore can still apply Settings without planning moves. No import of raw widget IDs, intents, folder contents, credentials or app data. Only Settings reads and writes the eight personalization switches and the [explicit native options](#native-settings-in-a-selective-copy). Compare the selected state again inside the same launcher transaction; settings, flags and eligible pin writes commit or roll back together. Shortcut pool and changes outside the selected scope are not overwritten. Only an explicit versioned saved Settings grid can change the selected profile; earlier copies or Home-only cannot.

### Repeated ordinary app positions in a selective Home copy

**PROVISIONAL #14 / #12 / #33, M159–M161.** The original
[accessibility Add action](../../reference/source/com/android/launcher3/accessibility/LauncherAccessibilityDelegate.java#L139-L159)
creates a fresh shortcut for an app and inserts it through the launcher model.
[MimikkoBackupManager.agr](../../reference/source/def/MimikkoBackupManager.java#L41-L45)
registers the native launcher database alongside other databases. These paths
support retaining distinct ordinary placements; they do not establish that our
local position-only format is an original archive or authorize copying the
original database.

The maintained Home copy previously required a unique component fingerprint.
Two eligible rows representing the same app (including a desktop and dock
placement) made the entire save fail. Reviewing an older, singleton copy could
also fail merely because the current Home contained both rows. The new
record retains each distinct occupied destination, not a single row per app.

**Local MMD18 (0x4d4d4412).** A repeated-only version requires at least one
repeated component digest, unique coordinates and 2–512 records. Its
explicit Home or Home+Settings scope, two-byte options mask with the same
ordered unsigned option values, optional selected grid ID (0 for absent),
flags, widget-notice bit and two-byte count precede the existing 35-byte
digest/page/x/y records. Records are sorted by unsigned digest, then
normalized page, x and y. SHA-256 bounds/integrity and the existing valid
position restrictions remain. Home-only drops all Settings fields. Older
MMD1–17 encodings and their rejection of repeated digests remain unchanged.
MMD19 and MMD20 use only the canonical MMD18 desktop child and the existing
MMD3 JPEG or MMD10 WebP child respectively, with the existing length and hash
scheme. The private MMD9 Notes wrapper retains its separate managed entry,
canonical category projection and external-decoder refusal.

**Review and apply.** Capture positions for all eligible distinct rows
without exporting native IDs, labels, intents, icons, local metadata or
other private data. On review, reserve same-component exact-coordinate
matches first, including customized rows. A unique remaining pair may move
while retaining its own metadata. Multiple remaining candidates must be
interchangeable from their local native metadata; a singleton with several
possible saved destinations must have the ordinary native default identity
witness before deterministic matching. Ambiguous customized assignments
cannot proceed as a Home restore; a separately chosen Settings-only restore
remains available. If fewer rows exist than saved positions, only actual
matched rows count; restore never recreates missing shortcuts. Extra current
rows, folder contents, widgets and protected role/profile rows remain outside
the matched move set.

The existing model-thread transaction rechecks the reviewed wire, every
eligible local identity and metadata, exact current placement, page topology
and grid state before writes, then verifies repeated row identity and
placement/readback before commit. The chosen-grid path uses the existing
combined allocation and commit; a conflicting fixed occupant is not
displaced to invent a saved placement. A failed or stale restore rolls back
and requires fresh review. No user app list, label, raw native row or icon
is serialized; component fingerprints retain the existing disclosure caveat.

[Verified, isolated host] Actual disposable file SQLite against the maintained
Java store (source/target 8) reproduced both parent failures and verifies
dock+desktop repeated save, review, move, restore and cold reopen. Controls
include exact customized no-op and unique movement, ambiguity refusal,
fewer/extra candidates, metadata and identity changes, rollback and failed
readback, grid change, protected role/profile/folder rows, and an older
singleton document against repeated current rows. The mixed shelf and private
Notes probes verify MMD18–20 canonical versions, 98 repeated JPEG projections,
malformed records, the 512-position bound and private MMD9 projections.
JUnit checks strict old/new decoding and canonical ordering. The adjacent
native M160 Activity scope compiles against API 35 with isolated peers.
Installed provider behavior, actual gesture/restart on Android, complete APK
and paired official 2.7.6 fidelity remain **NOT_RUN**.

### Native settings in a selective copy

**L3 source ownership, not installed parity.** M163 [writes the two integer
percentages](../../reference/source/def/DesktopSettingFragment.java#L47-L67);
M162 [reads/writes the drawer width](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/e.java#L54-L76).
M165 [reads its effect and companion-page switch](../../reference/source/def/ScrollSettingFragment.java#L37-L62)
and [writes the effect ID, not the dialog index](../../reference/source/def/ScrollSettingFragment.java#L89).
All use [SettingsUtils](../../reference/source/com/mimikko/common/utils/h.java), whose
[PreferenceUtils owner](../../reference/source/def/PreferenceUtils.java#L28-L32) is
`mimikko_sp`. The [backup manager](../../reference/source/def/MimikkoBackupManager.java#L47-L51)
registers that file; the [writer](../../reference/source/def/BackupImpl.java#L229-L243)
selects the registered settings group on bit 2. This does not authorize copying the
whole file. The companion-page **scroll switch** controls an animation on an existing
page; it cannot add, select or restore a character.

**Local v5.** Capture only explicitly held native settings, never render-time
defaults: Home icon and label 75–125%, drawer columns 3–5, scroll effect wire IDs
0, 1, 2, 3, 4, 7 or 8, and companion scroll false/true. After the v5 magic
(0x4d4d4405) come the category byte (Settings or Home+Settings), a nonzero
five-bit presence mask and one unsigned byte per present field in that order.
The flags, widget notice, placement count/records and integrity trailer follow
as before. Unknown bits, unsupported values and inconsistent lengths are refused.
No explicit fields means legacy encoding, not a v5 record of defaults. A v5
desktop plus a private still image uses a separate v6 envelope (0x4d4d4406)
with the v4 length/integrity scheme; v4 never admits v5 children and vice
versa. Projection drops all native fields when Settings is unselected.

**Ownership and confirmation.** M160 lists each incoming value and ignores
absent fields, even when the target has different choices or another valid
grid. Read-only preview captures only the selected fields; recheck those
fields in the pin/flags transaction. The native controls and secondary
hidden-picker width now use the same per-field launcher SQLite owner:
`desktop_options_v1`. Existing explicit launcher preferences supply a field
only while it has no row. A changed edit or restore writes the row first;
after commit the app retires that exact old key. An uncleared old key is
shadowed, never replayed over a row. The visual cache holds only rendered
state and is invalidated after commit. A slider pause saves only edited axes;
it cannot manufacture an unedited default. Restoring a saved default to an
absent target does record that explicit choice. Legacy files leave later
customization alone. Reselecting the same stored settings makes no row write or model reload.
A committed size change is delivered to the current Launcher model owner, even
if its Settings panel is gone. An already-resumed Home is reinflated without
rebinding the retiring hierarchy. A paused Home defers to its normal resume
and only the successor loads if the old hierarchy is still stale; if sizing
already matches, the ordinary scoped reload proceeds instead.
The v5 scalar contract reads no source grid, account data, shortcut pool, Notes or role state.

[Host SQLite controls](../../tests/ci/test_desktop_backup_topology.py) cover an
edit, capture, restore into a different grid with parked role rows, new edit,
cold reopen, malformed source preference, concurrent edits inside and outside
scope, no-op and transaction rollback after pin/flag/option writes.
[Codec and shelf controls](../../tests/ci/test_mixed_managed_backup.py) cover
31 native masks, seven projections, strict malformed values and v4/v6 envelope
separation. [Restore review](../../tests/ci/test_desktop_restore_panel.py)
and [choice controllers](../../tests/ci/test_layout_choices.py) are host peers.
The mixed-backup host test also executes the Launcher/LauncherModel refresh
methods at both resume/commit orders and with a retired owner.
On Android, verify both changed sliders on returning Home, drawer/prediction
width on remeasure, and transitions after ordinary pause/resume and cold
restart. Actual installation, device rendering, Android power-loss durability
and paired official M159–M165 comparison are **NOT_RUN**.

### Launcher Lab switches in a selective copy

**M166/K31/K35 → M159–M161, PROVISIONAL.** The [L3 Lab branch](../../archived/decoded/smali_classes3/def/axg.smali#L180)
writes both wallpaper-scrolling and light-wallpaper adaptation to the same
[mimikko_sp owner](../../reference/source/def/PreferenceUtils.java#L28-L32).
The [original list](../../reference/source/def/MimikkoBackupManager.java#L47-L51)
registers that file, and [BackupImpl](../../reference/source/def/BackupImpl.java#L229-L243)
selects its Settings group on bit 2. This is a source trace of both individual
keys and their selected group, not a transfer of the old shared preferences.

The private Settings copy now carries either explicitly stored Lab switch,
including explicit OFF. M160 names only present values before confirmation.
Home-only or Wallpaper-only copies do not read or change these choices. This
does not transfer the wallpaper, color hints, raw preferences or Home-key lock.
Older copies leave both Lab switches unchanged. The existing same-transaction
review/commit rechecks the selected values. Direct Lab controls and the existing
Home readers now use the current committed native option row. Until an exact
field has a row, the previously saved private boolean remains its fallback;
an abort leaves both prior values intact. The old API behavior of light
adaptation is unchanged; its stored value does not imply support below API 31.

Local desktop v7 (0x4d4d4407) has the same layout as v5, with native option
bits 32 (wallpaper scrolling) and 64 (light wallpaper), each one byte 0/1.
At least one of those two bits must be present for v7; v5 still rejects both.
A private mixed v8 envelope (0x4d4d4408) accepts exactly one v7 desktop child
and the existing v3 still-image child. Earlier v1–v6 bytes and envelope
boundaries remain unchanged. No legacy .shed reader, wallpaper permission,
or external wallpaper sharing is introduced.

[Verified, host] Disposable SQLite exercises read-only review, Settings-only
restore, cold reopen, stale review, legacy copy/old-key preservation and
rollback when the second Lab write fails. The existing shelf probe checks
127 option masks × seven projections, explicit OFF, malformed bits/values and
cross-version envelopes. Native M166 and M160 callback probes check independent
UI choices, failed write recovery, not displaying unselected or absent rows,
and no write from a retired control. Existing Home on-start/resume readers and
actual Android wallpaper/contrast behavior, wiring in a retained multi-window
visit, and paired 2.7.6 are **NOT_RUN**. Welcome replay cannot qualify this path.

### M167 Quick Menu settings in a selective copy

[Verified, L3 static] [QuickMenuSettingFragment](../../reference/source/def/QuickMenuSettingFragment.java#L205-L232)
writes the New animation speed, Old/New type and New app-name visibility.
[axj](../../archived/decoded/smali_classes3/def/axj.smali#L287-L355) identifies
their exact keys and defaults (0, 1, true respectively). The
[shared settings owner](../../reference/source/def/PreferenceUtils.java#L23-L32)
is mimikko_sp; [MimikkoBackupManager.ags](../../reference/source/def/MimikkoBackupManager.java#L47-L51)
registers it and [BackupImpl](../../reference/source/def/BackupImpl.java#L229-L243)
writes that group for Settings bit 2. This is source evidence for the three
settings, not authorization to copy the donor preferences file.

[Provisional] Set New to high speed with app names hidden, change to Old,
create a Settings copy, change the menu again and Restore from M160: the
review must show each saved field even when New's choices are currently
dormant. Old controls ignore the saved New speed and labels; switching
back to New uses the restored values. Direct M167 edits and backup apply
use the same native desktop option transaction. Legacy local menu
preferences fill an absent field only; invalid values cannot enter a
snapshot. The historical non-one integer still renders Old locally, while
an unavailable/wrong-type value retains the safe fallback. Valid edits
may repair an individual legacy field. Defaults are not captured unless
explicitly saved. A failed or stale review cannot consume or overwrite
another menu edit; a retained choice dialog rechecks its current option
and mode in the native transaction. Native committed rows shadow the old
keys, which retire only after a successful commit. No menu item identity,
tip state, role access, private data, unrelated preferences or providers
are exported. Home-only restores and earlier formats do not acquire
authority to edit menu choices.

Local v12 (0x4d4d440c) extends the previous desktop layout with an
unsigned 16-bit presence mask: 128 type (0/1), 256 speed (0–2) and 512
show names (0/1), with one byte per present valid value in bit order. At
least one of these three bits is required for v12. Earlier v5 and v7
retain their original one-byte masks and canonical signatures. Mixed
v13 (0x4d4d440d) accepts only v12 desktop plus the existing v3 picture;
v14 (0x4d4d440e) accepts only v12 desktop plus the existing v10 WebP
picture. Neither widens the prior JPEG/WebP envelopes. The private
Notes v9 envelope continues to validate its scoped canonical desktop
child and cannot enter an external ordinary reader. The ten-option
desktop's maximum body increases by precisely the new mask/field
bytes; the old desktop label bound remains unchanged. This is not a
legacy .shed reader or migration of raw settings.

[Verified, host] The production store [file SQLite controls](../../tests/ci/test_desktop_backup_topology.py)
reproduce the previous loss of New's stored choices while Old is active,
and now exercise actual menu readers/writers, capture, cold reopen,
Old→New→Old, unedited defaults versus explicit defaults, malformed
legacy values, stale review, direct edit failure and rollback of a
third-field write. The [M160 panel](../../tests/ci/test_desktop_restore_panel.py)
shows present menu values while excluding missing fields; the
[M167 visit probe](../../tests/ci/test_quick_menu_catalog_visit.py)
checks retained and stale selectors and refused edits. The [mixed codec
probe](../../tests/ci/test_mixed_managed_backup.py) checks 896 new
menu-bearing masks × all seven ordinary projections (in addition to
the prior 127-mask suite), fixed version bytes, strict invalid values,
envelope substitutions, maximum record and shelf round trips. The
[Notes envelope probe](../../tests/ci/test_managed_notes_envelope.py)
also exercises both new mixed envelopes with Notes on the private
path and prevents re-labeling as older versions. Actual installed
M167 animation/labels, retained native Android windows, storage
across real device process death and paired official 2.7.6 remain
**NOT_RUN**.

### M163 selected grid in a selective copy

[Provisional] The [original K41 Settings evidence and model transaction](desktop-grid-recovery.md#chosen-m163-grid-in-a-selective-settings-copy-m159m161)
qualify the actual stored grid ID in a named Settings or Home+Settings copy.
MMD15 (0x4d4d440f) requires the category Settings or Both and exactly one
canonical ID 1–6 after the unsigned 16-bit existing option presence mask
and its values (which may be absent/zero mask). The flags, widget advice,
positions and digest follow unchanged. Older single-byte and menu masks
remain byte-identical; selecting Home only drops the grid ID. MMD16
(0x4d4d4410) contains only a complete MMD15 desktop and MMD3 image. MMD17
(0x4d4d4411) contains only MMD15 desktop and MMD10 WebP. Neither widens an
older envelope or changes the private MMD9 Notes boundary. Existing child
category and canonical byte checks continue to apply. The new maximum
desktop body grows by exactly one grid-ID byte above the v12 bound.

The M160 review shows the incoming profile and reflow warning, then
rechecks current compatible native profile/viewport, exact layout and
topology on the model worker. Geometry migration, rank/item changes,
eligible Home matches, selected marker and options are one durable
transaction. Existing unmatched, folder-child, dock, widget and typed-role
ownership remains local; overflow uses the existing allocator without
invented default or reseed. A stale or incompatible restore commits none of
these. The current Home publishes the profile only after that commit and
recreates if necessary; wallpaper/Notes remain their separately reviewed
transactions. No target grid is implied by an older copy or an absent
marker. Installed and paired 2.7.6 remain **NOT_RUN**.

### Combined managed copies

Home, Settings and Wallpaper can be saved together with one name in the private
shelf. The existing Home/Settings defaults do not implicitly collect a wallpaper.
Wallpaper capture requires the same current app-owned still image receipt as
v3. Capture failure publishes nothing; no silent downgrade to a smaller copy.
Notes can also be explicitly selected for the [private managed route below](#notes-inclusive-private-managed-copies), with its own count preview and additive transaction. The earlier v1–v8 ordinary backup contract remains unchanged.

Desktop-only v1/v2 and picture-only v3 bytes remain unchanged. A combined
managed v4 record (0x4d4d4404) has two bounded lengths, one complete v1/v2
desktop payload, one v3 still-image payload, and a SHA-256 over the header
and both payloads. Nested bundles, swapped/extra components, trailing bytes
and invalid checksums fail. Digests detect damage, not authorship. Shelf labels
read only the bounded category header; preview and actions validate the full
copy. A record containing a picture cannot be exported, shared or imported
through an external file. This is not an original archive importer.

Selecting sections is read-only until a distinct confirmation. Both requested
destinations must finish previewing before the final action is offered.
When selecting both stores, the launcher transaction commits eligible desktop
rows first; only then can the still-image write run with its original reviewed
SYSTEM ID and an uninterrupted foreground window. If the wallpaper cannot be
confirmed after that transaction, the result names the desktop categories that
already committed. The app does not attempt cross-store rollback or a silent
retry. A process exit between destinations can likewise leave just the desktop
changes. Unselected categories are never restored.

[Host controls](../../tests/ci/test_mixed_managed_backup.py) exercise the seven
storage masks and their projections through a real temporary shelf. The
[panel controls](../../tests/ci/test_desktop_restore_panel.py) cover both preview
orders, canceled/stale review, single-use confirmation and partial results.
Android installation, actual wallpaper pixels, power-loss behavior and paired
official 2.7.6 fidelity are **NOT_RUN** for this integration.

### Ordinary Home ranks and a typed Companion page

This compatibility path is dormant independently of native Companion topology.
When the native reader is attached, its authoritative typed record supplies the
ordinary rank view: structural page 0 first, other ordinary pages in durable
rank order, and the typed role page excluded even when visible. A missing
typed record keeps the old behavior, including a numeric 1000 used by an
ordinary page. A malformed record must not fall back to this legacy path.

V1 (Home and Settings) and v2 (selected scope) keep their existing wire bytes
and ordinary-ordinal meaning; wallpaper v3 is unrelated. The desktop payload contains no role-page export. Scan and placement leave typed role pins and
widgets untouched; ordinary widgets still occupy their cells and can trigger
the existing reminder, without transferring a widget ID. Preview and restore
use committed, transaction-consistent topology. The restore rechecks the
ordinary screen list and typed revision before writing. A matched record whose
ordinal no longer has an ordinary destination is refused on a typed desktop
rather than being placed on the role or guessed onto another page. Legacy
desktops keep their existing missing-page placement fallback.

## Device backup list

[verified, static] The [pinned L1 reference](classic-reference.md#reference-pins) DEX confirms the [M159 list loader](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity.smali#L631-L714), [record selection](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity.smali#L1173-L1296) and separate [OPEN_DOCUMENT](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity.smali#L1075-L1142) flow. It enumerates its managed backup directory, not every document provider. The [M161 save](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity.smali#L800-L919) can use the app's managed location or Android's document destination.

[verified, source] In **Save a local snapshot**, **Save on this device** writes the selected categories and name to the app's private directory. The same serialized export job keeps the validated selection across rotation and does not retry on process loss. It verifies a temporary file using the existing codec before atomic publication, rejects existing names rather than replacing copies, and omits unfinished files from the list. **Backups on this device** refreshes when returning to the panel. An in-place successful restore updates the theme but retains the existing list and scroll state without a second disk read. Choosing a record validates it and enters the same category picker and explicit restore confirmation as an external file. Merely listing or opening a record never applies it. External save or load still uses the picker; no persistent document grants, new manifest permissions, snapshot format changes or original `.shed` imports.

[verified, host] The private shelf tests exercise reopen, ordering, duplicate preservation, interrupted or unrelated entries, damaged snapshots and invalid names and scopes. The changed activities and list compile against API 35 and linked resources with unrelated collaborators replaced by compile-only signatures. The previous dialog-based same-Activity probe qualified its own picker/confirmation path. The current panel and report use the [separate M160 controls](#restore-preview-and-result). [unverified] This is an app-private adaptation, not the historical shared location or sheet visual. Android and paired verification are NOT_RUN. Original storage semantics, wallpaper and notes remain open. See the managed sharing follow-up below. Uninstalling or clearing application data removes these copies; use an external document for retention outside the installation.

### Manage backups on this device

[verified, L3 static] A normal [row click](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/adapters/a.java#L269)
restores; a long press opens [actions](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity.java#L366).
When backup metadata cannot be decoded, the original hides restore and sharing
but still offers [removal](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity.java#L391).
These branches are evidence for interaction, not approval to remove any external file.

[provisional #14] Long-press a managed record to open the bottom actions
sheet. Its [original layout](../../archived/decoded/res/layout/cx.xml)
places a centered 24 sp record name above Restore, a divider, Share and
Remove in that order. The maintained sheet keeps those positions, the 28 dp
top inset and 60 dp minimum action height. It scrolls at large text sizes.
Unavailable copies instead show the original unavailable title and Delete
only. A private picture copy still cannot be shared. No original action art
is bundled, and the stock bottom-gravity window does not implement the
historical Support Design drag behavior.

Only the attached, focused row can open the sheet after inspection. Sheet
and confirmation actions require their exact live focused controls. Cancel
retires confirmation before dismissal; a queued button cannot approve it,
and a late dismissal cannot retire the next sheet. A corrupt regular record
can still be removed; it does not gain a restore shortcut. Restore keeps the existing category/apply confirmation.
Deletion is a separate explicit confirmation identifying the filename. It acts
only within the same private shelf and only on the listed record's no-follow
file key, modification time, size and in-process shelf revision. Losing the
record, replacing it or lacking a stable key fails closed and refreshes the list.
A different save or removal conservatively invalidates delayed selections.
This extra confirmation is a candidate safety choice; the original remove action
did not use this confirmation. Removal does not change the backup format,
restore data, active settings or external grants. If a confirmed deletion
finishes while the same shelf is paused, the visible shelf refreshes once on
return. A replacement owner loads the current list without replaying the
action.

[verified, host] The [private shelf test](../../app/src/test/java/com/android/launcher3/LocalBackupShelfTest.java)
uses synthetic root directories for valid/damaged records, stale replacement,
modification, disappearance and cross-shelf refusal. The [row action probe](../../tests/ci/test_backup_shelf_actions.py)
compiles the actual view and shelf and checks tap vs long press, bottom-window
position and original resource order, unavailable rows, covered inspection and
action callbacks, Cancel before a queued positive, late dismissal, stale
confirmation and successful exact removal. It uses disposable files and Android
API doubles, not an installed dialog. API 35 compilation of the real changed
view and its storage/share chain and AAPT2 layout/locale linking passed.

Android, actual OEM menu/accessibility behavior and paired M159 verification
are NOT_RUN; current Classic replay does not enter this list. On a disposable
installation with two synthetic copies, cancel deletion, remove only one copy,
and verify the other still opens the restore confirmation. Repeat on a corrupt
managed copy and after stale/changed storage. Never use real backups as test data.

#### Reconcile the same-started shelf after returning from the save form

[Verified, installed candidate observation] A private Settings-only save on the
isolated API 28 emulator published and decoded its exact selected fields, but
the underlying M159 Activity received one pause/resume and **no** stop/start.
The first listing generation remained unchanged; the empty shelf did not show
the confirmed copy until an ordinary shelf reopen. The [bounded native diagnostic
run](https://github.com/Mustayot/Mimikko/actions/runs/53287626981) reproduced this
without a second save or any other document access. This is candidate-only
evidence, not paired official parity.

[Provisional repair] Reconcile the list once on actual Activity resume, rather
than only on start. The same generation fence disables obsolete rows and
discards older listing callbacks; confirmed deletion invalidation coalesces
with the resumed listing. In-Activity restore return retains its existing
separate lifecycle. No save retry, fabricated row, extra grant, or change of
private scope is introduced. The [host case](../../tests/ci/test_backup_shelf_actions.py)
runs the exact Activity-resume route with real private snapshot storage,
out-of-order listing callbacks, duplicate refusal, covered restore, and
recreated owner. [Verified, installed candidate] On exact repaired source ae3b87da,
the [forward diagnostic](https://github.com/Mustayot/Mimikko/actions/runs/53288305971)
reproduced the parent host failure, passed the forward shelf probe and scoped
API 35 compilation, and installed the candidate on a fresh isolated API 28
emulator. The same child save returned to the same shelf with no stop/start,
one pause/resume, and exactly one new listing generation (1 → 2). The exact
Settings-only row appeared without reopening and its decoded bytes matched the
parent's valid synthetic copy. The 127 authoring and 22 cold-reopen assertions
also covered review cancellation, explicit restore, and dormant Quick Menu
options. No official APK was installed for this diagnostic; physical and
paired official 2.7.6 fidelity remain **NOT_RUN**.

#### Keep the shelf mounted after deleting a copy

[Verified, L3 static] [BackupListActivity.removeItem](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity.java#L397-L403)
updates the current list after a successful removal; [the adapter](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/adapters/a.java#L96-L100)
removes only the affected record.

[Provisional, M159] The managed shelf no longer blanks all visible rows
while reading the list after a confirmed removal. Existing buttons stay
mounted while the list is checked, but cannot act using their stale record
revision. The fresh list rebinds unchanged buttons to their fresh entries,
removes only absent rows, and creates a different button for a same-name
replacement. Initial loading, an empty shelf, and an unreadable list keep
their distinct notices. Exact Delete confirmation, Restore, Share, pause
and resume, store validation, and all file formats are unchanged.

The [host probe](../../tests/ci/test_backup_shelf_actions.py) uses real
temporary backup files and production view callbacks. It reproduces the
old detached-neighbor state before the read finishes and checks the same
buttons survive, actions stay inert during the read, a changed record does
not inherit the old button, and the newly bound button reads the right
record. Paused deletion and replacement Settings visits are covered
separately. Android scroll position, focus/TalkBack and paired 2.7.6 are
**NOT_RUN**.

### Share a managed backup

[verified, L3 static] [M159 actions](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity.java#L366)
hide both Restore and Share for unreadable metadata. Its [share handler](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/BackupListActivity.java#L405)
sends the current record's stream through the Android chooser. A normal tap
still goes to Restore.

[provisional #14] Long-press a valid managed row, choose **Share backup**, and
confirm the filename. The selected file's existing identity and decoded
snapshot must still match. Prepare one verified copy off the UI thread; a stale
record fails and returns a refreshed list. Share only the copy, using the
chooser's temporary read grant for that URI. The separate non-exported provider
has a root for staged copies only, not the managed shelf, photo cache or other
app data. No extra recipient, write, prefix or persistable grant. The copy is
the existing Home/settings selection, not a live export or original `.shed`;
it may reveal pinned apps. Restore and Delete keep their separate confirmations.

[provisional] Cancel before confirmation does not stage a copy. Back,
replacement and a paused owner cannot launch a queued chooser. A failed launch
reports failure and removes the unoffered copy. Once Android opens the chooser,
Mimikko cannot tell if the user canceled, selected an app or sent anything.
Return to the same list without claiming success or clearing the source. Do
not immediately remove a potentially in-use copy after opening the chooser:
at the next explicit share, remove staged cache copies older than 24 hours.
At most 16 recent copies can be staged. Android can also reclaim the cache.

[verified, host] The [row-action probe](../../tests/ci/test_backup_shelf_actions.py)
uses the actual list, shelf, codec, staging and chooser code with Android doubles
and disposable synthetic files. It covers consent, the selected stream and
read grant, corrupt and stale records, double confirmation, pause and failure,
retention and the exact non-exported manifest root. The standalone Home audit
requires exactly the existing workspace and camera providers plus the dedicated
backup-share provider. It rejects unexpected or exported providers, changed path
metadata, and extra or widened cache roots. Scoped API 35 compilation, isolated
EN/ZH resource link and 18 shelf/snapshot JVM cases passed.
[NOT_RUN] Full APK or Android grant delivery and recipient behavior, chooser cancellation on device and paired
official M159. No real backup or third-party app was read or sent. On an authorized
disposable installation, use a synthetic file and a local test receiver to
verify the stream and read grant, cancellation and unmodified source records.

## Restore preview and result

[verified, L3 static] On [M160 metadata completion](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity.java#L429), the original fills name and time, enables and checks only the categories admitted by its metadata and version, and reveals the start action. The [layout bb](../../archived/decoded/res/layout/bb.xml) and [restore task](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity.java#L684) separately present progress and a successful result. The original restart mechanism and legacy document format are not reused.

[provisional] **Settings → Backup and restore → a saved row or an explicit local document** now mounts a Restore screen in the same fixed settings toolbar. Managed rows pass their exact private entry, not a filename to re-resolve; replacing a row with a same-name backup invalidates the old selection. The private source presents its checked filename and file-modified time. The maintained document format does not contain the original name/time metadata, so an external document shows a generic source label and no invented timestamp. A validated snapshot reveals the selectable categories and progress; absent categories remain disabled. Back from Review preserves user choices without writing anything; Back or Done from the flow returns to the mounted backup list at its existing scroll position.

[provisional] Review takes a fresh read-only launcher preview. Only its matching explicit Restore action reaches the existing model-thread transaction, which rechecks local state and atomically applies the allowed scope. While that action is pending, Back cannot start another restore. Unreadable files show no choices; failed scans or writes return to the choices and require another review. Completion is shown only after the transaction and names the actually restorable sections. Widget rebinding advice is shown only when Home was restored. Rotation/process recreation intentionally does not reopen a selected source or replay an accepted write; revisit the Backup list. External desktop-only restore still grants no document retention or remote restore.

[provisional] Cancel, Back from loading, or destruction retires that Restore page's one inspection. A queued abandoned load does not open its source; an active document-provider read receives a cancellation signal and its open stream is closed off the UI thread. A provider that ignores cancellation cannot update the retired panel. This does not cancel an explicitly confirmed model write or change the storage and reader boundaries.

[verified, host] The [panel probe](../../tests/ci/test_desktop_restore_panel.py) runs the real native panel state and maintained snapshot codec against Android/model signatures, checking category gating, no-match and partial matches, retained choices, stale responses, a single apply, failure, completion and malformed input. Blocking host doubles separately exercise cancellation before dispatch, during provider open, and during a pending stream read, including late-result suppression and a valid private stream. The [managed-record probe](../../tests/ci/test_backup_shelf_actions.py) confirms that a previously selected record cannot read its same-name replacement, alongside save/share/delete controls. Neither probe installs an APK, tests Android task/rotation or proves official 2.7.6 visual parity. The M160 acceptance on an approved disposable target is still NOT_RUN.

### Keep the restore action outside the backup review's scroll

**PROVISIONAL M150 → M159 → M160 (#14/#33).** The [L3 restore layout](../../archived/decoded/res/layout/bb.xml#L4-L24) puts the backup metadata and categories in a scroll, a separate action at bottom/end, and progress in the centered status area. [Actual result handling](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity.smali#L1243-L1325) hides the configuration and start action during the result. The previous maintained panel put all of its review and action views in the owner's Settings scroll. A long list could scroll the applicable action off screen, and replacement of an options/review body could inherit the old scroll position.

The same private M160 visit now mounts an exclusive viewport beside the retained Settings/backup-list scroll. Its options and read-only review stay scrollable; the current text actions remain visible at the bottom. Loading, checking, writing and genuine result states use the centered status area. Each body replacement begins at the top. Review and Restore remain separate; no inspection, apply, failure, wallpaper, document or owner callback is moved to a different authority. Leaving removes that page before restoring the same list and scroll position. The separate confirmation and explicit Done, supported snapshot scopes, native text actions and no original artwork or restart remain maintained differences; L1 defaults/visuals UNKNOWN.

The [M160 host probe](../../tests/analysis/DesktopRestorePanelProbe.java.in) reproduces the scrolling-action defect on exact parent `4f1a295b` and checks separately visible actions, the same categories/warnings, reset viewport, centered progress, old callbacks, Back/Cancel, distinct apply, failure/partial result and exactly one completion. The RTL/narrow viewport layout, installed TalkBack or Android focus, a real managed backup/restore flow and paired 2.7.6 are **NOT_RUN**. The Classic replay only covers first-run entry; on isolated Android, choose a synthetic populated backup and open Review with large text, scroll the details while keeping Restore visible, and verify Back returns to the same shelf position without a write.

## Named backup creation

[PROVISIONAL M161, #14/#31/#33] **Desktop settings → Backup and restore → Save a local snapshot.** A separate, private form starts with the source `yyyy-MM-dd HH.mm.ss` timestamp, cursor at the end, and Home and Settings checked, Wallpaper unchecked. Edit the name before choosing a destination. The [original confirmation](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity.smali#L800-L920) validates name and category and passes a chosen name to the file operation. The [document handoff branch](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity.smali#L850) uses a temporary grant. The separate [device destination](#device-backup-list) is app-private instead of the original public directory. The candidate additionally rejects whitespace-only, path-like, malformed or oversized names. The safe name stays literal and suggests `.mmd` to Android (not an original `.shed` file); the provider owns the final title.

- The confirmed name and category mask are independent of later draft state. Disable repeat launch while waiting, and reject unmatched or already-consumed results. Ordinary cancellation, picker failure, an invalid destination or an export error leaves the existing draft available without auto-retrying. The name is part of the destination filename, not the snapshot payload. No separate name preference is written.
- Once the output is selected, create and close it, reread through the existing codec and compare it to the expected snapshot before automatic return. Keep the currently running job across configuration changes and report its result only to the attached owner. A retained job takes precedence over an older picker Bundle and keeps the confirmed draft and consumed request code; a failed write releases the stale pending state. If the form returns after process loss without that job, explicitly report the unknown result and do not retry. A provider may leave a partial new file; never delete it automatically. Legacy desktop-only bytes and grants are unchanged.
- [Verified, isolated] The preimage still opens only the category dialog instead of the named child. Candidate: 11 JVM tests and 247 route, SQLite and generated-provider controls through production settings/form/store/codec. Verified each mask, exact typed filename and picker request, cancellation, stale or repeated results, rotation before/during/after write completion, process-cut recovery, refusal/interruption and valid-but-different readback. Restore still requires a separate confirmation and creates no document. A pinned resource link and API 35 compile of the settings/form slice also passed.
- [NOT_RUN] Full app build/lint, actual Android document providers, device geometry/IME, process behavior and official comparison. Classic replay covers M46 entry, not this settings flow. This historical form probe did not exercise the newer device list. Original provider choice, wallpaper/notes, version metadata and visuals remain gaps.

## Wallpaper-only current Home picture

[Verified, L3 static] M161 contributes a separate Wallpaper bit 4.
[The original still-image branch](../../reference/source/def/BackupImpl.java#L262-L279)
includes the current wallpaper; [the restore handoff](../../reference/source/def/BackupImpl.java#L789-L811)
sets the system Home wallpaper. Original wallpaper preferences and further
managed files are not included in this port.

[Provisional] **Settings → Backup and restore → Save a local snapshot → Wallpaper**
saves a named copy **on this device** from Mimikko's own bounded JPEG, and only while
Android reports the exact still-current public SYSTEM ID acknowledged by Mimikko.
This is the accepted source image, not a read of Android's rendered or cropped
pixels. An external wallpaper, old records without that receipt or unsupported
files do not become backups. A successful app-managed wallpaper write holds at
most one private source; the backup itself is created only on direct Save.

Open the named shelf row for M160 review. A separate Restore confirmation applies
the captured image via SYSTEM only, with no LOCK request and no desktop database,
wallpaper slots, cursor or schedule changes. Platform policy, reviewed SYSTEM ID,
foreground window and device lock are checked before the platform call.
Reading the public ID and setting the image are separate Android calls, not
an atomic compare-and-set. A positive SYSTEM acknowledgement retires the
previous scheduled-slot receipt, without changing its deck, cursor or any
slot's identity. The next eligible Weekly or Rotating visit can actually set
the selected image instead of suppressing it. A refused or unknown restore
preserves the previous receipt. Failed durable retirement is fenced across
reopened stores in the same process; only a successful disk retirement is
restart evidence. Back and Done return to the same list. File v3 is
Wallpaper-only and bounded; Home/settings v1/v2 are unchanged.
External document import, export and managed sharing do not admit this scope;
explicit private deletion still works. No legacy format, remote or media access
was added.

[Verified, host] The baseline publication had no app-owned backup receipt.
The [store and connected backup probes](../../tests/ci/test_wallpaper_slots.py)
run the actual capture, shelf, reopen, codec, stale review, lock and SYSTEM-only
setter with temporary files and recording Android doubles, alongside the
[M160 panel](../../tests/ci/test_desktop_restore_panel.py) and
[M159 no-share shelf](../../tests/ci/test_backup_shelf_actions.py) controls.
The scheduler regression reproduces A → B → restore A → eligible B for
both modes, including a rotating cursor retired after B was acknowledged,
a reopened store, a blocked receipt write/removal and refused restores.
Installed Android effects, process lifecycle, accessibility and paired official
2.7.6 are **NOT_RUN**.

## Checks

- [JVM codec controls](../../app/src/test/java/com/android/launcher3/DesktopSnapshotTest.java): v1 digest and round-trip, both v2 masks, no empty, wider, contradictory, unknown, duplicate, truncated or oversized records. Recomputed checksums do not bypass structure checks.
- [Verified, isolated] Production tools, store, codec, layout and grid against temporary recording Android APIs and synthetic SQLite tables. Saved all three scopes, restored subsets, rejected empty, duplicate or canceled picker results, stale pin identity and stale settings. Settings worked without launcher-app resolution. A missing pin in Home-only v2 or selected from v1 originally allowed a misleading success. Both now give a no-match notice, with and without a widget reminder. A mixed selection still applies Settings. SQL triggers aborted the second pin update and the settings write after pin moves. Both rolled back, preserving flags, prior positions and a widget sentinel. Checked short, interrupted, denied and file-scheme outputs. Writing unselected settings, ignoring stale state, omitting readback or committing failed moves each failed controls.
- [NOT_RUN] Android, actual document providers, process death, storage exhaustion and official comparisons. On a disposable target, repeat each selection with small screens and large fonts, rotation during the picker, cancellation at every prompt, short writes, interrupted restore, changed pins or flags before confirmation and a widget requiring fresh consent. Confirm a device record on a populated list and an external settings document on an empty list; without reopening the panel, verify the same list or empty notice is still visible and the restored theme is applied. Reopen to verify only the confirmed categories changed. Reference list controls, storage semantics, visuals, wallpaper, notes and broader data remain open.

## Notes-inclusive private managed copies

**PROVISIONAL M159–M161 / #14 / #33.** The original M161 [layout ay](../../archived/decoded/res/layout/ay.xml) checks all four categories and [save task](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b.smali#L399) ORs Home=1, Settings=2, Wallpaper=4 and Notes=8. The original M160 [restore layout](../../archived/decoded/res/layout/bb.xml) gates Notes on metadata/version and its [task](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b.smali#L376) combines selected bits again. On the exact parent 210c675/dcb4667 tree 632d0a0, the actual M161 mask method returned 0–7 for all eight Notes-inclusive choices and the Notes checkbox was disabled.

The candidate restores the connected four-category **Save on this device → M159 shelf → M160 Review → explicit Restore** journey. Home and Settings retain the maintained initial defaults; Wallpaper and unencrypted Notes remain opt-in rather than silently collecting private content. Notes-inclusive creation reviews the actual ordinary folder/memo/checklist counts, warns that the copy is unencrypted and private, and requires a distinct Save. The Planner records its exact lock revision; any protected entry, a created-and-removed lock since review, missing data, invalid ancestry/size, or an interrupted owner refuses the Notes-inclusive save without silently omitting selected categories. No authorization challenge or protected content is exported.

The maintained MMD9 envelope (not the original .shed format) contains a canonical existing v1–v8 desktop/wallpaper child if selected and a validated MNB1 ordinary Notes child. Lengths, scope bits, child structure and the outer SHA-256 are bounded and checked. MMD1–8 remain byte-identical. Notes-inclusive copies live in a fixed noBackupFilesDir root separate from the existing ordinary filesDir shelf, with one managed name namespace and exact record identities. An advisory shelf header never authorizes a restore or reveals Notes text; explicit inspection validates the whole record. The ordinary/external decoder rejects the private signature without consuming its payload; a Notes-inclusive row offers Restore/Delete only, never general Share or a document destination. The independent Notes-only document flow is unchanged.

M160 reviews every selected component before enabling Restore. Notes review shows counts and fresh category wrapper names, not stored text. On confirmation, eligible Home and Settings commit first, Wallpaper second if selected, and ordinary Notes are added as new copies last using the existing stale/capacity/depth-checked one-use SQLite transaction. Selecting Notes alone works. Back/Cover before admission retires the Notes review; a covered or detached reader cannot start another private inspection or restore automatically. An already admitted atomic file move or local transaction may finish. These are **separate stores, not a cross-store transaction**: a subsequent failure retains earlier successful categories, lists those confirmed commits, and never silently retries or rolls them back. The Notes transaction itself rolls back on insertion failure and never deletes or replaces existing entries or changes Notebook protection.

[Verified, isolated] The [actual native M161 form](../../tests/ci/test_managed_notes_creation.py) passes 50 controls for all 16 mask states, explicit review/save, stale callbacks, lock/failure, cover/recreation and two reopened private scopes. The [envelope](../../tests/ci/test_managed_notes_envelope.py) passes 542 controls; [exact Planner owner and dual private shelf](../../tests/ci/test_managed_notes_owner.py) pass 34 and 103 controls. The [real SQLite probe](../../tests/analysis/run-notebook-backup-store-probe.py) retains 37 prior controls and passes 30 additional owner/cancel/stale/transaction rollback/additive-reopen checks, with synthetic data only. [M159 list/actions](../../tests/ci/test_backup_shelf_actions.py), [M160 panel/inspection](../../tests/ci/test_desktop_restore_panel.py), and [exact native dispatch/retained save](../../tests/ci/test_mixed_managed_backup.py) retain prior ordinary controls and add private rows, Notes-only, all eight Notes-inclusive scopes, the full review barrier, one dispatch, ordered commits and honest partial outcomes. The [scoped Android SDK compilation](../../tests/analysis/run-managed-backup-api-probe.py) passes against API 35; unrelated platform services are compile peers. No actual provider, Android install, process-death recovery, accessibility or paired official M159–M161 comparison was run. Legacy formats, protected/authenticated Notes, nonordinary content and cross-store atomicity remain unavailable.
