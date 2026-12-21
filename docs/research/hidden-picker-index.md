# M76 Add: populated app section navigation

**Provisional source-backed restoration.** Scope: ordinary
Overview → Hidden Apps → unlock → Add → browse eligible visible apps →
select and Confirm or Cancel. No access to actual user app data.

## Original behavior and existing gap

- The frozen [AppHiderActivity.bn](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity.java)
  hands Add to mode **8**, separate from the ordinary drawer and batch-add.
  [MimikkoAllAppContainerPresenter.lo](../../reference/source/def/MimikkoAllAppContainerPresenter.java)
  puts that picker in adapter mode **4**. The
  [source recycler](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView.java)
  hides populated section navigation only in result mode **2**, not the
  selectable app grid. It derives labels from the same bound model,
  announces the visible sections through its rail, and jumps to a named
  section by tapping or scrubbing.
- Mode 8 blocks search-field touch in
  [MimikkoSearchBarPresenter.ajL/dK](../../reference/source/def/MimikkoSearchBarPresenter.java).
  Do not add a text or remote search to this pathway.
- The maintained [secure manager](../../app/src/main/java/com/android/launcher3/HiddenAppsUi.java)
  has one eligible exact selection and checked grid but no section jumps.

## Maintained behavior

The existing Add header mounts its populated rail and headings inside the
same secure window from the exact eligible component/profile snapshot.
Sections reuse the current drawer's locale resolver but share no view,
state, or selection with it. Tap/scrub moves to the mounted heading only.
With one or no populated group or less than 176dp of original usable width,
there is no index and the readable existing rows are kept. Available width
for the configured 3/4/5 columns is computed after the index gutter. No PIN, session grant, existing hide
writes, app launch, permission, search, normal drawer state or external
data changes. Index motion never toggles a selection. Callbacks reject old, detached, unfocused, insecure or replaced owners.
Cancel/Back discards the selection and index, while the unchanged guarded
Confirm still rechecks the exact selection before an allowed hide.

## Verification

The [host probe](../../tests/ci/test_hidden_picker_index.py) runs the actual
Add, Cancel and exact selection logic and production rail binding against
synthetic view and app-catalog doubles. It covers populated-only sections,
same-label different-profile entries, jump/highlight without a hide write,
focus/secure-window/attachment rejection, Cancel/retired callbacks,
reopening with empty selection, explicit Confirm, and narrow/single/empty
panels. Removing the Add rail or secure-window check fails the probe.
Existing picker geometry controls still pass. The new holder and existing
rail classes compile in a scoped SDK 35 check with dependency seams.
No Android layout, TalkBack, native touch, device catalog, installed app,
or paired official 2.7.6 comparison was run.
