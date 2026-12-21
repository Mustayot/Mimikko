# P6 New: 兽耳放送 (Broadcast)

Source scope (#12/#14/#33). L3 [xml/y](../../archived/decoded/res/xml/y.xml)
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
If restoring this user action, only accept that fixed URL from maintained
code, never imported or user-supplied intent/URI data. Do not import assets
or captions. Installed Android handling and remote content are unverified.
