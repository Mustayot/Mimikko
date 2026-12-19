# Local icon pack recovery

**Scope:** [#14](https://github.com/Mustayot/Mimikko/issues/14), M150.desktop. **Verdict:** PROVISIONAL. Official classic 2.7.6 defaults are UNKNOWN and Android comparison is NOT_RUN.

## Source

The following references are from the v19/modified (L3) decoded tree, not an official 2.7.6 device observation. The adapted Java names describe the behavior, not recovered original symbols.

| Original evidence | Recovered boundary |
| --- | --- |
| [`Ldef/axh;` 430–505](../../archived/decoded/smali_classes3/def/axh.smali#L430-L505) | Icon pack and Icon cache lead the Launcher section before Icon layout. The user can choose Default or a pack, cancel the chooser and confirm a cache clear. |
| [`Ldef/bfi;` 246–388](../../archived/decoded/smali_classes3/def/bfi.smali#L246-L388), [857–957](../../archived/decoded/smali_classes3/def/bfi.smali#L857-L957), [1171–1577](../../archived/decoded/smali_classes3/def/bfi.smali#L1171-L1577), [1794–1869](../../archived/decoded/smali_classes3/def/bfi.smali#L1794-L1869) | Four discovery intents: Nova and Go theme actions, MAIN with the Apex theme category, and ADW icon pick. Read pack-local `xml/appfilter` or its fixed `assets/appfilter.xml` fallback when the compiled XML is absent. Match exact flattened components, a complete 31-day calendar, and first-attribute layer and scale values. |
| [`Ldef/bfj;` 90–534](../../archived/decoded/smali_classes3/def/bfj.smali#L90-L534) | Rebuild the composition in branch order: center the integer-scaled icon only when a background exists, cut out with DST_OUT at the smaller dimensions, then stretch the final overlay. |

## Candidate behavior

In **Desktop settings → Home**, **Icon pack** defaults to native icons. It lists enabled exported handlers for the four local queries, sorted by package identity with activity labels. A removed pack does not silently become a different pack: the launcher uses native art, retains the requested selection, and offers Default or another installed pack. No settings snapshot is changed. **Icon cache** clears only existing derived icon rows and memory on confirmation; it preserves the selection, launcher data and placement. A failed clear keeps the old cache visible.

The app reads resources from the selected installed package, not a user-provided file or an arbitrary URI. It does not start a pack activity, load pack code, fetch a pack, or add a permission, export or broad package query. Literal names, package ownership, XML size and structure, bitmap size and decoded dimensions are checked. Unsupported art (including XML/vector assets in this slice), invalid resources or missing days fall back rather than importing other data. Picture filtering reflects the platform canvas; historical rendering, pack-specific quirks and chooser chrome remain open.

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

The synthetic ordinary-entry/attach tests exercise committed value, stale
callbacks, missing packs and duplicate labels, same choice, Cancel, failure,
successful local return and a foreign caller. API 35 scoped Java compilation
covers the exact picker and row code with cache seams. Device pack artwork,
focus and official paired 2.7.6 remain NOT_RUN.

## Verification and limits

- Java 8 source/target host compilation passed on the current Home and settings projection: 20 hierarchy, stable ID, entry, picker and snapshot tests; six maintained appfilter parser tests; six synthetic pixel and bitmap-lifecycle groups for scale placement, cutout, layering and native fallback.
- Five host groups extracted actual methods from the pinned `IconCache` and `AllAppsList`. They cover warm and reopened cache, a target app updating while Home is closed, wrong component/profile/promise or removed app, pack update/removal, calendar refresh and cache clear with an injected write failure. Restoring the old `updateTitleAndIcon` fails both warm/cold and target-version refresh. Android APIs in these checks were isolated doubles, not a running Android system.
- The whole overlay applied with `git apply --check --unidiff-zero --whitespace=error` to the canonical pinned AOSP tree; the P5 host and other unowned overlay blocks were retained. The tracked JVM tests run under `:app:testDebugUnitTest` in the Standalone Home quality job. No pack, archive, APK, or device data is published with this change.

For an isolated Android test, compare Default, a synthetic offline pack covering all four discovery intents, invalid mappings, pack uninstall/reinstall, date and time-zone changes, profile badging, shortcut/widget art, preference rebinding and repeated confirmed/canceled clear. Use no personal profile or art. Check the intentional fallbacks against authorized original 2.7.6 separately; Android NOT_RUN, 1:1 acceptance BLOCKED.
