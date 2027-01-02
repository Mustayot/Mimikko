# Desktop grid choices (M163)

Provisional [#12](https://github.com/Mustayot/Mimikko/issues/12) and [#14](https://github.com/Mustayot/Mimikko/issues/14). Reference: L3 v19. Official 2.7.6 observation and Android device qualification **NOT_RUN**.

## Recovered behavior

- L3 [axd](../../archived/decoded/smali_classes3/def/axd.smali#L53-L105) ignores the checked choice or a negative selection; otherwise it writes K41, updates the summary, dismisses, then requests a reload. The [entry/choice branches](../../archived/decoded/smali_classes3/def/axd.smali#L110-L304) enumerate IDs in order and initially read ID 2. [Custom profiles](../../archived/decoded/res/xml/g.xml) give 4x4, 5x4, 4x5, 5x5, 6x4, 6x5 (rows × columns). [IDP y](../../archived/decoded/smali/com/android/launcher3/y.smali#L254-L410) consumes the ID and records. [bhk](../../archived/decoded/smali_classes3/def/bhk.smali#L191-L238) admits the two six-row choices only when the longer real display side is at least twice the shorter side. A rotated display does not change that condition.
- A genuine [empty first-use Home](workspace-parity.md#first-use-profile-on-a-short-viewport) uses the ID 2 source default even on a short viewport and records that ID only when the starter transaction succeeds. Fresh creation has transactional provenance separate from the native empty-layout flag shared by reset and restore fallback. Established unmarked, partner-profile and explicitly selected layouts retain their prior ownership. This does not change the chosen-grid reflow, chooser cancellation or safety rejections.
- The maintained Icon layout page exposes those choices on the working 54 dp / 13 sp five-rank workspace and translates the title, current selection and warnings. Other profiles still show their current geometry without an unsupported switch. Cancel and selecting the existing size write nothing; a changed size asks for confirmation before it can move items. Actual pixel fitting still uses Launcher3's device profile. The additional confirmation and lossless rejection are deliberate safety adaptations, not observations of L3.
- There is no alarm, process kill, default re-seeding, third-party app lookup or direct widget bind. The existing database commits coordinates, newly required pages and the selected profile together. The last known good layout remains intact when any selected grid cannot hold a whole widget, move an out-of-bounds companion cell without changing its role, or account for malformed/overlapping original placement. Keep hotseat rank, folder members and rank, widget ID and spans, current user/profile metadata, and other settings unchanged. Fitting positions keep their exact coordinates; each overflow uses the existing workspace allocator on ordinary pages, without automatically compacting the remaining pages. Earlier snapshot versions omit the grid. The versioned explicit Settings restore below shares this same placement authority.
- The model worker drains prior placements. A pending change suppresses fresh model loads and prevents a returned Home from binding or accepting touches with the old cells. Only after commit does it publish the new invariant profile. Home reinflates before binding if the profile changed. The ID is recovered from the same database on a cold launch, even if a process died after commit but before the UI refreshed. If a previously selected six-row grid is no longer offered on a different viewport, it remains the stored geometry until a compatible explicit switch; it does not silently shrink.

## Ordinary M163 profile prompt and reflow consent

[Verified, L3 static] [DesktopSettingFragment.afe](../../reference/source/def/DesktopSettingFragment.java)
uses an ordered single-choice PromptDialog, computes the checked index from the
current stored profile, and leaves the same choice open without writing. The
ordinary Icon layout screen now inflates the existing local donor-shaped
[choice panel](../../app/src/main/res/layout/launcher_choice_panel.xml) and
[leading checked row](../../app/src/main/res/layout/launcher_choice_item.xml)
for that same M163 row. Current dimensions are checked and stay visible; Back
and Cancel do not choose a grid. The panel is capped at 293 dp (shrinking for a
narrow window) and retains native list scrolling and keyboard interaction.

The maintained, deliberate reflow confirmation remains separate: selecting a
different shape proposes it but never writes immediately. The exact live
window and attached settings row must still own the offer, the invariant
profile must still be the same, and the target must still be offered before
the confirmation can submit. An external profile change, row detach or
Activity pause retires any open prompt and its callbacks. Once accepted, the
existing asynchronous reflow owns its transaction; closing the prompt does not
roll that transaction back, and retired UI callbacks cannot show a later result.
Slider behavior, chooser preference scope, eligible shapes, and storage are
unchanged. The source wrote on selecting a different profile; the explicit
extra confirmation is a candidate safety adaptation. The new source and Java dialog
probes passed, including same-choice/Cancel, expired owner/source/options,
failed window attachment, one explicit apply and retirement of late UI results.
Installed behavior and official paired parity remain NOT_RUN.

## Evidence to retest

The prior no-op failed four file-backed host controls. The candidate tests use a disposable SQLite database and actual reflow/store, settings controls and equivalent Android stubs; exact extracted Launcher3 lifecycle and LoaderCursor placement branches confirm that post-change rows fit. Fifteen host tests passed, including 432 generated valid layouts across all 36 profile pairs. Checks cover current-choice no-op, stale marker, explicit confirmation boundary, display ratio and rotation, exhausted ordinary pages, unchanged special cells and unknown-profile records, ineligible or malformed source, widget/folder IDs and spans, late rollback before success, and model/UI ordering. Removing the pending-grid loader guard caused the actual captured route control to fail. The pinned source overlay is validated with the same zero-context and whitespace flags as the app build. This does not establish whole Android build or hardware behavior.

On a disposable API 27 and current supported Android device, exercise 5x4→4x4→5x5 on Home with a full page, a widget touching the right/bottom edge, folder children and a pinned dock. Check a confirmed incompatible widget is not removed or rebound, the companion page remains reserved, Home/role and folder navigation recover after resize and cold reopen, and previously saved size preferences still fit. Compare tall and ordinary displays in both orientations and include an interrupted transition. Original overflow/animation, visual and L1 behavior remain unresolved.

### Typed Companion page during grid reflow (#10/#12/#18)

M163 sizing remains a whole-workspace transaction. A separately typed Companion page keeps the
same ID, cells and durable rank whether present or parked. It is neither an overflow destination
for ordinary Home nor a source of overflow. If even a parked widget or shortcut cannot fit the
new shape at its existing coordinates, the grid change is blocked instead of exposing or moving
it. Ordinary overflow can still open an ordinary page; structural page 0, hotseat and folder
children follow the existing rules. A genuinely legacy numeric screen 1000 remains ordinary.

When the typed topology path is in use, the committed grid profile, moved favorites, appended
ordinary ranks and next topology revision are written in the same SQLite transaction. This
invalidates old typed result receipts even if no page was appended. Failed and unchanged choices
do not advance it. The original optional-page activation remains off.

The [file-SQLite regression](../../tests/ci/test_first_use_desktop_store.py) reproduced parked
cell migration, ordinary overflow into a visible or parked role, and stale revision after reflow
without room growth, then checked the corrected transaction and cold profile recovery. The
probe includes exact legacy-1000, production-gate-off, original folder/dock/role rows, selected
role Home, late rollback, stale/no-op, and exhausted-generation controls. Android rotate/rebind,
widgets in the installed app, and paired official 2.7.6 behavior remain **NOT_RUN**.


## Chosen M163 grid in a selective Settings copy (M159–M161)

**L3 static / PROVISIONAL.** [DesktopSettingFragment](../../reference/source/def/DesktopSettingFragment.java#L80-L95)
loads the K41 selection with fallback ID 2; [selection callback](../../reference/source/def/DesktopSettingFragment.java#L130-L143)
writes the selected ID. [Settings key](../../reference/source/com/mimikko/common/settings/b.java#L23)
is `settings_key_desktop_grid_size_id`; [settings helper](../../reference/source/com/mimikko/common/utils/h.java#L14-L16)
routes to [bjo.gI](../../archived/decoded/smali_classes3/def/bjo.smali#L77-L105), the private `mimikko_sp`.
[MimikkoBackupManager](../../reference/source/def/MimikkoBackupManager.java#L47-L51) registers this group
and [BackupImpl](../../reference/source/def/BackupImpl.java#L229-L243) includes it for Settings bit 2.
The archived [six profile records](../../archived/decoded/res/xml/g.xml) are the fixed ID mapping.
This establishes the selected ID's category, not authority to import the original raw preferences.

The named Settings copy now includes only the actual persisted canonical ID from
`desktop_grid_v1`; no marker means absent, not fallback ID 2. M160 shows the chosen
dimensions and the existing reflow warning. Settings-only restore retains all
current placements that fit, reflowing overflow without inventing any apps.
Home+Settings uses the reviewed source ordinal and selected target geometry for
still-pinned matches. The fixed current occupants claim valid target rectangles
first, followed by still-free saved pin rectangles; only then does the existing
allocator move forced overflow and fall back for conflicts. This prevents a
necessary shrink relocation from stealing an exact saved pin destination.
The ID, ordinary
reflow, new ranks, restored pins, options and typed revision live in one native
SQLite transaction, including exact rank, identity, widget ID/span and placement
readback before commit. Old copies and Home-only projection carry no grid.
The exact source profile, current ordered layout, top-level ownership and typed
revision are reviewed again under the write lock. Changed profile/layout,
unavailable tall rows, unsupported native geometry, and blocked widgets
reject the whole operation. A late failure rolls back even an appended page;
neither typed role nor default Home is repurposed. The existing model-worker
pending gate suppresses old-geometry binding and publishes the selected
invariant profile only after successful commit. A changed grid reinflates the
current Home or its successor, while an identical Settings restore has no
write/rebind. No reseed, raw preferences or independent intermediate apply.

[Actual file SQLite probe](../../tests/ci/test_desktop_backup_topology.py)
reproduced the parent `restoring reviewed Settings did not restore selected
5x4 grid` failure. Forward checks restore 5×4 after changing to 4×4, retain an
unmatched fitting item in Settings-only, recover the combined fifth-row app,
and reread the persisted profile/cells on a cold database access. They also
cover empty saved cells competing with overflow, multiple saved cells, fixed
folder/widget collision fallback, dock transfers, combined append and cold
reopen, old absence, same-grid no-op, stale profile/layout/widget identity,
incompatible widget, late write and readback rollback, typed role and legacy
1000. [Native coordinator probe](../../tests/ci/test_desktop_grid_restore_coordinator.py)
executes actual Java8 model/relative UI scheduling with 53 pending, delayed
load, installed-profile publication, rejected viewport and same-grid controls.
[Codec](selective-snapshot.md#m163-selected-grid-in-a-selective-copy), existing
grid, native review, mixed dispatch, SQLite and scoped Android API35
verification passed. Installed device behavior, actual rotation and real
process-death reopening and paired official 2.7.6 are **NOT_RUN**.
