# Ordinary local check-in records (M225)

**PROVISIONAL #16/#33.** Services → M223 check-in board → Records → Back to the same board.

L3 [SignRecordActivity](../../reference/source/com/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity.java)
binds Back with the [d7 toolbar](../../archived/decoded/res/layout/d7.xml).
[bu](../../archived/decoded/res/layout/bu.xml) puts its subtitle above the
separate [ir column header](../../archived/decoded/res/layout/ir.xml) and
weighted vertical record list. [h_](../../archived/decoded/res/layout/h_.xml)
gives records a 40 dp row, 4.2/2.4/3.4 column weights and 1 × 14 dp separators.
The donor uses an account subtitle and paged server responses; those facts do
not verify original behavior offline or allow inferring a historical result.

The [maintained native child](../../app/src/main/java/org/mimikko/launcher/companion/CheckInRecordDialog.java)
now fills the app window above the same board. A fixed Back/title, explicit
local-data subtitle and table header stay above the separately scrolling day
rows, even with no records. Older/Newer still select an explicit local date
window; both the current window and its Back/Paging callbacks retain the
existing single owner. Window dismissal without a Back action cannot navigate.
No original account, identity, precise stamp time, grant, networking, journal
write or eligibility logic is added. Dark high-contrast title text, explicit
native paging, flexible row heights and a noncollapsing local subtitle are
adaptations. Donor skin, status icons, overlap/collapse behavior and remote
history are not reproduced.

[Host checks](../../tests/ci/test_journal_dialog_ownership.py) exercise the
actual Home-to-board entry, record structure, empty state, dated paging, Back,
stale callbacks, child replacement and the unchanged Today transaction with
disposable platform/storage doubles. To retest on Android, open the first
records page, scroll a full 30 rows while checking the fixed headings, visit
older then newer, and return via toolbar Back and system Back. Repeat empty,
with enlarged text, landscape and RTL. Actual measured layout, focus,
TalkBack, gestures and paired official 2.7.6 are NOT_RUN.
