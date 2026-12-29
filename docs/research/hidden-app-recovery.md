# Hidden apps recovery

[Partial #12](https://github.com/Mustayot/Mimikko/issues/12) and [#33](https://github.com/Mustayot/Mimikko/issues/33): **M84 password → M76 hidden apps → add, restore or launch**. L3 static evidence, provisional candidate. L1 defaults UNKNOWN and all Android tracks NOT_RUN.

## Recovered route

| L3 method | Recovered branch | Known difference |
| --- | --- | --- |
| `Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->onCreate(Landroid/os/Bundle;)V`, presenter `a;-><init>(Landroid/app/Activity;)V` | First entry sets up a pattern by default. Later entry requires the saved mode. The gate treats pattern and four-digit numeric input separately | The L3 activity uses a full-screen 3:4 input layout. The candidate's secure app-sized window keeps its existing locally drawn gesture controls, accessible buttons and count labels. No archived skin or keyboard dependency. Credential is private to this candidate |
| Presenter `a;->gv(Ljava/lang/String;)Z`, `gw(Ljava/lang/String;)V`; `UltimatePatternView;->O(FF)Lcom/uchia/patternview/Cell;` | Gesture input fills unused intermediate cells in straight row, column or diagonal moves. Numeric entry submits at four digits. First entry collects and matches a second entry. A mismatch returns to setup; successful enrollment returns to the unlock prompt | No logs or input saved in Activity state. Both modes erase submitted local input. The candidate requires at least three dots as a local safety policy, not a recovered historical minimum. Screen closure revokes the grant |
| Presenter `a;->ajX()V`, `ajW()V`, `gv(Ljava/lang/String;)Z` | An unchanged password mode can reset only after matching the old value. Switching modes also asks for the prior value. A wrong old input during mode switching goes back to the ordinary unlock prompt without changing the credential; a failed same-mode reset stays on old-password verification. A matched normal entry opens `/apphider/main`; wrong input does not route | Keep the previous verifier until a complete replacement is written. Closing, abandoning, an unreadable record or a stale confirmation must not remove it. No new reset or migration route |
| `AppHiderActivity;->az(Ljava/util/List;)V`, `bn(Landroid/view/View;)V`, `a(Ljava/util/List;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuBridge;)V`, `b(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V` | Bind hidden list, open app selection, restore from the row's delete action, and launch the selected entry | Use the maintained app catalog, Add confirmation and an M76 physical-right row action; the original list skin, icons and exact layout are not restored. The launch adapter resolves an exact component and Android profile; never use the archived package-name fallback |

Enter through **Overview → Hidden apps** or the equivalent existing quick-menu action. Add from currently available apps and confirm; cancel makes no changes. Restore returns an entry to the drawer. The list and changes use the existing saved component/profile choices, including preservation across an unavailable profile. Selecting a hidden row launches only a currently valid exact activity. A pending selection is rechecked against the platform's launchable list before committing; one stale target rejects the batch.

### M76 row action

[AppHiderActivity](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity.java#L105-L154)
supplies only the second menu and commits removal only from its explicit action. The
[wrapper](../../reference/source/com/yanzhenjie/recyclerview/swipe/SwipeAdapterWrapper.java#L104-L119)
maps that menu to the physical right, including the default Chinese UI. Leftward horizontal
movement exposes the action; it does not restore the app. The L3 `ajQ` branch and
`ck` resource specify a 60 dp, red, white-text 13 sp action; `dc` identifies the Chinese
label (删除). The [reference row](../../reference/source/com/yanzhenjie/recyclerview/swipe/SwipeMenuLayout.java#L48-L67)
uses platform touch slop, a half-width snap default and a 200 ms settle cap.

The [candidate row](../../app/src/main/java/com/android/launcher3/HiddenAppSwipeRow.java)
keeps those states and appearance inputs provisional. An opposite swipe or Back closes the
open action, and a cancelled or multi-pointer drag restores the preceding reveal state.
An accessibility action and physical left key also expose the action without restoring.
The action ultimately rechecks the existing unlocked surface and exact component/profile
through the same catalog write as before; no launcher uninstall or credential change.
The fixed settle time approximates L3's velocity-dependent settling.

The [host tests](../../app/src/test/java/com/android/launcher3/HiddenAppRowGestureTest.java)
exercise the actual gesture rules. Android touch dispatch, TalkBack and paired
L1 screenshots, timings and gesture playback remain NOT_RUN. Compare them on an isolated
installation with two synthetic profiles before claiming L1 fidelity.

### Restore without losing the list position

[L3 M76](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity.smali#L118)
removes the selected item from its existing adapter.
[The adapter](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity%24a.smali#L195)
notifies item removal and updates the remaining range. The maintained
manager now also keeps the current list and toolbar mounted. It removes
only the confirmed row and divider after the existing exact-app write
succeeds, and shows the same empty state after the final row. Failed or
stale actions do not remove rows; if publication replaces the manager,
the completed action never edits that replacement.

The [host replay](../../tests/ci/test_hidden_manager_window.py) failed on
the previous scrolled Restore and now preserves the remaining row
instances and viewport, with no launcher, profile or credential changes.
Android focus and natural scroll clamping, installed behavior and paired
official 2.7.6 are **NOT_RUN**.

### One revealed action owns the first outside list press

[Verified, L3 static] The [manager](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity.java#L80-L131)
registers only the right-hand action, not swipe-to-delete. Its [native list](../../reference/source/com/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView.java#L425-L465)
intercepts a new DOWN outside the open row and dismisses that row before the
new item can receive the press. It also closes the action once [the list
actually owns a vertical MOVE](../../reference/source/com/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView.java#L501-L511).

[Provisional] The maintained M76 viewport adopts that first-stream routing.
An off-row press closes the revealed row and cannot immediately launch or
swipe another item. The next press is normal. The scrolled row bounds still
leave its own content and explicit Restore action to the row. A true list
scroll closes the action without swallowing the scroll. A replaced viewport
cannot close its successor's row. Gate, toolbar, Add, Back, swipe threshold,
launch checks and all stored state are unchanged.

[Verified, host] The [window and list probe](../../tests/ci/test_hidden_manager_window.py)
mounts the production viewport with synthetic bounds and drives its native
interception/touch entry. The predecessor failed on the first off-row DOWN.
Candidate controls cover a different row, blank space, scroll offsets,
end/cancel, same-row input, subsequent input and a retired viewport. Installed
Android touch, real list physics and paired official 2.7.6 remain **NOT_RUN**.

## Original M84 foreground and M76 entry mark

[verified, L3 static] `ba$m` and the resource table connect M84 to
[a5](../../archived/decoded/res/layout/a5.xml) and
[cr](../../archived/decoded/res/layout/cr.xml). The keypad uses the 12% and
88% width guides, a 3 × 4 PIN grid, 40 dp key marks, 27 sp numbers and 1 dp
strokes. The four 12 dp white masked dots occupy the centered half of a 14 dp
strip; [ad](../../archived/decoded/res/drawable/ad.xml) is filled, and
[ae](../../archived/decoded/res/drawable/ae.xml) is the outline. The
[presenter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/apphider/a.java)
places mode first and Change second in the normal gate and centers the
single mode action during setup. The M76 manager uses an upper Add action;
the related [d4 vector](../../archived/decoded/res/drawable/d4.xml) supplies
the proportions for the ordinary 20 dp mark.

[provisional] The existing secure gate binds centered white prompts, a
centered and bounded PIN grid, first-populated masked count, and separate
mode and Change actions in the recovered order. At narrow or high text
scales the controls retain wrapping/larger target sizes, and setup and error
messages preserve explicit adjacent navigation. The ordinary unlocked M76
list shows the Add mark, retaining a text fallback at high font scales. Its
picker, physical-right row action, and session ownership are unchanged.
No code displays entered digits or loads wallpaper. The secure backdrop is
a solid privacy surface rather than the donor's personal wallpaper blur.
The original blurred wallpaper, rejection spring and transition animation are NOT_IMPLEMENTED.
Installed appearance and touch, and paired 2.7.6 comparison, are NOT_RUN.

## Full-window M84 → M76 manager

[Verified, L3 static] The [M84 gate layout](../../archived/decoded/res/layout/a5.xml)
and [authorized M76 list](../../archived/decoded/res/layout/a4.xml) fill their
activity. [AppHiderActivity.abY](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity.java#L78-L101)
adds the fixed Back/Add toolbar outside the list, with list overscroll disabled.
The already recovered [row](../../archived/decoded/res/layout/fm.xml) and
physical-right Restore remain separate from browsing and launching.

[Provisional] [HiddenAppsUi](../../app/src/main/java/com/android/launcher3/HiddenAppsUi.java)
now uses one direct, non-floating secure window from the existing gate
through the manager and Add. Previously its stock AlertDialog custom view
wrapped the content, giving the actual list a modal-card viewport instead
of the available screen space. An opaque window is secured before any
content is mounted. The fixed toolbar reserves its own height, and the
list or indexed Add pane scrolls in the remaining space. Visible system
bars and cutouts contribute only the insets delivered to that window,
including [non-floating Android 15 windows](https://developer.android.com/develop/ui/views/layout/edge-to-edge).
Back still drops a pending Add selection before returning to the list,
closes an exposed row action before closing the manager, and dismisses
the visit otherwise. An old native window cannot intercept a new visit's Back.
No new activity, asset, permission, credential input rules, private labels
or saved data are introduced. Existing catalog qualification, lock
admission, close/pause revocation, and exact-profile confirmation are unchanged.

[Verified, host] The prior stock mount fails the exact window-geometry
assertion. The [native route probe](../../tests/ci/test_hidden_manager_window.py)
runs the production show/dismiss, inset and Back callbacks with synthetic
Android windows. It covers the full-size content slot, weighted remaining
space, small/landscape viewport, both inset API families, repeat-inset
delivery, next exact Back owner and dismissal. Existing indexed Add tests
cover confirmed changes and canceled/retired selection separately.
Installed touch, large text, insets, screenshots, platform Back and
paired official 2.7.6 remain **NOT_RUN**.

## Ordinary M76 Add picker

The [populated section index](hidden-picker-index.md) restores the mode-8 Add
browse/jump path without adding search, expanding the eligible catalog, or changing
secure session ownership and guarded Confirm.

[Verified, L3 static] [AppHiderActivity.bn](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity.java)
requests drawer mode 8. [MimikkoAppListAdapter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/d.java)
and [RadioContainer](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer.java)
use [j8](../../archived/decoded/res/layout/j8.xml) to place a 16 dp check mark
at the icon's upper edge. Its state is separate from the app artwork.

[Provisional] In the ordinary app, Add now uses the configured drawer columns
where the secure manager has room. Short unambiguous entries share the icon
grid. Unmeasured or narrow windows, increased text size, long/multiline and
ambiguous or unnamed labels retain readable full-width rows when needed; exact
profile details remain available. The ordinary mark follows the upper icon
corner at logical End, with independent contrasting artwork, not the original
private PNG. It is drawn by the existing native checkable control rather than a
second tap target. The isolated Classic foreground resources are unchanged.
Cancel and explicit confirmation return through the same unlocked manager
without moving the real drawer or altering selection, storage, credentials,
visibility rules, or exact package/profile validation. Four scoped presentation groups passed: donor/linkage and synthetic label,
width, font, marker state and geometry controls, plus two unchanged M84
presentation groups. Ordinary Android touch/accessibility and paired 2.7.6
remain NOT_RUN.

## Local lock boundary

[HiddenAppSession](../../app/src/main/java/com/android/launcher3/HiddenAppSession.java) guards list reveal, selection writes and launch; the same [catalog](../../app/src/main/java/com/android/launcher3/DrawerCatalog.java) still filters the ordinary drawer, predictions and search. No protected destination is available before the current session unlocks. Leaving Home, closing the panel, replacing the credential or refreshing the catalog invalidates a grant or stale callback. Reopening always asks for the credential. First-time setup does not access any previous installation or device secret.

The [credential record](../../app/src/main/java/com/android/launcher3/HiddenAppCredential.java) is written atomically in private app storage with a fresh salt and PBKDF2-HMAC-SHA256 verifier. Bad or unreadable records fail closed. No plaintext credential, imported password, server, logging, shortcut around reset or export. Existing hide choices do not themselves imply that an older candidate had a password. The panel requests Android's secure window flag. This is a local launcher gate, not device-level app access control: pinned icons, other launchers, operating-system settings and notification surfaces are separate. A legacy four-digit PIN is low entropy. Do not claim that a compromised OS or app filesystem is protected.

## Validation and repeat

- [State tests](../../app/src/test/java/com/android/launcher3/HiddenAppSessionTest.java) use file storage and synthetic codes; assert replay, mismatch, malformed records, exact reset type and no protected action before unlock. Wrong old mode-switch input must return to ordinary unlock; the earlier implementation fails that control. No official credential was read.
- A JDK 21 host test compiled the actual panel, credential, session and catalog against Android UI doubles. Six cases exercise enrollment, mandatory unlock, exact same-package profile dispatch via the existing launcher seam, stale views and profile loss, hide/restore and canceled, failed and stale writes, the wrong-old-PIN return, and sparse-to-dense button traces. Three more probe the drawn sequence, midpoint fill and cancel/multi-pointer/detach handling. This is not the Android UI, rendering, OS credentials, picker or IPC.
- On a disposable offline API 27 and current image, verify hidden entry from each actual menu, configured local minimum and reference length acceptance separately, four digits, wrong and canceled confirmation, change and switch after matching the old input, and cold reopen. Hidden app labels should not appear on the gate. Try app uninstall or a paused profile between selecting and confirming, then resume/reinstall. Distinguish the exact profile when both contain the same activity. Verify Android keyboard/accessibility, navigation Back, drawer and search suppression, swipe-revealed Restore, screenshots and launcher-role return. Run separate L1 and L3 passes when authorized; visual and password behavior remain unqualified.

## Sources

- Under `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/apphider/`: `AppHiderPasswordActivity.smali`, `a.smali` (constructor 73–274, pattern switch 408–449, labels 470–714, transitions and input 1083–1410), `a$1.smali`, `States.smali`, and `AppHiderActivity.smali`.
- `archived/decoded/smali_classes2/com/uchia/patternview/UltimatePatternView.smali`, `archived/decoded/smali_classes3/def/boc.smali` (gesture rule), `bof.smali` (number cells). The original two-int callback registers a cell handler; it does not set the grid size. `UltimatePatternView;->I(Landroid/view/MotionEvent;)V` lines 894–962 and `O(FF)Lcom/uchia/patternview/Cell;` lines 1535–1859 trace input history and fill the skipped node before the endpoint. Use one canonical path for pointer input, button access, enrollment and verification, including sparse and dense draws.
- L3 string aliases `dc`–`dn` from `archived/decoded/smali/com/android/launcher3/ba$q.smali`, resolved through `archived/decoded/res/values/public.xml` and `strings.xml`. [Entry paths](core-screen-parity.md#gesture-and-menu-ownership), [feature coverage](recovery-status.md#feature-coverage).
