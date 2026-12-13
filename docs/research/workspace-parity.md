# First-use workspace and folder comparison

**The preset XML does not predict the first desktop.** [verified] In patched v19 (L3), a built-in layout can seed dock targets and grouped apps. The loader then has a separate first-use path that can move items and add a system-app folder. The maintained app uses a different resolver and placement policy. Compare the finished desktop, not only the seed rows.

[Pinned source](https://github.com/Mustayot/Mimikko/commit/2df95480695b6d919cf6cb9d9fc5526dce503ffe) for [#12](https://github.com/Mustayot/Mimikko/issues/12) (workspace logic) and [#33](https://github.com/Mustayot/Mimikko/issues/33) (visuals and interaction). All keys inherit the [ledger verdicts](classic-reference.md#verdicts): official 2.7.6 (L1) defaults UNKNOWN, L1/L3/candidate runtime NOT_RUN, paired fidelity BLOCKED. [reported] The [historical smali comparison](version-lineage.md) did not list these launcher classes among the differences, but disabled resource decoding. It cannot authenticate these layouts as L1. Use these leads provisionally; verify resources and behavior under #31 before accepting a match.

## Profile and layout selection

[verified] L3 reads `settings_key_desktop_grid_size_id` with fallback 2 and maps nonpositive values to 2. A positive ID absent from the custom profiles takes a separate display-based path. The numeric custom profile names give **rows first**. The table gives **columns × rows** from the attributes, before any partner override.

| Key | L3 resource path [verified] | What to distinguish |
| --- | --- | --- |
| P3.grid | `g.xml`: IDs 1, 2, 3, 4, 5, 6 give 4×4, 4×5, 5×4, 5×5, 4×6, 5×6 respectively | The preference fallback is 4×5, not the 4×2 preset footprint |
| P3.layout | IDs 1/2/3/5 select `j`, 4/6 select `k`. Both include `n` then `h` | Same preset order despite different grid sizes |
| P3.alternate | `m.xml` references `j`, `k` and `l`; `l` includes `o` then `h`. The separate 3×3 resource `i` does not include `h` | No `i` selection in either profile XML. Do not infer a 3×3 default from an allocator test |

[verified] To reproduce the join, index `ba$s` data block `:array_32` with the `InvariantDeviceProfile` field constants, then resolve the IDs through `public.xml`: layout `fa`, grid ID `i8`, name `pd`, columns `pm`, folder columns/rows `pn`/`po`, dock slots `pp`, rows `pq`. Partner settings can override both workspace dimensions when positive. Separately, with the empty-database flag set, the provider tries restricted-profile configuration, auto-install and partner layouts before the built-in parser. A nonpositive external load result can fall back to the built-in layout. Record the actual grid and layout on each image.

## Seeding and final placement

[verified] These L3 paths are conditional. Use the [F keys](classic-reference.md#journeys-beyond-activity-names) for exact component, label and source position, not a second package list. The checks below apply to the [workspace record](../../app/README.md#workspace-runtime-record) on normal and narrow displays.

| Key | L3 static path [verified] | Compare on matched images |
| --- | --- | --- |
| P3.dock.phone | `n` ranks 0–4: dial, messaging, All Apps, browser, camera | Missing handler versus missing icon; check each rank after rotation and reload |
| P3.dock.tablet | `o` ranks 0–6: messaging, email, browser, All Apps, music, gallery, camera | Check only if this layout is selected. All Apps is a view at half the slot count rounded down, not an XML favorite |
| P3.dock.resolve | A resolve group stops on the first nonnegative insert result. If the resolved activity is absent from the query list, the parser looks for one system activity, then needs a package launch intent | Record the selected label and icon, ambiguous handlers and gaps. Do not invoke sample URIs |
| P3.seed | Each F entry uses its exact component. A lookup miss retries the canonical package with the same class. Successful children advance rank | Missing class with another launcher activity in the same package is not an exact match |
| P3.collapse | With fewer than two children the parser removes the provisional folder. A lone child takes its container, screen and coordinates. The outer group returns 1 even with no matches | Separate zero matches, singleton and populated folder from empty-page survival |
| P3.compact | With the flag still set, `alB()` scans mapped pages row first. A hole can take a later 1×1 item on that page. Moved rows go to the model writer | Check whether a late singleton moves into an earlier gap. Repeat after manually making a gap and cold-opening |
| P3.system | After compaction, the loader tries a folder titled `系统应用` (“System apps”, `r9`, `0x7f120295`) before requesting flag removal | Record separately from F, including when no F entries resolve. Check placement, contents, duplication and persistence |

[verified] P3.system checks for nonnegative page and coordinates, gets the current-user activity list through the compatibility layer and skips component names already present in the model. It tests package flags against mask `0x1` and requests folder and child writes for a nonempty result. [unverified] The returned coordinates are not proof of a vacancy. Check the no-mapped-page and full-page cases separately, and whether a single system child remains in a folder after binding. Do not assume the XML singleton rule applies to this later write.

[verified] At the pinned revision the independent 16-package preset had no literal package overlap with F. The [current implementation](../../app/README.md#workspace-and-drawer) instead uses the normalized F component identities, Chinese category names and P3 dock roles. The identifiers are matching keys only, including the apparent multiplication sign in the F tools package. No historical resource or resource ID is linked.

**PROVISIONAL.** The candidate selects dock order by slot count, not the historical layout parser. Queries do not launch the sample URIs. Missing, invisible or ambiguous targets may leave holes. Current launcher visibility and exact activity validation can differ from the historical lookup. The new system group follows nonempty F groups on an ordinary page even if all F groups are empty. It collapses a singleton; confirm both choices. Compare final positions after initial packing and after manual edits. Larger and short workspace sizes, English title translations, device scaling, folder edits and page transitions still require paired review. Correct each rule when L1 evidence arrives.

## Folder editing

| Key | L3 static path [verified] | Compare before and after cold reopen |
| --- | --- | --- |
| P3.folder.page | Custom profiles declare 4×4 folder dimensions, but `FolderPagedView` sets 3×3 and paginates at nine | Inspect the ninth and tenth items, page indicator and order across a page boundary |
| P3.rename | Select-all on focus. Editor action 6, focus loss and pre-IME Back key-up can reach the same title write | Check text, hint and focus after each exit. Do not presume Back discards the edit |
| P3.reorder | A changed target can schedule a 250 ms alarm. The accessibility announcement uses target rank plus one. A translation branch requests 230 ms | Compare short hover, sustained hover, moving again, cancel and drop. Neither constant is a measured delay |
| P3.dissolve | Removal to one or fewer can close or schedule replacement. The callback rechecks the count and can return a lone child to the folder position and request focus | Check drag-out versus cancellation, final icon location, focus and duplicate pins |

[verified] The candidate patch rejects already-pinned drawer copies by user and component and wraps folder moves, drops and dissolution callbacks in placement batches. [unverified] This does not establish visual timing, naming behavior or crash-atomicity of a whole drag. Use the [paired procedure](../development/build-and-test.md#isolated-reference-passes) and [Home return checks](core-screen-parity.md#home-and-app-return). Use only disposable, permitted inputs; leave unavailable matches blocked rather than installing third-party packages or collecting an app inventory.

## Sources

- [Reference pins](classic-reference.md#reference-pins) and [lineage](version-lineage.md) lines 234–238, 284–310. Paths below use `archived/decoded/` with A = `smali/com/android/launcher3/` and L = `smali_classes2/com/mimikko/mimikkoui/launcher3/`.
- A `ba$s.smali` lines 1338–1370, 3035–3042, 4353–4372; `ba$t.smali` lines 20–36; `ba$q.smali` lines 712–728. `res/values/public.xml` lines 320, 428, 693, 702–706, 6263, 7871–7879; `res/values/strings.xml` lines 772–780. Under `res/xml/`: [custom profiles](../../archived/decoded/res/xml/g.xml) lines 3–8, `m.xml` lines 3–9, `i.xml` lines 4–36, `j.xml`, `k.xml` and `l.xml` lines 4–5, `n.xml` lines 4–23, `o.xml` lines 4–27, [presets](../../archived/decoded/res/xml/h.xml) lines 4–140.
- A `y.smali` lines 124–154, 247–330, 402–434, 490, 822–840, 952–954, 1016–1109, 1234–1236, 1393–1402, 1710–1718; `au.smali` lines 126–250; `Hotseat.smali` lines 245–299, 317–380, 443–499. `LauncherProvider.smali` lines 220–278, 290–347, 858–909, 919–1072, 1418–1429, 1470–1481, 1640–1641, 1731–1744, 1829–1843.
- A `f.smali` lines 220–251, 583–610, 634–690, 722–747, 758–898; `j.smali` lines 113–157, 201–237, `f$a.smali` lines 38–66, 210–216, `j$a.smali` lines 33–104, 124–196, 201–356, `j$e.smali` lines 63–124. L `a.smali` lines 180–259, `a$a.smali` lines 47–134, 137–212, `a$b.smali` lines 101–178, 203–213; A `f$c.smali` lines 87–148, 246–379, 392–458.
- L [loader](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/f.smali) lines 44–154, 172–264, 267–343, 364–482, 504–638, 642–735, 737–894, 900–957, 1044–1055, 4455–4504. A `model/c.smali` lines 1426–1457, `aa.smali` lines 153–255, 611–631, `compat/r.smali` lines 51–93, `model/j.smali` lines 617–637, 868–890, 914–1022; `smali_classes3/def/bgp.smali` lines 95–136.
- A `folder/FolderPagedView.smali` lines 107–124, 391–486, 889–938, 1062–1121, 2426–2478; `folder/Folder.smali` lines 299–303, 787–814, 2270–2364, 3154–3208, 4169–4261, 4320–4339, 4389–4421, 4477–4498, 4825–4851; `folder/Folder$2.smali` lines 38–63, `folder/Folder$5.smali` lines 42–156, 180–199, `a.smali` lines 74–129, `ExtendedEditText.smali` lines 209–245, 256–284.
- [Original candidate comparison](https://github.com/Mustayot/Mimikko/blob/2df95480695b6d919cf6cb9d9fc5526dce503ffe/app/src/main/java/com/android/launcher3/StarterLayout.java). Current [launcher patch](../../app/launcher3.patch), [first-use resolution](../../app/src/main/java/com/android/launcher3/HomeDefaults.java), [groups and dock](../../app/src/main/java/com/android/launcher3/StarterLayout.java), [workspace transaction](../../app/src/main/java/com/android/launcher3/WorkspaceStore.java) and [allocator](../../app/src/main/java/com/android/launcher3/WorkspaceGrid.java).
