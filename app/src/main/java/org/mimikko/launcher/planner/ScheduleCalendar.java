package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.PagerSnapHelper;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.ViewGroup;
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
    private final View body;
    private final View dateArea;
    private final TextView day, month, weekday;
    private final DateTimeFormatter monthLabel;
    private final int accent;
    private AlertDialog dialog;
    private final String[] labels;

    ScheduleCalendar(Activity activity, LocalDate today, Predicate<LocalDate> hasTasks,
            BiConsumer<LinearLayout, LocalDate> rows) {
        this.activity = activity;
        pages = new SchedulePages(today);
        this.hasTasks = hasTasks;
        this.rows = rows;
        accent = activity.getColor(R.color.roster_calendar_accent);
        labels = activity.getResources().getStringArray(R.array.roster_days);
        monthLabel = DateTimeFormatter.ofPattern(activity.getString(R.string.roster_calendar_month_pattern),
                Locale.getDefault());
        body = activity.getLayoutInflater().inflate(R.layout.roster_calendar, null);
        dateArea = body.findViewById(R.id.roster_calendar_date);
        dateArea.setOnClickListener(v -> {
            if (ownsWindow(v)) today();
        });
        day = body.findViewById(R.id.roster_calendar_day);
        month = body.findViewById(R.id.roster_calendar_month);
        weekday = body.findViewById(R.id.roster_calendar_weekday);
        showDate();
        weeks = body.findViewById(R.id.roster_calendar_weeks);
        days = body.findViewById(R.id.roster_calendar_days);
        bindPager(weeks, true, pages::browse);
        bindPager(days, false, index -> select(index, false));
        days.scrollToPosition(pages.selected());
    }

    void show(Runnable dismiss) {
        TextView taskList = body.findViewById(R.id.roster_calendar_return);
        taskList.setText(R.string.roster_calendar_back_to_list);
        taskList.setOnClickListener(v -> {
            if (ownsWindow(v)) close();
        });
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
        return dialog != null && dialog.isShowing() && child.isAttachedToWindow()
                && child.isShown() && child.hasWindowFocus()
                && !activity.isFinishing() && !activity.isDestroyed();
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

    private void bindPager(RecyclerView list, boolean strip, IntConsumer settled) {
        LinearLayoutManager layout = new LinearLayoutManager(activity, RecyclerView.HORIZONTAL, false);
        list.setLayoutManager(layout);
        list.setAdapter(new CalendarAdapter(strip));
        new PagerSnapHelper().attachToRecyclerView(list);
        list.addOnScrollListener(new RecyclerView.OnScrollListener() {
            @Override public void onScrollStateChanged(RecyclerView view, int state) {
                if (state != RecyclerView.SCROLL_STATE_IDLE) return;
                int index = layout.findFirstCompletelyVisibleItemPosition();
                if (index != RecyclerView.NO_POSITION) settled.accept(index);
            }
        });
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
            if (strip) {
                LinearLayout week = (LinearLayout) activity.getLayoutInflater()
                        .inflate(R.layout.roster_calendar_week, parent, false);
                return new Page(week, week);
            }
            LinearLayout content = new LinearLayout(activity);
            content.setOrientation(LinearLayout.VERTICAL);
            ScrollView scroll = new ScrollView(activity);
            scroll.addView(content);
            scroll.setLayoutParams(new RecyclerView.LayoutParams(-1, -1));
            return new Page(scroll, content);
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
        View tab = activity.getLayoutInflater()
                .inflate(R.layout.roster_calendar_day, holder.content, false);
        tab.setSelected(selected);
        String description = fullDate.format(day);
        tab.setContentDescription(tasks ? activity.getString(R.string.roster_marked_day, description) : description);
        tab.setOnClickListener(v -> {
            if (!ownsWindow(v) || v.getParent() != holder.content) return;
            int week = holder.getAdapterPosition();
            if (week != RecyclerView.NO_POSITION) select(7 * week + cell, true);
        });
        TextView weekday = tab.findViewById(R.id.roster_calendar_cell_weekday);
        weekday.setText(labels[index % 7]);
        TextView number = tab.findViewById(R.id.roster_calendar_cell_number);
        number.setText(String.format(Locale.getDefault(), "%02d", day.getDayOfMonth()));
        int foreground = selected ? accent : Color.WHITE;
        number.setTextColor(foreground);
        View disk = tab.findViewById(R.id.roster_calendar_cell_disk);
        if (selected) disk.setBackground(circle(Color.WHITE));
        View mark = tab.findViewById(R.id.roster_calendar_cell_marker);
        mark.setBackground(circle(foreground));
        mark.setVisibility(tasks ? View.VISIBLE : View.GONE);
        holder.content.addView(tab);
    }

    private GradientDrawable circle(int color) {
        GradientDrawable result = new GradientDrawable();
        result.setShape(GradientDrawable.OVAL);
        result.setColor(color);
        return result;
    }
}
