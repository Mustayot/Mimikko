# M223: confirming a recorded day

**PROVISIONAL, #16 / #33.** This is the ordinary P9 Check-in board, not
the separate local missions journal, the original account service, or the
M226 make-up flow.

[Verified, L3 static] [SignActivity.a(SignInformation, true)](../../reference/source/com/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity.java)
opens an acknowledgement/share dialog after a successful check-in.
The [layout selector](../../archived/decoded/smali_classes3/def/auu$l.smali)
resolves `dialog_sign_share` to [ef](../../archived/decoded/res/layout/ef.xml).
The original dialog reads a card image, description and reward values
from the response. Its explicit share action generates an image and
hands that image to the separate share activity. These dependencies
cannot establish any offline card, reward or official receipt.

[Provisional] In P9 → Check-in, Today still authorizes only the displayed
civil date. [The board](../../app/src/main/java/org/mimikko/launcher/companion/OriginalCheckInBoard.java)
opens a result above the same board only when the acknowledged stamp
matches the selected date and a fresh read includes it. **Got it** or
Back returns to the board, not a new check-in. **Share date** consumes
that same focused result and opens Android's chooser with exactly the
displayed date-only text, labeled device-local. There is no automatic
share, destination, image, grant, retained result beyond the visit,
reward or account data. A chooser failure returns to the original board
and reports that the chooser could not open. A day change does not
replace the displayed receipt with a different date. A stale, detached,
covered or consumed result cannot send a later chooser request. This
does not change the journal transaction or the M226 calendar result.

[Host](../../tests/ci/test_journal_dialog_ownership.py) runs the exact
Home entry, board, receipt adapter, confirm/cancel, attached/focused
share and result ownership with synthetic dates and recorded Android
intents. It also checks stale dates in the maintained transaction.
The paired official card image, reward rendering, Android focus,
chooser behavior and 2.7.6 runtime are **NOT_RUN**.
