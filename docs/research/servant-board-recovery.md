# Original role board and utterance history

**PROVISIONAL #11/#13/#18, P1/P8.** The archived
[ServantBoardProvider](../../reference/source/com/mimikko/mimikkoui/servant_board_feature/provider/ServantBoardProvider.java)
is an in-process Launcher plugin, not an Android widget receiver. Its
[container](../../reference/source/com/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer.java)
and [presenter](../../reference/source/com/mimikko/mimikkoui/servant_board_feature/widgets/b.java)
use a role title, daytime (06:00–22:59 local) and nighttime palettes, an
existing optional action icon and the original action text. A replacement
line resets its deadline to the action duration plus 1,500 ms. The history
icon opens a role-specific reader; the donor opens it at seven eighths of
the window and shows the local time of each row. This is a source trace, not
a verification of the widget on official 2.7.6.

## Route the original line before speaker policy

The [action entity](../../reference/source/com/mimikko/servant/models/ServantAction.java)
names the original field `doc`. [The order builder](../../reference/source/com/mimikko/servant/utils/g.java#L533-L537)
assigns it directly to `ServantOrder.soundStr`. The same source dispatches
the event before its sound-enabled test. The
[receiver](../../reference/source/def/ServantTeaseReceiverManager.java)
accepts it only when the order has a real sound input and nonempty text,
excludes the ordinary idle group (idle, sleeping, sleep_idle), writes one
role record and updates each existing board. It does not transcribe audio
or invent a line if the authored text is missing. The action name is the
original request, not its selected time-suffixed category.

The maintained runtime had dropped `doc` when it joined original action,
category and media rows. It now keeps an optional exact string on that
same qualified order. The in-process performer offers it to a board
consumer only after the exact unmasked action draw on the live current
presentation. A successful replacement draw cannot repeat an already
reported order; a retired, undrawn or unrelated order cannot report one.
Detaching the board invalidates its pending lines even if another board is
subsequently attached. App-launch lines carry no package identity to the
consumer and cannot choose an app icon.
The optional callback follows draw ownership, not media startup or the
muted switch, and cannot affect the existing audio, motion or lip path.
No board consumer is installed by this checkpoint, no history is collected
or saved, and no Android manifest or public widget provider changes.

## Validation and remaining journey

The [host comparison](../../tests/ci/test_classic_speech_board.py) executes
the original order builder/board filter and the maintained action join and
performer using synthetic text and a recording counter, never original
speech. The unchanged action join dropped the text. After recovering the
join, the unchanged dispatcher still omitted a successfully drawn muted
reaction. The candidate preserves the exact text and ignores invalid
metadata, idle, a duplicate draw, a retired owner and a replaced board
without requesting audio or retaining launched app identity. No device, media or official paired sample was used.

The next step is the original local P8 selector → placed board → live quote
→ history → Back journey. The maintained launcher currently routes ordinary
providers through system binding; the pinned Launcher3 also provides an
in-process CustomAppWidget inflation path, but picker enumeration, typed
placement and reload need to explicitly recognize this first-party widget.
Keep history local to the exact visible owner; do not route text to an
external widget host, user profile, background service, network or backup.
The native layout, date retention and row order, the original icon mapping,
widget placement, cold reopening and official 2.7.6 comparison are still
NOT_RUN or not yet implemented as applicable.
