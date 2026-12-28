# Wallpaper search history

[Partial #17](https://github.com/Mustayot/Mimikko/issues/17), P6/P9 → M235 → M233 → M231. This restores the local search and history journey only. There is no original wallpaper collection, service, popular-keyword feed or vendor search index in the maintained launcher.

## Reference

[verified, L3 static] [WallpaperMainActivity.acf/aU](../../reference/source/com/mimikko/wallpaper/activity/WallpaperMainActivity.java)
binds Search to the leading navigation slot and Settings to the trailing
menu slot. [BaseActivity](../../reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity.java#L146-L165)
replaces both the leading glyph and its default Back handler when M235
calls `d`; Android Back still exits the catalog. The [common toolbar](../../archived/decoded/res/layout/da.xml)
uses a centered 16-sp title and action-bar-sized end controls; the base
theme's size resolves to [56 dp](../../archived/decoded/res/values/dimens.xml).
In [M233](../../reference/source/com/mimikko/wallpaper/activity/WallpaperSearchActivity.java)
and [b1](../../archived/decoded/res/layout/b1.xml), the recent list initially
starts hidden, opens on field interaction, and Android Back collapses it
before leaving Search. The [search toolbar](../../archived/decoded/res/layout/d9.xml)
has a weighted field and trailing Cancel. Its explicit Cancel listener
finishes M233 directly, even if recent terms are open. [M231](../../reference/source/com/mimikko/wallpaper/activity/WallpaperSearchResultActivity.java#L45-L63)
uses the common title-and-Back bar. Per-item removal, replay and Clear
affect history only.
The [archived manifest](../../archived/decoded/AndroidManifest.xml)
declares M235, M233 and M231 as separate activities. M233 passes the explicit
term as `keyword` to M231; M233's `onResume` clears the editor. This establishes
which screen owns the term and how return resets the editor, not the original's
behavior during a forced process recreation.

[verified, L1 static] In the [pinned official 2.7.6](classic-reference.md#reference-pins), `classes2.dex` `Lcom/mimikko/wallpaper/activity/WallpaperSearchActivity;->lL(Ljava/lang/String;)V` (code item 0x221834) submits to the history helper before handing the keyword to results. `onResume()V` (0x22199c) reads the history and clears the field. In `classes3.dex`, `Ldef/bmo;->au(Landroid/content/Context;Ljava/lang/String;)V` (0x1ed554) reads eight slots, removes an exact duplicate, discards the oldest on capacity, then appends the submitted term. `hE(Landroid/content/Context;)Ljava/util/List;` reads the slots newest first. The per-item deletion `Y(Landroid/content/Context;I)V` and whole-history clear `hF(Landroid/content/Context;)V` are distinct.

[verified, L3 static] The [search activity](../../archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSearchActivity.smali#L206) trims IME Search, refuses blank submission, opens a separate results screen and offers per-item deletion, replay and whole-history clear. The [history helper](../../archived/decoded/smali_classes3/def/bmo.smali#L543) confirms capacity 8 and exact case-sensitive replacement. [Results activity](../../archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperSearchResultActivity.smali#L415) sends separate search keys to the original service; the current offline fixture does not implement that retrieval.

## Maintained journey

[provisional #17/#33] From the live P6 Wallpaper shortcut in either menu
or the P9 tile, open Wallpaper → **Search wallpapers**, independently of
**Wallpaper settings**. Catalog keeps Search and Settings in a fixed
native header above the unavailable content, with Android Back returning to
the existing caller. Search keeps its editor and Cancel above its scrolling
body. Cancel exits immediately without a submission; Android Back first
collapses visible history. The explicit Search action focuses the new editor and requests the platform keyboard once, matching the intent of the original M233 `d(EditText)` entry. A redraw or instance-state restore does not request it; callbacks from a covered or closed Search cannot reopen it. The keyboard remains under Android control. Tapping the field opens recent terms when present.
Submit a nonblank term from the IME or the accessible button, or replay a
recent term. The distinct results pane names the term and explicitly reports
that the original search service is not connected; it does not claim that the
server returned no matches and does not search the fixture catalog. Result
Back returns to a blank Search editor. The common header uses equal end
gutters and a bounded two-line title; the separate Cancel target and
48-dp minimum editor adapt the original search bar for modern touch input.
Platform glyphs, contrast and font-scale behavior are not paired pixels.
Android may recreate the unified private Activity:
Search restores as a blank editor with history collapsed; Results restores only
its explicit submitted term and the unavailable label. Neither path replays the
search, reads or writes the history at restoration, or restores an unsubmitted
draft or pending action. Back from restored Results returns to blank Search, then
Catalog, then finishes the existing caller's Activity. An ordinary new launch
without Android instance state still opens Catalog. No original hot-keyword feed,
result media, provider calls, system wallpaper changes, or permissions. The
separate M234 deck remains unchanged.

In the separate development fixture only, Gallery → **Search wallpapers** opens an editable field and recent searches, newest first. Typing does not write. Submit from the button or keyboard, or replay one term. A blank is a no-op. Replay moves that term to the top. The filtered fixture results have their own empty state; preview returns to those same results. Returning from results to Search clears the field without clearing history. Submit, replay and deletion require the same visible, attached search dialog. Callbacks from a replaced, detached or destroyed dialog do nothing. Delete a term or clear all without affecting applied wallpaper or recent scenes.

Both surfaces reuse the same existing app-private history codec. Search terms use a versioned atomic record in Android's private no-backup directory. The process serializes operations on the final file and its one fixed pending write. Opening Search reads its private history while the list stays hidden and discards a pending file under the same process-wide lock, including when there is no final record. Back without typing neither publishes the pending write nor changes committed history. Clear also removes both files after interrupted promotion; neither a pending write nor an unrelated file is used as history. No history goes to the catalog, snapshots, diagnostics or network. The IME is asked not to learn from the input; this is not a guarantee about third-party keyboards. Use a 160 UTF-16-unit input bound for this port. If history is unreadable, do not overwrite it implicitly; the explicit clear still works and can remove the stale record. Search itself works without writing history. The position/layout, animations, resource skin and original service results remain unverified.

## Test and retest

[verified, host] `python3 -m unittest discover -s tests/ci -p 'test_wallpaper*.py'`
executes the actual M235 dispatch, Back and M233/M231 pane against Android
doubles and the real disposable history record. The old stacked route fails the native-header check.
The updated probe covers 132 host assertions: independent top actions,
persistent non-scrolling navigation, Cancel versus Back while history is
shown, IME/button submission, stale callbacks, canceled text, private
storage and eight-term cold reopen, pending-only open and Back with no
promotion or changes to another owner, history corruption/recovery, Settings
return and no wallpaper actions. The same host harness invokes the production
save/create methods: restored editor, exact offline result, a newer committed term
and an interrupted write left untouched, the full Back chain, a fresh launch
and Settings restoration. The P6/P9 entry and task ownership are unchanged.
The layout test checks actual resource dimensions, distinct labels and both
locales. Installed task behavior, Android rendering, real IME, font scaling,
accessibility and paired 2.7.6 remain NOT_RUN.

Fourteen host JUnit tests verify real temporary-file save and reopen, exact-case duplicates, eviction, replay, both deletes, malformed record refusal and recovery, Unicode and separation from applied wallpaper state. The production gallery and search dispatch passed 22 private API-double assertions, including a second JVM opening the persisted terms and retired-dialog and pending-only reopen controls. The earlier candidate fails the lifecycle probe after Back; the corrected dialog leaves the replacement and history unchanged. Use only synthetic terms on an isolated Android target. Open search, type and cancel before submitting, submit through the IME and the button, reopen after process death, replay an older term, remove one, clear all, then apply and reopen an existing fixture scene independently. Repeat with blank, no-match and unavailable storage. Compare offline L1 and L3 separately without sending search requests to the original service. Android, pixels and original result parity NOT_RUN.
