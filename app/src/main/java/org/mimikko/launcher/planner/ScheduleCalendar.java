package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.PagerSnapHelper;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;
import com.android.launcher3.RosterSkin;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.FormatStyle;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.function.BiConsumer;
import java.util.function.Predicate;

/** ScheduleActivity: scrolling the strip alone browses weeks, not daily tasks. */
final class ScheduleCalendar {
    private final Activity activity;
    private final SchedulePages pages;
    private final Predicate<LocalDate> hasTasks;
    private final BiConsumer<LinearLayout, LocalDate> rows;
    private final DateTimeFormatter fullDate = DateTimeFormatter.ofLocalizedDate(FormatStyle.FULL);
    private final RecyclerView weeks;
    private final ViewPager days;
    private final DayAdapter dayPages = new DayAdapter();
    private ViewTreeObserver dayFocusTree;
    private final ViewTreeObserver.OnWindowFocusChangeListener dayFocus = this::restoreDay;
    private final View body;
    private final View dateArea;
    private final ScheduleCalendarHint hint;
    private final TextView day, month, weekday;
    private final DateTimeFormatter monthLabel;
    private final int accent;
    private Integer customWeekAccent;
    private AlertDialog dialog;
    private final String[] labels;

    ScheduleCalendar(Activity activity, SchedulePages pages, Predicate<LocalDate> hasTasks,
            BiConsumer<LinearLayout, LocalDate> rows) {
        this.activity = activity;
        this.pages = pages;
        this.hasTasks = hasTasks;
        this.rows = rows;
        accent = activity.getColor(R.color.roster_calendar_accent);
        labels = activity.getResources().getStringArray(R.array.roster_days);
        monthLabel = DateTimeFormatter.ofPattern(activity.getString(R.string.roster_calendar_month_pattern),
                Locale.getDefault());
        body = activity.getLayoutInflater().inflate(R.layout.roster_calendar, null);
        hint = new ScheduleCalendarHint(activity, (ViewGroup) body);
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
        bindWeekStrip();
        bindDays();
    }

    void show(boolean showHint, Runnable dismiss) {
        TextView taskList = body.findViewById(R.id.roster_calendar_return);
        taskList.setText(R.string.roster_calendar_back_to_list);
        taskList.setOnClickListener(v -> {
            if (ownsWindow(v)) close();
        });
        AlertDialog window = new AlertDialog.Builder(activity).setView(hint.surface()).create();
        window.setOnDismissListener(d -> {
            if (dialog != null && dialog != window) return;
            hint.stop();
            stopDayFocus();
            dialog = null;
            dismiss.run();
        });
        NotebookActions.secure(window);
        dialog = window;
        try {
            window.show();
            window.getWindow().setLayout(-1, -1);
            RosterSkin.bindWithAccent(activity, window.getWindow(), body,
                    body.findViewById(R.id.roster_calendar_header), null,
                    new TextView[]{day, month, weekday, taskList}, this::setWeekAccent);
            if (dialog == window && window.isShowing()) {
                dayFocusTree = days.getViewTreeObserver();
                dayFocusTree.addOnWindowFocusChangeListener(dayFocus);
                restoreDay(days.hasWindowFocus());
                // Recreation is not a new visit and must not acknowledge the guide.
                if (showHint) hint.start(() -> dialog == window && window.isShowing() && ownsWindow(body));
            }
        } catch (RuntimeException unavailable) {
            close();
            throw unavailable;
        }
    }

    long[] save() {
        // Activity can save after pausing, before the owned dialog is destroyed.
        if (dialog == null || !dialog.isShowing() || !body.isAttachedToWindow() || !body.isShown()
                || activity.isFinishing() || activity.isDestroyed()) return null;
        return pages.save();
    }

    void close() {
        AlertDialog window = dialog;
        dialog = null;
        hint.stop();
        stopDayFocus();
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

    private void bindWeekStrip() {
        LinearLayoutManager layout = new LinearLayoutManager(activity, RecyclerView.HORIZONTAL, false);
        weeks.setLayoutManager(layout);
        weeks.setAdapter(new WeekAdapter());
        new PagerSnapHelper().attachToRecyclerView(weeks);
        if (pages.week() != 0) layout.scrollToPosition(pages.week());
        weeks.addOnScrollListener(new RecyclerView.OnScrollListener() {
            @Override public void onScrollStateChanged(RecyclerView view, int state) {
                if (state != RecyclerView.SCROLL_STATE_IDLE || !ownsWindow(view)) return;
                int index = layout.findFirstCompletelyVisibleItemPosition();
                if (index != RecyclerView.NO_POSITION) pages.browse(index);
            }
        });
    }

    private void bindDays() {
        days.setAdapter(dayPages);
        days.setCurrentItem(pages.selected(), false);
        days.addOnPageChangeListener(new ViewPager.SimpleOnPageChangeListener() {
            @Override public void onPageSelected(int index) {
                if (index != pages.selected() && index == days.getCurrentItem() && ownsWindow(days)) {
                    select(index, false);
                }
            }
        });
    }

    private void restoreDay(boolean focused) {
        if (focused && ownsWindow(days) && days.getCurrentItem() != pages.selected()) {
            // A selection from a covered window must not change the visible diary on return.
            days.setCurrentItem(pages.selected(), false);
        }
    }

    private void stopDayFocus() {
        ViewTreeObserver tree = dayFocusTree;
        dayFocusTree = null;
        if (tree != null && tree.isAlive()) tree.removeOnWindowFocusChangeListener(dayFocus);
    }

    private void select(int index, boolean fromStrip) {
        int previousWeek = pages.week();
        pages.select(index, () -> {
            showDate();
            if (pages.week() != previousWeek || fromStrip) weeks.scrollToPosition(pages.week());
            weeks.getAdapter().notifyDataSetChanged();
            if (fromStrip && days.getCurrentItem() != index) days.setCurrentItem(index, true);
        });
    }

    void refresh() {
        weeks.getAdapter().notifyDataSetChanged();
        dayPages.refresh();
    }

    private void setWeekAccent(Integer customAccent) {
        customWeekAccent = customAccent;
        for (int i = 0; i < weeks.getChildCount(); i++) {
            paintWeek((LinearLayout) weeks.getChildAt(i), customAccent);
        }
    }

    private void paintWeek(LinearLayout week, Integer customAccent) {
        week.setBackgroundColor(customAccent == null ? accent : RosterSkin.CUSTOM_TOOLBAR_COLOR);
        int selectedAccent = customAccent == null ? accent : customAccent;
        for (int i = 0; i < week.getChildCount(); i++) {
            View tab = week.getChildAt(i);
            int foreground = tab.isSelected() ? selectedAccent : Color.WHITE;
            TextView number = tab.findViewById(R.id.roster_calendar_cell_number);
            number.setTextColor(foreground);
            View mark = tab.findViewById(R.id.roster_calendar_cell_marker);
            mark.setBackground(circle(foreground));
        }
    }

    private final class WeekAdapter extends RecyclerView.Adapter<Week> {
        @Override public int getItemCount() { return Roster.DAYS / 7; }

        @Override public Week onCreateViewHolder(ViewGroup parent, int type) {
            return new Week((LinearLayout) activity.getLayoutInflater()
                    .inflate(R.layout.roster_calendar_week, parent, false));
        }

        @Override public void onBindViewHolder(Week holder, int position) {
            holder.content.removeAllViews();
            for (int i = 0; i < 7; i++) dayTab(holder, 7 * position + i, i);
            paintWeek(holder.content, customWeekAccent);
        }

        @Override public void onViewAttachedToWindow(Week holder) {
            // A cached week can attach without another bind.
            paintWeek(holder.content, customWeekAccent);
        }

        @Override public void onViewDetachedFromWindow(Week holder) {
            paintWeek(holder.content, null);
        }
    }

    private static final class Week extends RecyclerView.ViewHolder {
        final LinearLayout content;

        Week(LinearLayout content) {
            super(content);
            this.content = content;
        }
    }

    private final class DayAdapter extends PagerAdapter {
        private final Map<Integer, DayScroll> mounted = new HashMap<>();
        private final int[] readingPositions = new int[Roster.DAYS];

        @Override public int getCount() { return Roster.DAYS; }

        @Override public boolean isViewFromObject(View view, Object page) { return view == page; }

        @Override public Object instantiateItem(ViewGroup container, int position) {
            LinearLayout content = new LinearLayout(activity);
            content.setOrientation(LinearLayout.VERTICAL);
            DayScroll scroll = new DayScroll(content, readingPositions[position]);
            container.addView(scroll);
            mounted.put(position, scroll);
            rows.accept(content, pages.date(position));
            return scroll;
        }

        @Override public void destroyItem(ViewGroup container, int position, Object page) {
            DayScroll scroll = (DayScroll) page;
            if (mounted.get(position) == scroll) {
                readingPositions[position] = scroll.readingPosition();
                mounted.remove(position);
            }
            container.removeView(scroll);
        }

        void refresh() {
            for (Map.Entry<Integer, DayScroll> page : mounted.entrySet()) {
                LinearLayout content = page.getValue().content;
                content.removeAllViews();
                rows.accept(content, pages.date(page.getKey()));
            }
        }

        private final class DayScroll extends ScrollView {
            final LinearLayout content;
            private int pendingPosition;

            DayScroll(LinearLayout content, int position) {
                super(activity);
                this.content = content;
                pendingPosition = position;
                addView(content);
            }

            int readingPosition() {
                // Pager population can retire the new view before it gets its first layout.
                return pendingPosition >= 0 ? pendingPosition : Math.max(0, getScrollY());
            }

            @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
                super.onLayout(changed, left, top, right, bottom);
                if (pendingPosition < 0) return;
                int position = pendingPosition;
                pendingPosition = -1;
                // The actual populated child bounds clamp the position after the list changes.
                scrollTo(0, position);
            }
        }
    }

    private void dayTab(Week holder, int index, int cell) {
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
        View disk = tab.findViewById(R.id.roster_calendar_cell_disk);
        if (selected) disk.setBackground(circle(Color.WHITE));
        View mark = tab.findViewById(R.id.roster_calendar_cell_marker);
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
