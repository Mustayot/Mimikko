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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.function.BiConsumer;
import java.util.function.Consumer;

/** Make-up has its own route. Only a confirmed missing date reaches the existing transaction. */
final class MakeupDialog {
    private MakeupCalendar calendar;
    private final Map<View, List<DayCell>> grids = new HashMap<>();
    private final BiConsumer<MakeupDialog, Journal.Entry> submit;
    private final AlertDialog dialog;
    private final ViewPager pages;
    private final Button previous, next;
    private final TextView title, notice;
    private final Button refresh;
    private final int rowHeight;
    private int months;
    private boolean active, submitting;
    private Runnable retryRead;
    private AlertDialog confirmation;
    private DayCell focusedDate;

    MakeupDialog(Context context, Journal journal, String result, Runnable back,
            Consumer<Journal.Entry> submit) {
        this(context, journal, result, back, (page, entry) -> page.leave(() -> submit.accept(entry)));
    }

    MakeupDialog(Context context, Journal journal, String result, Runnable back,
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
            if (!live() || retryRead == null || !v.isShown()
                    || !v.isAttachedToWindow() || !v.hasWindowFocus()) return;
            Runnable retry = retryRead;
            setRetry(null);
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
        rowHeight = Math.max(sample.getMeasuredHeight(),
                Math.round(48 * themed.getResources().getDisplayMetrics().density));
        pages.addOnPageChangeListener(new ViewPager.SimpleOnPageChangeListener() {
            @Override public void onPageSelected(int index) { header(index); }
        });
        previous.setOnClickListener(v -> step(-1));
        next.setOnClickListener(v -> step(1));
        mountMonths(null);
        dialog = builder.setTitle(R.string.journal_makeup_title).setView(scroll)
                .setNegativeButton(R.string.check_in_back, (d, i) -> {
                    if (live()) leave(back);
                })
                .setOnCancelListener(d -> {
                    if (active) leave(back);
                })
                .setOnDismissListener(d -> retire()).create();
    }

    private void mountMonths(YearMonth preferred) {
        YearMonth firstMonth = calendar.first;
        int count = Math.toIntExact(ChronoUnit.MONTHS.between(firstMonth, calendar.last)) + 1;
        months = count;
        grids.clear();
        pages.setAdapter(new PagerAdapter() {
            @Override public int getCount() { return count; }
            @Override public boolean isViewFromObject(View view, Object object) { return view == object; }
            @Override public Object instantiateItem(ViewGroup container, int index) {
                LinearLayout grid = column(pages.getContext());
                List<DayCell> cells = new ArrayList<>();
                grids.put(grid, cells);
                YearMonth month = firstMonth.plusMonths(index);
                LocalDate first = calendar.start(month);
                for (int i = 0; i < calendar.cells(month); i += 7) {
                    LinearLayout days = row(grid);
                    days.getLayoutParams().height = rowHeight;
                    for (int j = 0; j < 7; j++) cells.add(day(grid, days, first.plusDays(i + j), index));
                }
                container.addView(grid);
                return grid;
            }
            @Override public void destroyItem(ViewGroup container, int index, Object view) {
                grids.remove(view);
                container.removeView((View) view);
            }
        });
        int initial = preferred == null ? count - 1 : (int) Math.max(0,
                Math.min(count - 1, ChronoUnit.MONTHS.between(firstMonth, preferred)));
        pages.setCurrentItem(initial, false);
        header(initial);
    }

    private void header(int index) {
        if (index < 0 || index >= months) return;
        YearMonth month = calendar.first.plusMonths(index);
        title.setText(title.getContext().getString(R.string.journal_month,
                month.getYear(), month.getMonthValue()));
        previous.setEnabled(index > 0);
        next.setEnabled(index + 1 < months);
        ViewGroup.LayoutParams size = pages.getLayoutParams();
        size.height = rowHeight * (calendar.cells(month) / 7);
        pages.setLayoutParams(size);
    }

    private void step(int delta) {
        int nextPage = pages.getCurrentItem() + delta;
        if (live() && confirmation == null && nextPage >= 0 && nextPage < months) {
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
        refreshCells();
        caption(notice.getContext().getString(R.string.checkin_makeup_checking));
    }

    void rejected() {
        submitting = false;
        setRetry(null);
        refreshCells();
        caption(notice.getContext().getString(R.string.journal_changed));
        DayCell restore = focusedDate;
        focusedDate = null;
        if (restore != null && grids.containsKey(restore.grid) && pages.getCurrentItem() == restore.index
                && restore.button.isEnabled() && restore.button.isShown() && restore.button.isAttachedToWindow()) {
            restore.button.requestFocus();
        }
    }

    void rejected(Journal updated) {
        YearMonth selected = month();
        MakeupCalendar next = new MakeupCalendar(updated);
        boolean samePages = next.first.equals(calendar.first) && next.last.equals(calendar.last);
        calendar = next;
        if (!samePages) mountMonths(selected);
        rejected();
    }

    void retryRefresh(Runnable action) {
        submitting = true;
        refreshCells();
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
        grids.clear();
        focusedDate = null;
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

    private static final class DayCell {
        final View grid;
        final LocalDate date;
        final Button button;
        final int index;

        DayCell(View grid, LocalDate date, Button button, int index) {
            this.grid = grid;
            this.date = date;
            this.button = button;
            this.index = index;
        }
    }

    private DayCell day(View grid, LinearLayout row, LocalDate date, int index) {
        DayCell cell = new DayCell(grid, date, button(row, ""), index);
        bindCell(cell);
        cell.button.setOnClickListener(v -> {
            if (!live() || submitting || !v.isEnabled() || !v.isShown()
                    || !grids.containsKey(grid) || pages.getCurrentItem() != index) return;
            Journal.Entry entry = calendar.available(date);
            if (entry != null) confirm(cell, entry);
        });
        return cell;
    }

    private void refreshCells() {
        for (List<DayCell> cells : grids.values()) {
            for (DayCell cell : cells) bindCell(cell);
        }
    }

    private void bindCell(DayCell cell) {
        LocalDate date = cell.date;
        boolean available = calendar.available(date) != null;
        boolean stamped = calendar.stamped(date);
        cell.button.setText(Integer.toString(date.getDayOfMonth()) + (stamped ? "✓" : ""));
        cell.button.setEnabled(available && !submitting);
        int label = stamped ? R.string.journal_done : R.string.journal_makeup;
        cell.button.setContentDescription(available || stamped
                ? cell.button.getContext().getString(label, date) : date.toString());
    }

    private void confirm(DayCell cell, Journal.Entry entry) {
        if (!live() || submitting || confirmation != null) return;
        Context context = pages.getContext();
        LocalDate date = cell.date;
        boolean restoreFocus = cell.button.hasFocus();
        confirmation = new AlertDialog.Builder(context)
                .setMessage(context.getString(R.string.journal_confirm_makeup,
                        date.getMonthValue(), date.getDayOfMonth()))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, i) -> {
                    if (live() && confirmation == d && confirmation.isShowing()) {
                        AlertDialog accepted = confirmation;
                        focusedDate = restoreFocus ? cell : null;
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
