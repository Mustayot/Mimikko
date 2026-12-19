package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.function.Consumer;

/** M223: the ordinary board remains mounted below its child, unlike the local mission fixture. */
final class OriginalCheckInBoard {
    interface Data {
        void records(CheckInRecords.Window page, Consumer<CheckInRecords> ready, Runnable failed);
        void stamp(Journal.Entry entry, Consumer<String> ready, Runnable failed);
        void refresh(Consumer<Journal> ready, Runnable failed);
    }

    private final Context context;
    private final Data data;
    private final AlertDialog board;
    private final JournalDialogOwner child = new JournalDialogOwner();
    private final Button today;
    private final TextView date, status;
    private Journal journal;
    private MakeupDialog calendar;
    private long generation;
    private boolean busy;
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
        records.setOnClickListener(v -> enter(v, ticket -> records(ticket, null)));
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
        return board;
    }

    void close() {
        retire();
        board.dismiss();
    }

    private void retire() {
        generation++;
        busy = false;
        child.close();
        if (calendar != null) calendar.close();
        calendar = null;
        origin = null;
    }

    private void bind(String receipt) {
        date.setText(journal.today.toString());
        Journal snapshot = journal;
        Journal.Entry entry = snapshot.stamp(0);
        boolean available = journal.eligible(entry);
        today.setText(available ? R.string.checkin_today : R.string.checkin_stamped);
        today.setEnabled(available);
        today.setOnClickListener(v -> {
            if (available && journal == snapshot && journal.eligible(entry)) {
                enter(v, ticket -> stamp(ticket, entry, false));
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
        busy = false;
        generation++;
        calendar = null;
        if (origin != null) origin.requestFocus();
        origin = null;
    }

    private void rules(long ticket) {
        Runnable back = () -> back(ticket);
        child.show(new AlertDialog.Builder(context).setTitle(R.string.check_in_rules)
                .setMessage(R.string.checkin_rules_unavailable)
                .setPositiveButton(R.string.check_in_understood, (d, i) -> child.click(d, back))
                .setOnCancelListener(d -> child.cancel(d, back)).create());
    }

    private void records(long ticket, CheckInRecords.Window window) {
        data.records(window, page -> {
            if (owns(ticket)) CheckInRecordDialog.show(child, context, page,
                    next -> records(ticket, next), () -> back(ticket));
        }, () -> back(ticket));
    }

    private void makeup(long ticket, String result) {
        if (!owns(ticket)) return;
        calendar = new MakeupDialog(context, journal, result, () -> back(ticket),
                entry -> stamp(ticket, entry, true));
        calendar.show();
    }

    private void stamp(long ticket, Journal.Entry entry, boolean fromCalendar) {
        if (!owns(ticket)) return;
        // A committed write is not rolled back on exit; stale completions cannot reopen a route.
        data.stamp(entry, result -> {
            if (!owns(ticket)) return;
            data.refresh(updated -> {
                if (!owns(ticket)) return;
                journal = updated;
                bind(result);
                if (fromCalendar) makeup(ticket, result);
                else back(ticket);
            }, () -> back(ticket));
        }, () -> back(ticket));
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
