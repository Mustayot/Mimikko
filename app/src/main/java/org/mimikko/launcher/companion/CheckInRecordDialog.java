package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.format.DateTimeFormatter;
import java.util.Locale;
import java.util.function.Consumer;

/** M225 local record list. There is no submit callback on this route. */
final class CheckInRecordDialog {
    private static final int PAGE_COLOR = 0xfffff1f3;
    private static final int TITLE_INK = 0xff332025;

    private CheckInRecordDialog() {}

    static AlertDialog show(JournalDialogOwner owner, Context context, CheckInRecords page,
            Consumer<CheckInRecords.Window> navigate, Runnable back) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context,
                android.R.style.Theme_Material_Light_NoActionBar);
        Context themed = builder.getContext();
        LinearLayout root = column(themed);
        root.setBackgroundColor(PAGE_COLOR);
        // d7 toolbar stays above bu's caption, table header and independently scrolling rows.
        LinearLayout toolbar = new LinearLayout(themed);
        toolbar.setGravity(Gravity.CENTER_VERTICAL);
        toolbar.setBackgroundColor(0xfff7657c);
        Button backAction = action(themed, R.string.check_in_back);
        backAction.setTextColor(TITLE_INK);
        toolbar.addView(backAction);
        TextView title = new TextView(themed);
        title.setText(R.string.check_in_records);
        title.setTextSize(20);
        title.setTextColor(TITLE_INK);
        title.setTypeface(title.getTypeface(), Typeface.BOLD);
        title.setPadding(dp(themed, 5), dp(themed, 12), dp(themed, 13), dp(themed, 8));
        toolbar.addView(title, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
        root.addView(toolbar);

        TextView caption = new TextView(themed);
        caption.setTextSize(13);
        caption.setText(R.string.check_in_records_note);
        caption.setTextColor(TITLE_INK);
        caption.setBackgroundColor(0xfff7657c);
        caption.setPaddingRelative(dp(themed, 45), 0, dp(themed, 30), dp(themed, 12));
        root.addView(caption);

        LinearLayout table = column(themed);
        int margin = dp(themed, 13);
        table.setPadding(margin, dp(themed, 10), margin, dp(themed, 10));
        root.addView(table, weightedViewport());
        row(table, context.getString(R.string.check_in_date), context.getString(R.string.check_in_time),
                context.getString(R.string.check_in_status), true);

        ScrollView scroll = new ScrollView(themed);
        scroll.setOverScrollMode(View.OVER_SCROLL_NEVER);
        scroll.setFillViewport(true);
        scroll.setBackgroundColor(0xffffffff);
        table.addView(scroll, weightedViewport());
        LinearLayout rows = column(themed);
        scroll.addView(rows, LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        bindRows(context, page, rows);

        AlertDialog dialog = builder.setOnCancelListener(d -> owner.cancel(d, back)).create();
        dialog.setView(root, 0, 0, 0, 0);
        dialog.setCanceledOnTouchOutside(false);
        backAction.setOnClickListener(v -> owner.click(dialog, back));
        if (page != null && (page.older != null || page.newer != null)) {
            LinearLayout navigation = new LinearLayout(themed);
            root.addView(navigation);
            // The local store retains explicit paging; never imply a server load.
            pageAction(owner, dialog, navigation, R.string.check_in_older, navigate, page.older);
            pageAction(owner, dialog, navigation, R.string.check_in_newer, navigate, page.newer);
        }
        owner.show(dialog);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(PAGE_COLOR));
            window.setLayout(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.MATCH_PARENT);
        }
        return dialog;
    }

    private static void bindRows(Context context, CheckInRecords page, LinearLayout rows) {
        if (page == null || page.days.isEmpty()) {
            TextView empty = new TextView(rows.getContext());
            empty.setText(R.string.check_in_records_empty);
            empty.setTextColor(0xff666666);
            empty.setGravity(Gravity.CENTER);
            int inset = dp(rows.getContext(), 24);
            empty.setPadding(inset, inset, inset, inset);
            rows.addView(empty);
            return;
        }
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
            row(rows, day.date.format(date), context.getString(R.string.check_in_no_time),
                    status, false);
        }
    }

    private static void pageAction(JournalDialogOwner owner, AlertDialog dialog, LinearLayout row,
            int label, Consumer<CheckInRecords.Window> navigate, CheckInRecords.Window destination) {
        if (destination == null) return;
        Button button = action(row.getContext(), label);
        button.setOnClickListener(v -> owner.click(dialog, () -> navigate.accept(destination)));
        row.addView(button, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
    }

    private static Button action(Context context, int label) {
        Button action = new Button(context, null, android.R.attr.borderlessButtonStyle);
        action.setAllCaps(false);
        action.setMinimumHeight(dp(context, 48));
        action.setText(label);
        return action;
    }

    private static LinearLayout column(Context context) {
        LinearLayout box = new LinearLayout(context);
        box.setOrientation(LinearLayout.VERTICAL);
        return box;
    }

    private static LinearLayout.LayoutParams weightedViewport() {
        return new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1);
    }

    // Official ir / h_ columns. Grow rather than clip enlarged text and dated make-up details.
    private static void row(LinearLayout box, String date, String time, String status, boolean header) {
        Context context = box.getContext();
        LinearLayout row = new LinearLayout(context);
        row.setGravity(Gravity.CENTER_VERTICAL);
        if (header) {
            int inset = dp(context, 12);
            row.setPadding(0, inset, 0, inset);
            row.setBackgroundColor(0xfff3f3f3);
        } else {
            row.setMinimumHeight(dp(context, 40));
        }
        int size = header ? 14 : 12;
        int ink = header ? 0xff333333 : 0xff666666;
        cell(row, date, size, ink, 4.2f);
        if (!header) divider(row);
        cell(row, time, size, ink, 2.4f);
        if (!header) divider(row);
        cell(row, status, size, ink, 3.4f);
        box.addView(row);
    }

    private static void cell(LinearLayout row, String value, int size, int ink, float weight) {
        TextView label = new TextView(row.getContext());
        label.setTextSize(size);
        label.setTextColor(ink);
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
