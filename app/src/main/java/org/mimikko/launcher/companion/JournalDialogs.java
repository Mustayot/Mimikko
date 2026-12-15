package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.Journal.Entry;
import org.mimikko.launcher.companion.Journal.Kind;
import org.mimikko.launcher.companion.JournalTable.Receipt;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.function.Consumer;
import java.util.function.LongConsumer;

/** Read-only views of committed results. Tap handlers retain the displayed date or milestone. */
final class JournalDialogs {
    private final JournalDialogOwner owner = new JournalDialogOwner();
    private final Context context;
    private final Consumer<Entry> submit;
    private final LongConsumer history;

    JournalDialogs(Context context, Consumer<Entry> submit, LongConsumer history) {
        this.context = context;
        this.submit = submit;
        this.history = history;
    }

    AlertDialog board(Journal journal, String result, Runnable makeup,
            Runnable records, Runnable rules) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        LinearLayout box = new LinearLayout(builder.getContext());
        box.setOrientation(LinearLayout.VERTICAL);
        ScrollView scroll = new ScrollView(builder.getContext());
        scroll.addView(box);
        AlertDialog dialog = builder.setTitle(R.string.journal_title).setView(scroll)
                .setPositiveButton(android.R.string.ok, (d, i) -> owner.click(d, () -> {}))
                .setNeutralButton(R.string.journal_history,
                        (d, i) -> owner.click(d, () -> history.accept(Long.MAX_VALUE)))
                .create();
        if (result != null) note(box, result);
        mission(dialog, box, R.string.journal_visits, journal.visits, journal.visitGoal);
        mission(dialog, box, R.string.journal_plays, journal.plays, journal.playGoal);
        DateTimeFormatter date = DateTimeFormatter.ofPattern("EEE · yyyy-MM-dd");
        Entry today = journal.stamp(0);
        boolean open = journal.eligible(today);
        int label = open ? R.string.journal_today : R.string.journal_done;
        action(dialog, box, context.getString(label, journal.today.format(date)), today, open);
        route(dialog, box, R.string.journal_makeup_title, makeup);
        route(dialog, box, R.string.check_in_records, records);
        route(dialog, box, R.string.check_in_rules, rules);
        return owner.show(dialog);
    }

    private void route(AlertDialog dialog, LinearLayout box, int label, Runnable open) {
        Button button = new Button(box.getContext());
        button.setText(label);
        button.setOnClickListener(v -> owner.click(dialog, open));
        box.addView(button);
    }

    AlertDialog rules(Runnable back) {
        // The historical rule body is remote. Show only the rules actually in force here.
        return owner.show(new AlertDialog.Builder(context)
                .setTitle(R.string.check_in_rules)
                .setMessage(R.string.journal_rules)
                .setPositiveButton(R.string.check_in_understood, (d, i) -> owner.click(d, back))
                .setOnCancelListener(d -> owner.cancel(d, back))
                .create());
    }

    AlertDialog records(CheckInRecords page, Consumer<CheckInRecords.Window> navigate,
            Runnable back) {
        return CheckInRecordDialog.show(owner, context, page, navigate, back);
    }

    void close() {
        owner.close();
    }

    private static void note(LinearLayout box, String text) {
        TextView label = new TextView(box.getContext());
        int unit = Math.round(8 * box.getResources().getDisplayMetrics().density);
        label.setPadding(2 * unit, unit, 2 * unit, unit);
        label.setTextSize(16);
        label.setText(text);
        box.addView(label);
    }

    private void mission(AlertDialog dialog, LinearLayout box, int label, long total, Entry goal) {
        String title = context.getString(label, total, goal.target);
        boolean earned = total >= goal.target;
        action(dialog, box, earned ? context.getString(R.string.journal_collect, title) : title,
                goal, earned);
    }

    private void action(AlertDialog dialog, LinearLayout box, String title, Entry entry, boolean open) {
        Button button = new Button(box.getContext());
        button.setText(title);
        button.setEnabled(open);
        if (open) {
            button.setOnClickListener(v -> owner.click(dialog, () -> submit.accept(entry)));
        }
        box.addView(button);
    }

    String describe(Receipt receipt) {
        if (receipt == null) return context.getString(R.string.journal_changed);
        Entry entry = receipt.entry;
        LocalDate day = LocalDate.ofEpochDay(receipt.recorded);
        if (entry.kind == Kind.STAMP) {
            return context.getString(R.string.journal_stamped, day,
                    LocalDate.ofEpochDay(entry.target));
        }
        int label = entry.kind == Kind.VISITS ? R.string.journal_visit_reward
                : R.string.journal_play_reward;
        return context.getString(label, day, entry.target, context.getString(
                receipt.design == 0 ? R.string.journal_star : R.string.journal_flower));
    }

    AlertDialog history(List<Receipt> page, Runnable back) {
        StringBuilder text = new StringBuilder();
        int count = Math.min(page.size(), JournalTable.PAGE);
        for (int i = 0; i < count; i++) {
            if (i > 0) text.append("\n\n");
            text.append(describe(page.get(i)));
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(context)
                .setTitle(R.string.journal_history)
                .setMessage(count == 0 ? context.getString(R.string.journal_empty) : text.toString())
                .setNegativeButton(R.string.journal_title, (d, i) -> owner.click(d, back));
        if (page.size() > count) {
            long before = page.get(count - 1).seq;
            builder.setPositiveButton(R.string.journal_older,
                    (d, i) -> owner.click(d, () -> history.accept(before)));
        }
        return owner.show(builder.create());
    }
}
