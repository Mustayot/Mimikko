# P6 New: 兽耳放送 (Broadcast)

**Provisional source-backed restoration (#12/#14/#33).** L3 [xml/y](../../archived/decoded/res/xml/y.xml)
defines `shouer_broadcast` as a transparent two-span item, and the
[restored reader's donor](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.java)
puts it immediately after Today Bangumi in its 14-item default. No other
item changes relative order; the two double-wide items complete the first
four-column row. Saved custom orders, including explicit empty orders, are
not defaults and must not be overwritten.

The [L3 AppMenuUtils callback](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a.java#L46-L57)
dispatches an explicit user action to the fixed public HTTPS Bilibili page
from xml/y. It prefers the listed Bilibili package, otherwise delegates to
the platform's web handling. This is not the P9 Daily Share flow, an
in-app feed, download, sign-in, browser automation or new network access.
The maintained tile opens exactly that URI through Android from the live
focused New menu and rechecks the current saved pin. It tries the exact
Bilibili package, falls back to an unrestricted browsable ACTION_VIEW only
when no targeted activity can handle it, and does not retry an explicit
restriction. No URI, component, or browsing data is read from saved pins.
No request leaves Mimikko itself. An unavailable destination keeps the
current menu visible.

The ordinary fallback uses the existing two-span plate, a system play glyph
and a fixed label; it does not borrow Today’s weekday cover or any donor
art. Setup/pin, Add and Cancel, stored order/reorder, exact stale tile and
package/browser/denial outcomes run through the existing New pool and
window on host doubles. The earlier exact baseline fails on the missing
second default. User-owned older saved orders, Old menu, and P9 remain
unchanged. Actual Android chooser/task return, TalkBack/layout, the public
profile content and paired official 2.7.6 comparison were not run.
