# M76 Add: populated app section navigation

**Source checkpoint only; not implemented here.** Scope: ordinary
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

## Maintained boundary

Keep the index and its callbacks inside the existing secure picker, using
only the current eligible snapshot. No PIN, session grant, existing hide
writes, app launch, permission, search, normal drawer state or external
data changes. Index motion never toggles a selection. Refuse callbacks
from old, detached, covered, insecure or replaced owners. Preserve
Cancel/Back, exact confirm recheck and small-window readable rows.
Installed and paired official 2.7.6 remain NOT_RUN.
