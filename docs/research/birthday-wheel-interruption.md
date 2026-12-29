# Stop an in-flight birthday wheel (M143.3)

**Provisional #40/#33.** [L3 WheelPicker DOWN](../../archived/decoded/smali/com/aigestudio/wheelpicker/WheelPicker.smali#L3038-L3057)
aborts the current scroller and records an interruption. Its release
[snaps from the current offset](../../reference/source/com/aigestudio/wheelpicker/WheelPicker.java)
rather than treating that contact as an ordinary tap, and the wheel
publishes the selected position on settlement. The maintained Guide still
commits candidate selections into its private draft on release so Next or
activity recreation need not wait for a frame to finish.

A touch that interrupts a moving birthday column now settles from the
displayed row on its accepted release rather than opening the native editor
for the previously predicted result. Below the touch slop this stop has
zero settling velocity, even if the short contact reports fling speed.
An accepted new drag still uses its measured velocity. If the wheel's provisional month or
year shortened the day, revising that same unsettled target uses the civil
date from before its release. An intervening date change from another
control stays authoritative. Cancel leaves the last committed draft alone.
An idle tap and non-touch activation still open the same native editor.
This adds no profile write before confirmation.

Run `python3 -B -m unittest discover -s tests/ci -p test_birthday_wheel_interruption.py -v`.
The probe runs the exact BirthdayPicker Drum, BirthdayWheel and GuidePresenter
with a deterministic scroller and view peers. The old stop opened the editor.
A four-pixel stop with a measured −200 px/s now keeps the drawn row, while
a new drag above slop can still fling. The fix retains first-release draft
handoff, selects the displayed day,
recovers January 31 when an unsettled leap-year February is interrupted,
and preserves an intervening day edit and the idle editor route.
Installed Android touch physics, IME and paired official 2.7.6 are **NOT_RUN**.
