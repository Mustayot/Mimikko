package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.TextStyle;
import java.time.temporal.ChronoUnit;
import java.util.Locale;
import java.util.function.BiConsumer;
import java.util.function.Consumer;

/** Make-up has its own route. Only a confirmed missing date reaches the existing transaction. */
final class MakeupDialog {
    private final MakeupCalendar calendar;
    private final BiConsumer<MakeupDialog, Journal.Entry> submit;
    private final AlertDialog dialog;
    private final ViewPager pages;
    private final Button previous, next;
    private final TextView title, notice;
    private final Button refresh;
    private boolean active, submitting;
    private Runnable retryRead;
    private AlertDialog confirmation;

    MakeupDialog(Context context, Journal journal, String result, Runnable back,
            Consumer<Journal.Entry> submit) {
        this(context, journal, result, null, back, (page, entry) -> page.leave(() -> submit.accept(entry)));
    }

    MakeupDialog(Context context, Journal journal, String result, YearMonth month, Runnable back,
            BiConsumer<MakeupDialog, Journal.Entry> submit) {
        this.submit = submit;
        calendar = new MakeupCalendar(journal);
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        LinearLayout box = column(builder.getContext());
        ScrollView scroll = new ScrollView(box.getContext());
        scroll.addView(box);
        Context themed = box.getContext();
        notice = new TextView(themed);
        box.addView(notice);
        caption(result);
        refresh = new Button(themed);
        refresh.setText(R.string.checkin_makeup_refresh);
        refresh.setVisibility(View.GONE);
        refresh.setOnClickListener(v -> {
            if (!live() || retryRead == null || !v.isAttachedToWindow() || !v.hasWindowFocus()) return;
            Runnable retry = retryRead;
            checking();
            retry.run();
        });
        box.addView(refresh);
        LinearLayout header = row(box);
        previous = button(header, "‹");
        previous.setContentDescription(themed.getString(R.string.journal_previous_month));
        title = new TextView(themed);
        title.setGravity(Gravity.CENTER);
        header.addView(title, weight(3));
        next = button(header, "›");
        next.setContentDescription(themed.getString(R.string.journal_next_month));
        LinearLayout week = row(box);
        LocalDate start = calendar.start(calendar.first);
        Locale locale = themed.getResources().getConfiguration().getLocales().get(0);
        for (int i = 0; i < 7; i++) {
            TextView label = new TextView(themed);
            label.setGravity(Gravity.CENTER);
            label.setText(start.plusDays(i).getDayOfWeek().getDisplayName(TextStyle.NARROW, locale));
            week.addView(label, weight(1));
        }
        pages = new ViewPager(themed);
        box.addView(pages);
        // ReSignCalendarView sizes the pager to the measured day row, not the screen.
        Button sample = new Button(themed, null, android.R.attr.borderlessButtonStyle);
        sample.setText("28✓");
        sample.measure(View.MeasureSpec.UNSPECIFIED, View.MeasureSpec.UNSPECIFIED);
        int rowHeight = Math.max(sample.getMeasuredHeight(),
                Math.round(48 * themed.getResources().getDisplayMetrics().density));
        int count = Math.toIntExact(ChronoUnit.MONTHS.between(calendar.first, calendar.last)) + 1;
        pages.setAdapter(new PagerAdapter() {
            @Override public int getCount() { return count; }
            @Override public boolean isViewFromObject(View view, Object object) { return view == object; }
            @Override public Object instantiateItem(ViewGroup container, int index) {
                LinearLayout grid = column(themed);
                YearMonth month = calendar.first.plusMonths(index);
                LocalDate first = calendar.start(month);
                for (int i = 0; i < calendar.cells(month); i += 7) {
                    LinearLayout days = row(grid);
                    days.getLayoutParams().height = rowHeight;
                    for (int j = 0; j < 7; j++) day(days, first.plusDays(i + j), index);
                }
                container.addView(grid);
                return grid;
            }
            @Override public void destroyItem(ViewGroup container, int index, Object view) {
                container.removeView((View) view);
            }
        });
        pages.addOnPageChangeListener(new ViewPager.SimpleOnPageChangeListener() {
            @Override public void onPageSelected(int index) { header(index, count, rowHeight); }
        });
        previous.setOnClickListener(v -> step(-1, count));
        next.setOnClickListener(v -> step(1, count));
        int initial = month == null ? count - 1 : (int) Math.max(0,
                Math.min(count - 1, ChronoUnit.MONTHS.between(calendar.first, month)));
        pages.setCurrentItem(initial, false);
        header(initial, count, rowHeight);
        dialog = builder.setTitle(R.string.journal_makeup_title).setView(scroll)
                .setNegativeButton(R.string.check_in_back, (d, i) -> {
                    if (live()) leave(back);
                })
                .setOnCancelListener(d -> {
                    if (active) leave(back);
                })
                .setOnDismissListener(d -> retire()).create();
    }

    private void header(int index, int count, int rowHeight) {
        YearMonth month = calendar.first.plusMonths(index);
        title.setText(title.getContext().getString(R.string.journal_month,
                month.getYear(), month.getMonthValue()));
        previous.setEnabled(index > 0);
        next.setEnabled(index + 1 < count);
        ViewGroup.LayoutParams size = pages.getLayoutParams();
        size.height = rowHeight * (calendar.cells(month) / 7);
        pages.setLayoutParams(size);
    }

    private void step(int delta, int count) {
        int nextPage = pages.getCurrentItem() + delta;
        if (live() && confirmation == null && nextPage >= 0 && nextPage < count) {
            pages.setCurrentItem(nextPage, true);
        }
    }

    AlertDialog show() {
        active = true;
        dialog.show();
        return dialog;
    }

    private boolean live() {
        return active && dialog.isShowing();
    }

    YearMonth month() {
        return calendar.first.plusMonths(pages.getCurrentItem());
    }

    void checking() {
        submitting = true;
        setRetry(null);
        caption(notice.getContext().getString(R.string.checkin_makeup_checking));
    }

    void rejected() {
        submitting = false;
        setRetry(null);
        caption(notice.getContext().getString(R.string.journal_changed));
    }

    void retryRefresh(Runnable action) {
        caption(notice.getContext().getString(R.string.checkin_makeup_unconfirmed));
        setRetry(action);
    }

    private void caption(String message) {
        notice.setText(message);
        notice.setVisibility(message == null ? View.GONE : View.VISIBLE);
    }

    private void setRetry(Runnable action) {
        retryRead = action;
        refresh.setVisibility(action == null ? View.GONE : View.VISIBLE);
    }

    private void retire() {
        active = false;
        retryRead = null;
        AlertDialog old = confirmation;
        confirmation = null;
        if (old != null) old.dismiss();
    }

    void close() {
        retire();
        dialog.dismiss();
    }

    private void leave(Runnable next) {
        close();
        next.run();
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

    private void day(LinearLayout row, LocalDate date, int index) {
        Journal.Entry entry = calendar.available(date);
        boolean stamped = calendar.stamped(date);
        Button day = button(row, Integer.toString(date.getDayOfMonth()) + (stamped ? "✓" : ""));
        day.setEnabled(entry != null);
        int label = stamped ? R.string.journal_done : R.string.journal_makeup;
        day.setContentDescription(entry == null && !stamped ? date.toString()
                : row.getContext().getString(label, date));
        if (entry != null) day.setOnClickListener(v -> {
            if (live() && pages.getCurrentItem() == index && day.isShown()) confirm(date, entry);
        });
    }

    private void confirm(LocalDate date, Journal.Entry entry) {
        if (!live() || submitting || confirmation != null) return;
        Context context = pages.getContext();
        confirmation = new AlertDialog.Builder(context)
                .setMessage(context.getString(R.string.journal_confirm_makeup,
                        date.getMonthValue(), date.getDayOfMonth()))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, i) -> {
                    if (live() && confirmation == d && confirmation.isShowing()) {
                        AlertDialog accepted = confirmation;
                        confirmation = null;
                        accepted.dismiss();
                        submit.accept(this, entry);
                    }
                })
                .setOnDismissListener(d -> {
                    if (confirmation == d) confirmation = null;
                })
                .show();
    }
}
