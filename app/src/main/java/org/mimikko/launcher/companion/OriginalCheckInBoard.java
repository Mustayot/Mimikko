package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.util.function.Consumer;

/** M223: the ordinary board remains mounted below its child, unlike the local mission fixture. */
final class OriginalCheckInBoard {
    interface Data {
        LocalDate localDay();
        void records(CheckInRecords.Window page, Consumer<CheckInRecords> ready, Runnable failed);
        void stamp(Journal.Entry entry, boolean todayOnly, Consumer<StampResult> ready, Runnable failed);
        void refresh(Consumer<Journal> ready, Runnable failed);
    }

    static final class StampResult {
        final Journal.Entry entry;
        final String description;

        StampResult(Journal.Entry entry, String description) {
            this.entry = entry;
            this.description = description;
        }
    }

    private final Context context;
    private final Data data;
    private final AlertDialog board;
    private final JournalDialogOwner child = new JournalDialogOwner();
    private final Button today;
    private final TextView date, status;
    private final BroadcastReceiver clockChanges = new BroadcastReceiver() {
        @Override public void onReceive(Context ignored, Intent intent) {
            refreshDateIfNeeded();
        }
    };
    private Journal journal;
    private MakeupDialog calendar;
    private CheckInRecordDialog.Visit recordVisit;
    private boolean resumed = true;
    private MakeupAttempt makeupAttempt;
    private long generation;
    private boolean busy, observingClock;
    private String receipt;
    private View origin;

    OriginalCheckInBoard(Context context, Journal journal, Data data) {
        this.data = data;
        this.journal = journal;
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        this.context = builder.getContext();
        LinearLayout box = column(this.context);
        ScrollView scroll = new ScrollView(this.context);
        scroll.addView(box);
        int inset = dp(10);
        box.setPadding(inset, dp(18), inset, inset);
        date = new TextView(this.context);
        box.addView(date);
        // bt.xml: four equal positions. Do not populate games, shows or cards with fixture data.
        LinearLayout shortcuts = row(box);
        disabled(shortcuts, R.string.checkin_anime);
        disabled(shortcuts, R.string.checkin_games);
        Button makeup = button(shortcuts, R.string.checkin_makeup);
        makeup.setOnClickListener(v -> enter(v, ticket -> makeup(ticket, null)));
        disabled(shortcuts, R.string.checkin_card);
        // d2.xml: Rules and Records flank the centered sign button.
        LinearLayout links = row(box);
        Button rules = button(links, R.string.check_in_rules);
        rules.setOnClickListener(v -> enter(v, this::rules));
        Button records = button(links, R.string.check_in_records);
        records.setOnClickListener(v -> {
            if (resumed && v.isAttachedToWindow() && v.hasWindowFocus()) enter(v, this::records);
        });
        LinearLayout action = row(box);
        action.setGravity(Gravity.CENTER);
        today = new Button(this.context);
        today.setAllCaps(false);
        action.addView(today);
        TextView heading = new TextView(this.context);
        heading.setText(R.string.checkin_bulletin);
        box.addView(heading);
        status = new TextView(this.context);
        box.addView(status);
        board = builder.setTitle(R.string.checkin_board).setView(scroll)
                .setNegativeButton(R.string.check_in_back, null).create();
        board.setOnDismissListener(d -> retire());
        bind(null);
    }

    AlertDialog show() {
        board.show();
        IntentFilter clock = new IntentFilter(Intent.ACTION_DATE_CHANGED);
        clock.addAction(Intent.ACTION_TIME_CHANGED);
        clock.addAction(Intent.ACTION_TIMEZONE_CHANGED);
        clock.addAction(Intent.ACTION_TIME_TICK);
        // All four actions are system broadcasts; the receiver exists only for this live board.
        context.registerReceiver(clockChanges, clock);
        observingClock = true;
        refreshDateIfNeeded();
        return board;
    }

    void setResumed(boolean value) {
        resumed = value;
        if (recordVisit != null) recordVisit.setResumed(value);
    }

    void close() {
        retire();
        board.dismiss();
    }

    private void retire() {
        if (observingClock) {
            observingClock = false;
            context.unregisterReceiver(clockChanges);
        }
        generation++;
        busy = false;
        makeupAttempt = null;
        recordVisit = null;
        child.close();
        if (calendar != null) calendar.close();
        calendar = null;
        origin = null;
    }

    private void bind(String receipt) {
        this.receipt = receipt;
        date.setText(journal.today.toString());
        Journal snapshot = journal;
        Journal.Entry entry = snapshot.stamp(0);
        boolean available = journal.eligible(entry);
        today.setText(available ? R.string.checkin_today : R.string.checkin_stamped);
        today.setEnabled(available);
        today.setOnClickListener(v -> {
            if (available && journal == snapshot && journal.eligible(entry)) {
                enter(v, ticket -> stampToday(ticket, entry));
            }
        });
        status.setText(receipt == null ? context.getString(R.string.checkin_offline) :
                receipt + "\n" + context.getString(R.string.checkin_offline));
    }

    private interface Next { void open(long ticket); }

    private void enter(View source, Next next) {
        if (!board.isShowing() || busy) return;
        busy = true;
        origin = source;
        next.open(++generation);
    }

    private boolean owns(long ticket) {
        return busy && generation == ticket && board.isShowing();
    }

    private void back(long ticket) {
        if (!owns(ticket)) return;
        idle();
        refreshDateIfNeeded();
    }

    private void idle() {
        busy = false;
        generation++;
        // Leaving the page retires its callbacks, not an authorized write's fence.
        if (makeupAttempt != null && makeupAttempt.page == calendar) {
            makeupAttempt.page = null;
            if (makeupAttempt.phase == MakeupPhase.READING) makeupAttempt.phase = MakeupPhase.NEEDS_REFRESH;
        }
        calendar = null;
        recordVisit = null;
        if (origin != null) origin.requestFocus();
        origin = null;
    }

    private void refreshDateIfNeeded() {
        if (!board.isShowing() || busy || journal.today.equals(data.localDay())) return;
        busy = true;
        long ticket = ++generation;
        data.refresh(updated -> {
            if (!owns(ticket)) return;
            journal = updated;
            bind(receipt);
            idle();
        }, () -> {
            if (owns(ticket)) idle();
        });
    }

    private void rules(long ticket) {
        Runnable back = () -> back(ticket);
        child.show(new AlertDialog.Builder(context).setTitle(R.string.check_in_rules)
                .setMessage(R.string.checkin_rules_unavailable)
                .setPositiveButton(R.string.check_in_understood, (d, i) -> child.click(d, back))
                .setOnCancelListener(d -> child.cancel(d, back)).create());
    }

    private void records(long ticket) {
        if (!owns(ticket) || !resumed) return;
        recordVisit = new CheckInRecordDialog.Visit(child, context, data::records,
                () -> owns(ticket), () -> back(ticket));
        recordVisit.open();
    }

    private void makeup(long ticket, String result) {
        if (!owns(ticket)) return;
        if (calendar != null) calendar.close();
        calendar = new MakeupDialog(context, journal, result, () -> back(ticket),
                (page, entry) -> startMakeup(ticket, page, entry));
        if (makeupAttempt != null) {
            if (makeupAttempt.phase == MakeupPhase.NEEDS_REFRESH) offerMakeupRefresh(makeupAttempt);
            else calendar.checking();
        }
        calendar.show();
    }

    private enum MakeupPhase { WRITING, READING, NEEDS_REFRESH }

    /** A board-owned fence, independent of whichever calendar visit is showing. */
    private static final class MakeupAttempt {
        final Journal.Entry entry;
        MakeupDialog page;
        StampResult response;
        MakeupPhase phase = MakeupPhase.WRITING;
        int read;

        MakeupAttempt(MakeupDialog page, Journal.Entry entry) {
            this.page = page;
            this.entry = entry;
        }

        boolean dateMatches() {
            return response != null && response.entry != null && response.entry.kind == Journal.Kind.STAMP
                    && response.entry.target == entry.target;
        }
    }

    private boolean ownsMakeup(long ticket, MakeupDialog page, MakeupAttempt attempt) {
        return owns(ticket) && calendar == page && makeupAttempt == attempt;
    }

    private boolean awaitingMakeupWrite(MakeupAttempt attempt) {
        return board.isShowing() && makeupAttempt == attempt && attempt.phase == MakeupPhase.WRITING;
    }

    private void startMakeup(long ticket, MakeupDialog page, Journal.Entry entry) {
        if (!owns(ticket) || calendar != page || makeupAttempt != null) return;
        MakeupAttempt attempt = new MakeupAttempt(page, entry);
        makeupAttempt = attempt;
        page.checking();
        data.stamp(entry, false, response -> {
            if (!awaitingMakeupWrite(attempt)) return;
            attempt.response = response;
            if (ownsMakeup(ticket, page, attempt) && attempt.page == page) {
                checkMakeup(ticket, page, attempt);
            } else offerMakeupRefresh(attempt);
        }, () -> {
            if (!awaitingMakeupWrite(attempt)) return;
            if (ownsMakeup(ticket, page, attempt) && attempt.page == page) {
                makeupAttempt = null;
                page.rejected();
            } else offerMakeupRefresh(attempt);
        });
    }

    private void offerMakeupRefresh(MakeupAttempt attempt) {
        attempt.phase = MakeupPhase.NEEDS_REFRESH;
        attempt.page = null;
        MakeupDialog page = calendar;
        long ticket = generation;
        if (page != null && ownsMakeup(ticket, page, attempt)) {
            page.retryRefresh(() -> {
                if (ownsMakeup(ticket, page, attempt) && attempt.phase == MakeupPhase.NEEDS_REFRESH) {
                    checkMakeup(ticket, page, attempt);
                }
            });
        }
    }

    private boolean readingMakeup(long ticket, MakeupDialog page, MakeupAttempt attempt, int read) {
        return ownsMakeup(ticket, page, attempt) && attempt.page == page
                && attempt.phase == MakeupPhase.READING && attempt.read == read;
    }

    private void checkMakeup(long ticket, MakeupDialog page, MakeupAttempt attempt) {
        if (!ownsMakeup(ticket, page, attempt) || attempt.phase == MakeupPhase.READING) return;
        attempt.page = page;
        attempt.phase = MakeupPhase.READING;
        page.checking();
        int read = ++attempt.read;
        data.refresh(updated -> {
            if (!readingMakeup(ticket, page, attempt, read)) return;
            journal = updated;
            makeupAttempt = null;
            boolean recorded = attempt.dateMatches() && updated.stamped.contains(attempt.entry.target);
            String result = recorded ? attempt.response.description : context.getString(R.string.journal_changed);
            bind(result);
            // Only confirmed success selects the latest month. Rejections keep this window and its cells.
            if (recorded) makeup(ticket, result);
            else page.rejected(updated);
        }, () -> {
            if (readingMakeup(ticket, page, attempt, read)) offerMakeupRefresh(attempt);
        });
    }

    private void stampToday(long ticket, Journal.Entry entry) {
        if (!owns(ticket)) return;
        // A committed write is not rolled back on exit; stale completions cannot reopen a route.
        data.stamp(entry, true, result -> {
            if (!owns(ticket)) return;
            data.refresh(updated -> {
                if (!owns(ticket)) return;
                journal = updated;
                if (result.entry != null && result.entry.kind == Journal.Kind.STAMP
                        && result.entry.target == entry.target && updated.stamped.contains(entry.target)) {
                    bind(result.description);
                    checkedIn(ticket, LocalDate.ofEpochDay(entry.target));
                } else {
                    bind(context.getString(R.string.journal_changed));
                    back(ticket);
                }
            }, () -> back(ticket));
        }, () -> back(ticket));
    }

    private void checkedIn(long ticket, LocalDate recordedDay) {
        String result = context.getString(R.string.checkin_local_result, recordedDay.toString());
        Runnable back = () -> back(ticket);
        AlertDialog receiptDialog = child.show(new AlertDialog.Builder(context)
                .setTitle(R.string.checkin_local_success)
                .setMessage(result)
                .setPositiveButton(R.string.check_in_understood, (d, i) -> child.click(d, back))
                .setNeutralButton(R.string.checkin_share_date, null)
                .setOnCancelListener(d -> child.cancel(d, back)).create());
        // A rejected, queued click must not rely on the dialog's automatic dismissal.
        receiptDialog.getButton(DialogInterface.BUTTON_NEUTRAL).setOnClickListener(v -> {
            if (v.isAttachedToWindow() && v.isShown() && v.hasWindowFocus() && v.isEnabled()) {
                child.click(receiptDialog, () -> shareDate(ticket, result));
            }
        });
    }

    private void shareDate(long ticket, String result) {
        if (!owns(ticket)) return;
        try {
            Intent send = new Intent(Intent.ACTION_SEND).setType("text/plain")
                    .putExtra(Intent.EXTRA_TEXT, result);
            context.startActivity(Intent.createChooser(send, null));
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            Toast.makeText(context, R.string.discover_no_target, Toast.LENGTH_SHORT).show();
        } finally {
            back(ticket);
        }
    }

    private static LinearLayout column(Context context) {
        LinearLayout layout = new LinearLayout(context);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private LinearLayout row(LinearLayout box) {
        LinearLayout row = new LinearLayout(context);
        box.addView(row);
        return row;
    }

    private Button button(LinearLayout row, int label) {
        Button button = new Button(context, null, android.R.attr.borderlessButtonStyle);
        button.setText(label);
        button.setAllCaps(false);
        button.setPadding(0, 0, 0, 0);
        row.addView(button, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
        return button;
    }

    private void disabled(LinearLayout row, int label) {
        button(row, label).setEnabled(false);
    }

    private int dp(int n) {
        return Math.round(n * context.getResources().getDisplayMetrics().density);
    }
}
