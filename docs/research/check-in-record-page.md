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

### Keep Records mounted while reading or retrying

The donor `SignRecordActivity.aca` displays its loading adapter before the
initial 30-day request. `cP(false)` changes to the adapter's failed-load
state, distinct from `auv()` (empty); `cP(true)` calls `loadMoreFail()` and
leaves the existing data on the same Activity. The adapter forwards an
explicit refresh action to the presenter. This proves its read/error
journey, not offline server history or eligibility.

The ordinary M223 now opens the M225 shell immediately, and keeps the same
child and its fixed header during a local read. Initial failure offers an
explicit retry instead of navigating to M223 or claiming the record set
is empty. For Older/Newer, the previously verified 30-day local window and
its mounted scroll view stay unchanged while loading and on failure. Retry
reuses the exact requested date window and receipt sequence; only a
successful exact response replaces the displayed dated rows and scrolls to
the new page's start. A confirmed empty initial response is distinct from
failure. Both localized loading and retry controls describe local reads.

One mounted Records visit and one read generation own each reply. Back,
actual board retirement, replacement, or a Home Activity cover retire the
pending read; a covered visit may retain its passive rows, but returning
requires a fresh explicit retry for an interrupted read. No old callback
may update a retired child or reopen the board; no implicit read is started
on resume. Controls from older windows or earlier cover generations cannot
start a new read. The separate test journal keeps its existing reading paths.
This does not change the local store, date/receipt cutoff, stamp eligibility,
make-up or Today write paths, or create a network request.
No original account, identity, precise stamp time, grant, networking, journal
write or eligibility logic is added. Dark high-contrast title text, explicit
native paging, flexible row heights and a noncollapsing local subtitle are
adaptations. Donor skin, status icons, overlap/collapse behavior and remote
history are not reproduced.

[Host checks](../../tests/ci/test_journal_dialog_ownership.py) exercise the
actual Home-to-board entry, record structure, empty state, dated paging, Back,
stale callbacks, child replacement, initial loading/error/retry, failed
Older/Newer reads retaining row identity and scroll offset, exact window
retry, cover retirement, Back and fresh reopen, confirmed empty, and the
unchanged Today transaction with
disposable platform/storage doubles. The preceding production source failed
both initial-mounted-loading and retained-page-on-failure controls. The
corrected host suite passed the two donor/layout checks, all original and
five new connected route controls and the Today transaction guard. The
adjacent extracted Home geometry-owner lifecycle also passed. The new
scroll assertions observe the same mounted view and its synthetic offset,
not measured Android pixels. To retest on Android, open the first
records page, scroll a full 30 rows while checking the fixed headings, visit
older then newer, and return via toolbar Back and system Back. Repeat empty,
with enlarged text, landscape and RTL. Actual measured layout, focus,
TalkBack, gestures and paired official 2.7.6 are NOT_RUN.
