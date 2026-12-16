package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.format.DateTimeFormatter;
import java.util.Locale;
import java.util.function.Consumer;

/** M225 local record list. There is no submit callback on this route. */
final class CheckInRecordDialog {
    private CheckInRecordDialog() {}

    static AlertDialog show(JournalDialogOwner owner, Context context, CheckInRecords page,
            Consumer<CheckInRecords.Window> navigate, Runnable back) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context)
                .setTitle(R.string.check_in_records)
                .setNegativeButton(R.string.check_in_back, (d, i) -> owner.click(d, back))
                .setOnCancelListener(d -> owner.cancel(d, back));
        if (page == null) {
            return owner.show(builder.setMessage(R.string.check_in_records_empty).create());
        }

        Context themed = builder.getContext();
        ScrollView scroll = new ScrollView(themed);
        LinearLayout box = new LinearLayout(themed);
        box.setOrientation(LinearLayout.VERTICAL);
        int margin = dp(themed, 10);
        box.setPadding(margin, 0, margin, margin);
        scroll.addView(box);
        TextView caption = new TextView(themed);
        caption.setTextSize(13);
        caption.setText(R.string.check_in_records_note);
        box.addView(caption);
        row(box, context.getString(R.string.check_in_date), context.getString(R.string.check_in_time),
                context.getString(R.string.check_in_status), true);

        Locale locale = context.getResources().getConfiguration().getLocales().get(0);
        DateTimeFormatter date = DateTimeFormatter.ofPattern(
                context.getString(R.string.check_in_date_format), locale);
        for (CheckInRecords.Day day : page.days) {
            String status;
            if (day.makeup()) {
                status = context.getString(R.string.check_in_record_makeup, day.recorded.format(date));
            } else {
                status = context.getString(day.recorded == null
                        ? R.string.check_in_record_none : R.string.check_in_record_success);
            }
            row(box, day.date.format(date), context.getString(R.string.check_in_no_time),
                    status, false);
        }
        if (page.older != null) {
            builder.setPositiveButton(R.string.check_in_older,
                    (d, i) -> owner.click(d, () -> navigate.accept(page.older)));
        }
        if (page.newer != null) {
            builder.setNeutralButton(R.string.check_in_newer,
                    (d, i) -> owner.click(d, () -> navigate.accept(page.newer)));
        }
        return owner.show(builder.setView(scroll).create());
    }

    // Official ir / h_ columns. Grow rather than clip enlarged text and dated make-up details.
    private static void row(LinearLayout box, String date, String time, String status, boolean header) {
        Context context = box.getContext();
        LinearLayout row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER_VERTICAL);
        if (header) {
            int inset = dp(context, 12);
            row.setPadding(0, inset, 0, inset);
        } else {
            row.setMinimumHeight(dp(context, 40));
        }
        int size = header ? 14 : 12;
        cell(row, date, size, 4.2f);
        if (!header) divider(row);
        cell(row, time, size, 2.4f);
        if (!header) divider(row);
        cell(row, status, size, 3.4f);
        box.addView(row);
    }

    private static void cell(LinearLayout row, String value, int size, float weight) {
        TextView label = new TextView(row.getContext());
        label.setTextSize(size);
        label.setText(value);
        label.setGravity(Gravity.CENTER);
        row.addView(label, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, weight));
    }

    private static void divider(LinearLayout row) {
        Context context = row.getContext();
        View line = new View(context);
        line.setBackgroundColor(0xffdfdfdf);
        row.addView(line, dp(context, 1), dp(context, 14));
    }

    private static int dp(Context context, int value) {
        return Math.round(context.getResources().getDisplayMetrics().density * value);
    }
}
