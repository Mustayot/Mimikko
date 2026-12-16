package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.PagerSnapHelper;
import android.support.v7.widget.RecyclerView;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.FormatStyle;
import java.util.Locale;
import java.util.function.BiConsumer;
import java.util.function.IntConsumer;
import java.util.function.Predicate;

/** ScheduleActivity: scrolling the strip alone browses weeks, not daily tasks. */
final class ScheduleCalendar {
    private final Activity activity;
    private final SchedulePages pages;
    private final Predicate<LocalDate> hasTasks;
    private final BiConsumer<LinearLayout, LocalDate> rows;
    private final DateTimeFormatter fullDate = DateTimeFormatter.ofLocalizedDate(FormatStyle.FULL);
    private final RecyclerView weeks;
    private final RecyclerView days;
    private final LinearLayout dateArea;
    private final TextView day, month, weekday;
    private final DateTimeFormatter monthLabel;
    private AlertDialog dialog;
    private final String[] labels;

    ScheduleCalendar(Activity activity, LocalDate today, Predicate<LocalDate> hasTasks,
            BiConsumer<LinearLayout, LocalDate> rows) {
        this.activity = activity;
        pages = new SchedulePages(today);
        this.hasTasks = hasTasks;
        this.rows = rows;
        labels = activity.getResources().getStringArray(R.array.roster_days);
        monthLabel = DateTimeFormatter.ofPattern(activity.getString(R.string.roster_calendar_month_pattern),
                Locale.getDefault());
        dateArea = new LinearLayout(activity);
        dateArea.setGravity(Gravity.CENTER_VERTICAL);
        dateArea.setFocusable(true);
        dateArea.setBackgroundResource(android.R.drawable.list_selector_background);
        dateArea.setOnClickListener(v -> {
            if (ownsWindow(v)) today();
        });
        day = dateLabel(47);
        dateArea.addView(day);
        LinearLayout stacked = new LinearLayout(activity);
        stacked.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams monthParams = new LinearLayout.LayoutParams(0, -2, 1);
        monthParams.setMarginStart(dp(12));
        dateArea.addView(stacked, monthParams);
        month = dateLabel(16);
        weekday = dateLabel(16);
        stacked.addView(month);
        stacked.addView(weekday);
        showDate();
        weeks = pager(true, pages::browse);
        days = pager(false, index -> select(index, false));
        days.scrollToPosition(pages.selected());
    }

    void show(Runnable dismiss) {
        LinearLayout body = new LinearLayout(activity);
        body.setOrientation(LinearLayout.VERTICAL);
        LinearLayout header = new LinearLayout(activity);
        header.setBackgroundColor(RosterView.ACCENT);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(15), 0, dp(15), 0);
        header.setMinimumHeight(dp(60));
        header.addView(dateArea, new LinearLayout.LayoutParams(0, -2, 1));
        Button taskList = new Button(activity);
        taskList.setAllCaps(false);
        taskList.setText(R.string.roster_calendar_back_to_list);
        taskList.setOnClickListener(v -> {
            if (ownsWindow(v)) close();
        });
        header.addView(taskList);
        body.addView(header, -1, -2);
        body.addView(weeks, -1, dp(76));
        body.addView(days, new LinearLayout.LayoutParams(-1, 0, 1));
        AlertDialog window = new AlertDialog.Builder(activity).setView(body).create();
        window.setOnDismissListener(d -> {
            dialog = null;
            dismiss.run();
        });
        NotebookActions.secure(window);
        dialog = window;
        try {
            window.show();
            window.getWindow().setLayout(-1, -1);
        } catch (RuntimeException unavailable) {
            close();
            throw unavailable;
        }
    }

    void close() {
        AlertDialog window = dialog;
        dialog = null;
        if (window != null) window.dismiss();
    }

    private boolean ownsWindow(View child) {
        return dialog != null && dialog.isShowing() && child.hasWindowFocus()
                && !activity.isFinishing() && !activity.isDestroyed();
    }

    private TextView dateLabel(int size) {
        TextView label = new TextView(activity);
        label.setTextColor(Color.WHITE);
        label.setTextSize(size);
        label.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        return label;
    }

    private void showDate() {
        LocalDate selected = pages.date();
        day.setText(String.format(Locale.getDefault(), "%02d", selected.getDayOfMonth()));
        month.setText(monthLabel.format(selected));
        weekday.setText(labels[selected.getDayOfWeek().getValue() % 7]);
        dateArea.setContentDescription(activity.getString(R.string.roster_calendar_today_date,
                fullDate.format(selected)));
    }

    private void today() {
        // Original hot area does nothing while today is already the selected day.
        if (pages.selected() != pages.today()) select(pages.today(), true);
    }

    private RecyclerView pager(boolean strip, IntConsumer settled) {
        RecyclerView list = new RecyclerView(activity);
        LinearLayoutManager layout = new LinearLayoutManager(activity, RecyclerView.HORIZONTAL, false);
        list.setLayoutManager(layout);
        list.setOverScrollMode(View.OVER_SCROLL_NEVER);
        list.setAdapter(new CalendarAdapter(strip));
        new PagerSnapHelper().attachToRecyclerView(list);
        list.addOnScrollListener(new RecyclerView.OnScrollListener() {
            @Override public void onScrollStateChanged(RecyclerView view, int state) {
                if (state != RecyclerView.SCROLL_STATE_IDLE) return;
                int index = layout.findFirstCompletelyVisibleItemPosition();
                if (index != RecyclerView.NO_POSITION) settled.accept(index);
            }
        });
        return list;
    }

    private void select(int index, boolean fromStrip) {
        int previousWeek = pages.week();
        pages.select(index, () -> {
            showDate();
            if (pages.week() != previousWeek || fromStrip) weeks.scrollToPosition(pages.week());
            weeks.getAdapter().notifyDataSetChanged();
            if (fromStrip) days.scrollToPosition(index);
        });
    }

    void refresh() {
        weeks.getAdapter().notifyDataSetChanged();
        days.getAdapter().notifyDataSetChanged();
    }

    private final class CalendarAdapter extends RecyclerView.Adapter<Page> {
        private final boolean strip;

        CalendarAdapter(boolean strip) {
            this.strip = strip;
        }

        @Override public int getItemCount() {
            return strip ? Roster.DAYS / 7 : Roster.DAYS;
        }

        @Override public Page onCreateViewHolder(ViewGroup parent, int type) {
            LinearLayout content = new LinearLayout(activity);
            View page = content;
            if (strip) {
                content.setBackgroundColor(RosterView.ACCENT);
            } else {
                content.setOrientation(LinearLayout.VERTICAL);
                ScrollView scroll = new ScrollView(activity);
                scroll.addView(content);
                page = scroll;
            }
            page.setLayoutParams(new RecyclerView.LayoutParams(-1, -1));
            return new Page(page, content);
        }

        @Override public void onBindViewHolder(Page holder, int position) {
            holder.content.removeAllViews();
            if (strip) {
                for (int i = 0; i < 7; i++) dayTab(holder, 7 * position + i, i);
            } else {
                LocalDate date = pages.date(position);
                if (!date.equals(holder.boundDate)) holder.itemView.scrollTo(0, 0);
                holder.boundDate = date;
                rows.accept(holder.content, date);
            }
        }
    }

    private static final class Page extends RecyclerView.ViewHolder {
        final LinearLayout content;
        LocalDate boundDate;

        Page(View view, LinearLayout content) {
            super(view);
            this.content = content;
        }
    }

    private void dayTab(Page holder, int index, int cell) {
        LocalDate day = pages.date(index);
        boolean selected = pages.selected() == index;
        boolean tasks = hasTasks.test(day);
        LinearLayout tab = new LinearLayout(activity);
        tab.setOrientation(LinearLayout.VERTICAL);
        tab.setGravity(Gravity.CENTER);
        tab.setFocusable(true);
        tab.setSelected(selected);
        String description = fullDate.format(day);
        tab.setContentDescription(tasks ? activity.getString(R.string.roster_marked_day, description) : description);
        tab.setOnClickListener(v -> {
            if (!ownsWindow(v) || v.getParent() != holder.content) return;
            int week = holder.getAdapterPosition();
            if (week != RecyclerView.NO_POSITION) select(7 * week + cell, true);
        });
        TextView weekday = new TextView(activity);
        weekday.setText(labels[index % 7]);
        weekday.setTextSize(13);
        weekday.setTextColor(0x99ffffff);
        tab.addView(weekday);
        TextView number = new TextView(activity);
        number.setGravity(Gravity.CENTER);
        number.setTextSize(13);
        number.setText(String.format(Locale.getDefault(), "%02d", day.getDayOfMonth()));
        number.setTextColor(selected ? RosterView.ACCENT : Color.WHITE);
        if (selected) number.setBackground(circle(Color.WHITE));
        tab.addView(number, dp(30), dp(30));
        View mark = new View(activity);
        mark.setBackground(circle(Color.WHITE));
        mark.setVisibility(tasks ? View.VISIBLE : View.INVISIBLE);
        tab.addView(mark, dp(4), dp(4));
        holder.content.addView(tab, new LinearLayout.LayoutParams(0, -1, 1));
    }

    private GradientDrawable circle(int color) {
        GradientDrawable result = new GradientDrawable();
        result.setShape(GradientDrawable.OVAL);
        result.setColor(color);
        return result;
    }

    private int dp(int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
