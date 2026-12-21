# M226: recovering a dated make-up attempt

**PROVISIONAL, #16 / #33.** This is the native local Check-in board's
Make up route. It is not the independent mission journal, a network
make-up card, or the M223 Today result.

[Verified, L3 static] [ReSignActivity](../../reference/source/com/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity.java)
confirms a specific day and starts a loading dialog over the existing
calendar (`b` → `act`). The write's failed `cE(false)` dismisses loading;
its success calls `acr` to reload records. The reread closes loading
separately. [ReSignCalendarView.setUpReSignData](../../reference/source/com/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView.java)
refreshes the grids and selects the latest month. This source establishes
the navigation and read/write distinction, not account eligibility,
card counters or a working service.

[Provisional] P9 → Check-in → Make up → a missing date → OK. While the
existing local transaction is pending, the calendar stays mounted and
another write needs a new owned confirmation. Failure leaves the same
mounted calendar and permits another deliberate attempt when the date
is still available. A rejected or mismatched receipt with a readable
snapshot updates the cells in place, keeping the open month if it is
still in range. Focus returns to a previously focused cell only if it
remains available on the same mounted page. Actionable date buttons
are visibly disabled while the write or its verification is pending.
If the record cannot be verified, **Refresh calendar** rereads only; it
does not retry the write. Back is available without replaying or rolling
back an accepted write. A closed calendar leaves an unresolved
transaction fenced for this board, including after reopening Make up.
An in-flight write must return before the reopened page offers Refresh.
If the exact date is both acknowledged and in the fresh record, show
the updated calendar at the latest month. A retired page or superseded
read cannot change the next board. The
literal text, explicit retry, private civil-day eligibility and
successful rerender are maintained adaptations. No new storage access,
account state, server result or calendar scope is added.

[Host](../../tests/ci/test_journal_dialog_ownership.py) exercises the
ordinary Home entry, real dialog callbacks and date transaction with
synthetic records. It covers a January selection from February,
duplicate confirmation, failed write and same-month retry, rejected
receipt, acknowledged write with a failed reread followed by read-only refresh,
Back/reopen with a pending or acknowledged write, in-place rejection
with controlled focus, and stale read retirement.
The earliest known broken host case closed January before the reply.
The existing Today and record routes retain separate checks. Installed
focus, actual calendar layout, account data, and paired official 2.7.6
remain **NOT_RUN**.
