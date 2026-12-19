package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.TextStyle;
import java.util.Locale;
import java.util.function.Consumer;

/** Make-up has its own route. Only a confirmed missing date reaches the existing transaction. */
final class MakeupDialog {
    private final MakeupCalendar calendar;
    private final Consumer<Journal.Entry> submit;
    private final AlertDialog dialog;
    private final LinearLayout grid;
    private AlertDialog confirmation;

    MakeupDialog(Context context, Journal journal, String result, Runnable back,
            Consumer<Journal.Entry> submit) {
        this.submit = submit;
        calendar = new MakeupCalendar(journal);
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        LinearLayout box = column(builder.getContext());
        ScrollView scroll = new ScrollView(box.getContext());
        scroll.addView(box);
        if (result != null) {
            TextView receipt = new TextView(box.getContext());
            receipt.setText(result);
            box.addView(receipt);
        }
        grid = column(box.getContext());
        box.addView(grid);
        dialog = builder.setTitle(R.string.journal_makeup_title)
                .setView(scroll)
                .setNegativeButton(R.string.check_in_back, (d, i) -> back.run())
                .setOnCancelListener(d -> back.run())
                .setOnDismissListener(d -> {
                    if (confirmation != null) confirmation.dismiss();
                }).create();
    }

    AlertDialog show() {
        page(calendar.last);
        dialog.show();
        return dialog;
    }

    void close() {
        if (confirmation != null) confirmation.dismiss();
        dialog.dismiss();
    }

    private static LinearLayout column(Context context) {
        LinearLayout box = new LinearLayout(context);
        box.setOrientation(LinearLayout.VERTICAL);
        return box;
    }

    private static LinearLayout row(LinearLayout parent) {
        LinearLayout row = new LinearLayout(parent.getContext());
        row.setGravity(Gravity.CENTER_VERTICAL);
        parent.addView(row);
        return row;
    }

    private static LinearLayout.LayoutParams weight(float value) {
        return new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, value);
    }

    private static Button button(LinearLayout row, String label) {
        Button button = new Button(row.getContext(), null, android.R.attr.borderlessButtonStyle);
        button.setPadding(0, 0, 0, 0);
        button.setText(label);
        button.setAllCaps(false);
        row.addView(button, weight(1));
        return button;
    }

    private void page(YearMonth month) {
        grid.removeAllViews();
        Context context = grid.getContext();
        LinearLayout header = row(grid);
        Button previous = button(header, "‹");
        previous.setContentDescription(context.getString(R.string.journal_previous_month));
        previous.setEnabled(month.isAfter(calendar.first));
        previous.setOnClickListener(v -> page(month.minusMonths(1)));
        TextView title = new TextView(context);
        title.setGravity(Gravity.CENTER);
        title.setText(context.getString(R.string.journal_month, month.getYear(), month.getMonthValue()));
        header.addView(title, weight(3));
        Button next = button(header, "›");
        next.setContentDescription(context.getString(R.string.journal_next_month));
        next.setEnabled(month.isBefore(calendar.last));
        next.setOnClickListener(v -> page(month.plusMonths(1)));

        LinearLayout week = row(grid);
        LocalDate start = calendar.start(month);
        Locale locale = context.getResources().getConfiguration().getLocales().get(0);
        for (int i = 0; i < 7; i++) {
            TextView label = new TextView(context);
            label.setGravity(Gravity.CENTER);
            label.setText(start.plusDays(i).getDayOfWeek().getDisplayName(TextStyle.NARROW, locale));
            week.addView(label, weight(1));
        }

        int cells = calendar.cells(month);
        for (int i = 0; i < cells; i += 7) {
            LinearLayout days = row(grid);
            for (int j = 0; j < 7; j++) day(days, start.plusDays(i + j));
        }
    }

    private void day(LinearLayout row, LocalDate date) {
        Journal.Entry entry = calendar.available(date);
        boolean stamped = calendar.stamped(date);
        Button day = button(row, Integer.toString(date.getDayOfMonth()) + (stamped ? "✓" : ""));
        day.setEnabled(entry != null);
        int label = stamped ? R.string.journal_done : R.string.journal_makeup;
        day.setContentDescription(entry == null && !stamped ? date.toString()
                : row.getContext().getString(label, date));
        if (entry != null) day.setOnClickListener(v -> confirm(date, entry));
    }

    private void confirm(LocalDate date, Journal.Entry entry) {
        if (!dialog.isShowing() || confirmation != null) return;
        Context context = grid.getContext();
        confirmation = new AlertDialog.Builder(context)
                .setMessage(context.getString(R.string.journal_confirm_makeup,
                        date.getMonthValue(), date.getDayOfMonth()))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, i) -> {
                    if (!dialog.isShowing()) return;
                    dialog.dismiss();
                    submit.accept(entry);
                })
                .setOnDismissListener(d -> confirmation = null)
                .show();
    }
}
