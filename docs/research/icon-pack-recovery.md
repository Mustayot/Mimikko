# Local icon pack recovery

**Scope:** [#14](https://github.com/Mustayot/Mimikko/issues/14), M150.desktop. **Verdict:** PROVISIONAL. Official classic 2.7.6 defaults are UNKNOWN and Android comparison is NOT_RUN.

## Source

The following references are from the v19/modified (L3) decoded tree, not an official 2.7.6 device observation. The adapted Java names describe the behavior, not recovered original symbols.

| Original evidence | Recovered boundary |
| --- | --- |
| [`Ldef/axh;` 430–505](../../archived/decoded/smali_classes3/def/axh.smali#L430-L505) | Icon pack and Icon cache lead the Launcher section before Icon layout. The user can choose Default or a pack, cancel the chooser and confirm a cache clear. |
| [`Ldef/bfi;` 246–388](../../archived/decoded/smali_classes3/def/bfi.smali#L246-L388), [857–957](../../archived/decoded/smali_classes3/def/bfi.smali#L857-L957), [1171–1577](../../archived/decoded/smali_classes3/def/bfi.smali#L1171-L1577), [1794–1869](../../archived/decoded/smali_classes3/def/bfi.smali#L1794-L1869) | Four discovery intents: Nova and Go theme actions, MAIN with the Apex theme category, and ADW icon pick. Read pack-local `xml/appfilter` or its fixed `assets/appfilter.xml` fallback when the compiled XML is absent. Match flattened components, a complete 31-day calendar, and first-attribute layer and scale values. |
| [`Ldef/bfj;` 90–534](../../archived/decoded/smali_classes3/def/bfj.smali#L90-L534) | Rebuild the composition in branch order: center the integer-scaled icon only when a background exists, cut out with DST_OUT at the smaller dimensions, then stretch the final overlay. |

## Candidate behavior

In **Desktop settings → Home**, **Icon pack** defaults to native icons. It lists enabled exported handlers for the four local queries, sorted by package identity with activity labels. A removed pack does not silently become a different pack: the launcher uses native art, retains the requested selection, and offers Default or another installed pack. No settings snapshot is changed. **Icon cache** clears only existing derived icon rows and memory on confirmation; it preserves the selection, launcher data and placement. A failed clear keeps the old cache visible.

The app reads resources from the selected installed package, not a user-provided file or an arbitrary URI. It does not start a pack activity, load pack code, fetch a pack, or add a permission, export or broad package query. Literal names, package ownership, XML size and structure, bitmap size and decoded dimensions are checked. Unsupported art (including XML/vector assets in this slice), invalid resources or missing days fall back rather than importing other data. Picture filtering reflects the platform canvas; historical rendering, pack-specific quirks and exact installed chooser appearance remain open.

The pinned Launcher3 icon cache uses the existing personal-profile app pipeline, native badging and its existing database. Work profiles, explicit shortcut icons, widgets, promises and unresolved components do not inherit personal-pack art. The derived cache checks pack version and calendar date where applicable. Normal target-app version reconciliation still refreshes labels and art, even if an older low-resolution row bound before reconciliation. Date or selected-pack changes invalidate the relevant process cache; a cold restart checks stored stamps. No workspace database schema or launcher identity changes.

### Ordinary selection and acknowledged return

The checked-in [M150 presenter](../../archived/decoded/smali_classes3/def/axh.smali)
binds the committed pack or Default in the row, leaves a click on the checked
choice open, and returns to Home on its successful apply callback. The
ordinary Settings row now shows the committed installed label, Default, or
a known unavailable selection. Exact installed package identity, not a
possibly duplicate label, owns a choice. Cancel and the checked choice
do not write; rejection keeps the committed value and stays in Settings.

Only an explicit, successfully applied change in a live visit acknowledges the
change and closes Settings when it was opened directly by this launcher in the
same task. No HOME intent, default change, store, pack launch or added package
discovery is used. A paused, detached, replaced or otherwise retired visit
cannot show a stale result or navigate; an already accepted cache transaction
has its existing semantics. A retired successful commit can invalidate only
the current mounted row's read-only label against the same IconCache. It cannot
pass on a toast or navigation right. Concurrent label lookups coalesce by exact
identity; one stale discovery may request the current identity again. Clearing
derived cache remains separate.

[Provisional] The [original chooser builder](../../reference/source/def/LauncherSettingFragment.java#L341-L383)
uses a PromptDialog with Default, the installed package labels, one checked
row, and Cancel. The maintained screen now uses the same local choice panel
as the other Launcher settings: the original 293 dp panel width (capped to
fit the current window), [Choose an icon pack](../../archived/decoded/res/values/strings.xml#L679),
scrolling list and leading check indicator,
and centered Cancel. It retains 48 dp touch targets. The original external
store action is deliberately excluded; there are no icons in the choice
rows, new pack queries, or new assets. A missing committed package leaves
the list unchecked instead of marking Default.

A catalog response cannot open the panel while Settings is covered. A list
callback needs the exact, focused, live list and dialog. A rejected row
restores the displayed check to the committed choice; pressing Cancel retires
that prompt before dismissal. Back and a tap outside close it without saving,
as in the [original nonfullscreen prompt](../../reference/source/def/PromptDialog.java#L353-L362).
A queued row cannot apply after native dismissal, even before the dismissal
listener runs.

The synthetic ordinary-entry/attach tests exercise committed value, stale
callbacks, missing packs and duplicate labels, same choice, Cancel, failure,
successful local return and a foreign caller. The same source replay exposes
covered discovery and a covered row selection in the prior implementation,
and verifies width, checked state and the queued Cancel/row ordering. The
ordinary Java sources compile against Android API 35 with linked resources
and the pinned Launcher3 source. Installed Android focus, device pack
artwork and official paired 2.7.6 remain **NOT_RUN**.

### Clear derived icons and return

[Verified, L3 static] [LauncherSettingFragment.afs](../../reference/source/def/LauncherSettingFragment.java)
confirms the clear. [LauncherSettingPresenter.aft and cdH/cdI](../../reference/source/def/LauncherSettingPresenter.java)
show progress for the clear, then dismiss the progress, acknowledge success
and finish Settings. The original [loading dialog](../../archived/decoded/smali_classes3/def/bfy.smali)
is noncancelable once admitted.

[Provisional] **Launcher settings → Icon cache** opens that separate
confirmation. Cancel or Back there changes nothing. Confirm opens the
current noncancelable progress dialog while the existing local derived-cache
operation runs; no pack choice, layout, theme or Android default is changed.
Success is acknowledged only after the current operation returns true, then
the existing direct launcher-task owner can return to Home. An unrelated
Settings entry stays put; failure closes progress and stays in Settings.
Pause and owner replacement retire presentation rights without replaying or
canceling an already confirmed worker operation. No original binding,
permission or service is added.

The [native callback replay](../../tests/ci/test_icon_pack_visit.py) covers
Cancel, Back, unfocused input, duplicate acknowledgement, current success,
failure, retired completion and an unrelated caller using Android and cache
doubles. Installed Android and paired official 2.7.6 remain **NOT_RUN**.

### Stock icon families

[Verified, L3 static] [The compiled family loop](../../archived/decoded/smali_classes3/def/bfi.smali#L695-L849)
reads the launcher's own extension table. Its resource ID `0x7f15000f` maps
to [p.xml](../../archived/decoded/res/xml/p.xml), with 31 exact components
in ten groups: Phone, Contacts, Email, Gallery, SMS, Camera, Browser,
Calculator, Calendar and Clock. After parsing the selected pack's own
`appfilter`, ordinary groups fill missing names from the first mapped sibling
in source-table order, keeping another sibling's explicit mapping. Calendar
has two different branches. A complete 31-day set fills only missing sibling
day sets and skips static expansion for that group. With no complete set,
the first mapped static icon in table order takes over all three original
Calendar components, even those with another static icon. The Java reading
aid does not show the exit from the complete-set branch correctly. This
changes artwork, not application or launch identity.

[Provisional] The existing **Icon pack** selection now covers these fixed
stock families. For example, a pack that names the original Dialer activity
can theme the table's known alternate Dialer activity while leaving another
Contacts activity alone. The first complete explicit 31-day set can follow
a recognized Calendar alias without synthesizing its static fallback if a
daily image fails to decode. Partial calendars cannot be donors; when there
is no complete set, the static Calendar fallback follows the donor branch
above. Unlisted components keep their normal fallbacks. This does not infer
new package/category names, add app discovery or resource
lookups, open pack code, or reproduce ambiguous generic name directives.
The personal-profile cache path is unchanged except for the derived-art
revision: older icons rebuild with the same selected pack. Widgets, explicit
shortcut art, other profiles, pack selection, and all workspace data stay
outside this change. Select Default to return to the native presentation.

[Verified, host] The first two [mapping regressions](../../app/src/test/java/com/android/launcher3/IconPackMappingTest.java)
fail on the prior exact-only parser. Two additional controls distinguish both
static Calendar branches from the first family candidate: without a complete
series an explicit second static mapping changes to the first; with a complete
series an unmapped static remains absent. The full ten-test parser suite passes. The [Settings and cache probes](../../tests/ci/test_icon_pack_visit.py)
check every fixed component against the archived table, exact route ownership,
cold session reopen, derived stamp change, selected-pack removal/reappearance,
manual Default, profile separation and dynamic-day change. The cache probe
uses synthetic pack resources; no real Android install, native icon-cache
database, icon pack bitmap, wallpaper or app inventory is involved. Test Home
and drawer together on a disposable profile with an offline pack that maps
just one of the exact siblings, then replace it, change day and reopen. Actual
art, visual fidelity and paired official 2.7.6 **NOT_RUN**.

## Verification and limits

- Java 8 source/target host compilation passed on the current Home and settings projection: 20 hierarchy, stable ID, entry, picker and snapshot tests; six maintained appfilter parser tests; six synthetic pixel and bitmap-lifecycle groups for scale placement, cutout, layering and native fallback.
- Five host groups extracted actual methods from the pinned `IconCache` and `AllAppsList`. They cover warm and reopened cache, a target app updating while Home is closed, wrong component/profile/promise or removed app, pack update/removal, calendar refresh and cache clear with an injected write failure. Restoring the old `updateTitleAndIcon` fails both warm/cold and target-version refresh. Android APIs in these checks were isolated doubles, not a running Android system.
- The whole overlay applied with `git apply --check --unidiff-zero --whitespace=error` to the canonical pinned AOSP tree; the P5 host and other unowned overlay blocks were retained. The tracked JVM tests run under `:app:testDebugUnitTest` in the Standalone Home quality job. No pack, archive, APK, or device data is published with this change.

## Refresh a Calendar icon without leaving an open folder

[Verified, L3 static] [ThemeImpl.fN](../../archived/decoded/smali_classes3/def/bfm.smali#L998-L1120)
checks the day of the month and returns the Calendar packages when it changes.
[LauncherModel.kY](../../archived/decoded/smali/com/android/launcher3/LauncherModel.smali#L758-L834)
passes that set and the current user to the existing package update task.
It does not request a full Home reload for this branch.

[Provisional] Keep the maintained Android date/time/zone receiver and
worker-owned pack snapshot. On a real day change, evict just the exact
Calendar components from the current user's memory cache, including qualified
aliases, then run Launcher3's existing icon-only update for those packages.
Stale derived database entries are already rejected by the calendar stamp.
An open folder and its workspace stay in place while the matching shortcut
and drawer icons are refreshed. Default, a static-only pack, the same
day and a replaced cache owner do not publish an update. Package selection,
pack removal and explicit cache clearing keep their separate reload paths.
This does not change the generic drawer catalog refresh or its selection
policy, add a clock receiver, or write workspace settings or placements.

[Verified, host] Run
`python3 -B tests/analysis/run-calendar-icon-refresh-probe.py app/.launcher3/src/com/android/launcher3`
after applying the pinned Launcher3 overlay. The old clock event reached
the actual loader callback and closed a synthetic open folder. The candidate
runs the native icon update task without that teardown; the exact personal
Calendar shortcut and drawer row update, while other profile and unmapped
cache entries remain unchanged. The probe exercises time-zone day changes,
duplicate signals, Default, static-only and replaced owners, plus an
independent locale-change full-reload control. All views, packs, icons and
profiles in this probe are synthetic. Installed Android rollover, drawer
transitions and paired official 2.7.6 remain **NOT_RUN**.

For an isolated Android test, compare Default, a synthetic offline pack covering all four discovery intents, invalid mappings, pack uninstall/reinstall, date and time-zone changes, profile badging, shortcut/widget art, preference rebinding and repeated confirmed/canceled clear. Use no personal profile or art. Check the intentional fallbacks against authorized original 2.7.6 separately; Android NOT_RUN, 1:1 acceptance BLOCKED.
