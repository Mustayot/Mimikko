# Bangumi center and search (#11/#17/#33)

**PROVISIONAL / L3 static, not official 2.7.6 visual acceptance.** The ordinary floating Assistant page can open the native center without a source APK, historical artwork, service, account, permission or network. The full-size Assistant renderer is a separate gap.

| Entry / result | Reference and maintained behavior |
| --- | --- |
| M128 (hosted on the existing M266 Assistant route) → M145 | `ServantPageActivity.aD` opens `/bangumi/main` without extras. `BangumiCenterActivity.abY` selects All unless `which_tab == 1`. `a8.xml` + menu `e.xml`: bottom All/Following page selection does not swipe. Both maintained Activities are explicit and nonexported. This Assistant entry and its Search use their caller’s task; the Services card has a different [task contract](#from-the-home-services-card). |
| All vs Following | All fragment `ui/b` opens Search from its nonediting toolbar field, **not** from Following. `eJ/amM` plus array `q`: Mon–Sun, today initially selected. Following `ui/d.amU` prepends 全部. Native weekday buttons preserve each selection across outer tab changes and activity recreation. All states that the original schedule is unavailable; it does not say that no shows exist. Following checks the private local ID set; it shows local empty only when that set is empty. Nonempty/unreadable IDs do not become fake resolved shows. The current planner has no BAN type. This is not an import of the original schedule database or evidence about remote follows. |
| Following edit / return | `ui/d.dU,anl,anm,kR` and `fr.xml`: Edit replaces bottom navigation with Delete, an empty selection reports 未选择任何番剧, Back/Close restores the two tabs. No fabricated rows, delete, follow or share transaction. |
| M145 All → M146 → same center and origin | `ui/b.bw`, `BangumiSearchActivity.abX,acf,aL`, `a9.xml/d_.xml/g3.xml`: native 32dp single-line search, IME Search, Cancel and initially the hot-term header; no fake hot keywords, results or external links. Nonblank search removes the header. Cancel finishes the search even when history is visible. A Back delivered to the Activity first dismisses visible history, otherwise returns to the same center; the system IME can consume Back first. |
| Search history | `BangumiSearchActivity.anh,ani,ahJ,onDestroy`, `SearchHistoryView`, `BangumiUtils.eK/h`: private ten-entry shelf (not Wallpaper); trim, exact duplicate to front, replay with cursor at end, delete one, clear all. Focus shows nonempty history, loss of focus hides it. Removing the last row alone does not hide the footer; clear-all hides it. Only a nonblank submission arms the deferred write; subsequent list edits persist **only if armed** when that owning visit is destroyed. A delete/clear-only visit never writes. Indexed `0_…` through `9_…` preserve order and internal underscores. A newer visit retires an older visit. No draft is persisted by pause or process death. |

**Verification:** `python3 -m unittest discover -s tests/ci -p test_bangumi_journey.py` (two groups: actual Java visit cases; source/XML linkage and offline contracts) and `test_floating_assistant_entry.py` (five groups including the enabled-label contrast and dispatch of the actual M128 class against host Activity doubles). Android SDK 35 AAPT2 linked the Bangumi resources and generated R; its android.jar compiled the five production Bangumi classes. These are scoped host checks, not an APK build or installed run.

**NOT_IMPLEMENTED:** historical schedule, feed, artwork, popular terms, remote results/details, provider playback, share output, imported original/indexed BAN schedules, nonempty-follow management and original animations/icons. Text styling, accessible controls, fallback art and simple local unavailable states are not pixel-parity claims. **NOT_RUN:** full merged build, installed search IME/touch, process-kill/relaunch and matched official 2.7.6 device comparison.

**M128 label adaptation:** the newly active Bangumi control alone uses #333333 instead of white for its existing 11sp label. The original-shaped tab, size and pressed/normal tint selection are unchanged. Against #FFB22F normal (also the focused unpressed fill), its contrast is 7.02:1; against #EB942F pressed it is 5.30:1. There is no separate disabled foreground or disabled-only tint; the ordinary route enables this action. These are computed solid-color contrasts, not measured device pixels or proof of the official label color. The three neighboring tabs retain their shared styling.


## Weekday paging in the ordinary center

The [All fragment](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/b.java)
binds its day strip to an inner pager and selects today initially. The
[Following fragment](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d.java)
binds its own strip to another inner pager, prepending All before Monday.
The outer [center layout](../../archived/decoded/res/layout/a8.xml)
uses a non-scrollable pager. These are L3 static sources, not paired
official runtime observations.

From the foreground Assistant, Services card or pinned Bangumi shortcut, tap a weekday or
page horizontally in the center's content. The seven All pages and eight
Following pages are separate; neither paging nor reaching an edge switches
outer tabs. The highlighted label follows the content. Following edit and
Back retain the selected day; switching outer tabs and recreating the activity
retain each tab's own day. Each page reports the same existing offline state:
no remote listings, inferred follows, playback or new service access.

[Focused host checks](../../tests/ci/test_bangumi_week_pager.py) drive the
actual activity's adapter, page selection callbacks, tab controls, retired
listeners, editing and recreation over view/pager doubles. Swapping the two
day-state writes failed the executable journey. Native touch physics,
accessibility focus and the paired official comparison are **NOT_RUN**.


## From the Home Services card

The type 2/subtype 2 row of the [L3 quick-card provider](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider.java) opens `/bangumi/main` without tab extras and with flags `0x10008000` (new task, clear task). The [archived manifest](../../archived/decoded/AndroidManifest.xml) assigns the center a distinct task affinity. The ordinary Services tile now opens the existing offline center with those flags and its own app-specific Bangumi affinity. A deliberate new Services launch requests a fresh center, rather than clearing the launcher’s task or reopening an old search. Other callers still use their existing launch flags. The donor transition artwork, launch mode and process are not reproduced here.

Both ordinary and optional-art Service rows take the same path. A removed, recycled or rebound row, off-page or moving workspace, open editor, hidden tile or unfocused launcher cannot launch a child. An unavailable target does not redirect elsewhere. No remote listing, content, follow, network access or additional data store was introduced. The [P9 host probe](../../tests/analysis/P9OwnershipProbe.java.in) checks the real binding and emitted explicit intent using Android doubles; the [journey tests](../../tests/ci/test_bangumi_journey.py) check task isolation in the maintained manifest. Android task switching, actual Back/Recents, keyboard behavior and paired official 2.7.6 comparison are **NOT_RUN**.
