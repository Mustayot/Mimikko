# Overview page-to-delete target (P3)

[Verified, original source] [TopMenuBar.t(View)](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java#L377-L392)
maps the dragged page's shortcuts-and-widgets container and delete target to the
same DragLayer, then tests whether (container centerY × 2) / 5 is at or above the
target's centerY. That is a vertical condition on the translated page, not a
finger hit against the icon. The [executable Smali](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.smali#L1348-L1434)
contains the same integer multiply, divide and comparison. [PagedView](../../reference/source/com/android/launcher3/PagedView.java#L270-L277)
samples after it translates the held page, [refreshes at pointer release](../../reference/source/com/android/launcher3/PagedView.java#L1200-L1211),
and [routes the resulting target](../../reference/source/com/android/launcher3/PagedView.java#L1830-L1866)
during reorder end. This is separate from the icon/widget drag's DeleteDropTarget.

[Provisional candidate] Previously only the qualified art variant mounted a
target at all; its admission was a raw finger hit against a 56 dp mark.
The ordinary build now shows a non-clickable, measured delete mark **only**
during an already-owned native Overview reorder. It uses the Android delete
mark without enabling the optional Classic header, Help, settings or other
art. The qualified art variant keeps its present header and original mark.
Both use the original translated-container rule, applied to the same accepted
page and visible target. A conservative approach must begin below or move
below and then cross: an initially overlapping, temporarily unmapped or
inset/short preview does not itself arm removal. Moving the page back out
before release, changing the owner, cancellation, losing focus or rebinding
cannot leave an armed deletion. The pinned pager already applies the terminal
translation, and no pager, normal side-hover order or Back behavior changes.

The existing eligibility and confirmation path is not modified: chosen Home
and reserved pages cannot be removed; an occupied ordinary page invokes its
existing explicit confirmation, and a blank ordinary page follows the checked
existing transaction. The explicit Remove action, database and provider work
are unchanged. Both routes now give the same [post-commit 150 ms retirement
fade](core-screen-parity.md#p3remove-explicit-overview-removal) only when the
departing page still owns the Overview. The fade does not make a second
delete request. Rebinding or passing focus to another surface settles the
committed scene without animating a replacement. Native idle/confirmation/
return behavior still needs paired acceptance.

[Verified, host] Using the pinned Launcher3 Java methods and view doubles, the
previous finger-target path rejects a side/low hold that raises the page
above the original threshold. The successor accepts that case, tests an
offset/scaled mapping with no hit against the icon, a retreat on UP itself,
non-owned and invalidated targets, multipointer, ordinary and Classic
wiring, selected Home, and late posted callbacks. The earlier native-order
host probe still verifies accepted versus rejected starts and live versus
canceled side-hover. These are host tests, not Android motion or rendering.

[Not run] In one later authorized disposable Android session, test on matched
short and normal viewports: select an ordinary page, hold it from the side,
raise until the delete mark highlights, retreat and verify it remains, then
repeat on a disposable blank page; separately check cancel on an occupied
page and use stationary Back and the explicit Remove control. Reorder two
ordinary pages without raising one, leave Overview, return and cold reopen.
Compare against 2.7.6 separately. Do not use a personal workspace as fixture.
