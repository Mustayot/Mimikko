package com.android.launcher3.allapps;

import android.content.Context;
import android.graphics.Color;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;

import com.android.launcher3.Utilities;
import com.android.launcher3.allapps.search.DrawerSectionHeadings;
import com.android.launcher3.compat.AlphabeticIndexCompat;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.function.BooleanSupplier;
import java.util.function.Function;

/** Pure presentation inside one already-unlocked Hidden Apps picker window. */
public final class HiddenPickerIndex {
    private final LinearLayout panel, strip;
    private final ScrollView scroll;
    private final DrawerSectionRail rail;
    private final ViewGroup.LayoutParams previousParams;
    private final Map<String, View> starts;
    private final View.OnLayoutChangeListener laidOut = (v, l, t, r, b, ol, ot, or, ob) -> highlight();
    private final List<Map.Entry<String, View>> sections;
    private final BooleanSupplier owns;
    private boolean closed;

    public static <T> Map<String, List<T>> sections(Context context, Collection<T> items,
            Function<T, CharSequence> title) {
        AlphabeticIndexCompat index = new AlphabeticIndexCompat(context);
        DrawerSectionHeadings headings = new DrawerSectionHeadings();
        Locale locale = context.getResources().getConfiguration().getLocales().get(0);
        Map<String, List<T>> grouped = new LinkedHashMap<>();
        for (T item : items) {
            CharSequence label = title.apply(item);
            String trimmed = label == null ? "" : Utilities.trim(label);
            String initial = headings.heading(trimmed, locale,
                    () -> index.computeSectionName(trimmed));
            String section = initial == null || initial.isEmpty() ? "#" : initial;
            grouped.computeIfAbsent(section, unused -> new ArrayList<>()).add(item);
        }
        return grouped;
    }

    public static HiddenPickerIndex mount(LinearLayout panel, ScrollView scroll, int width,
            Map<String, View> starts, BooleanSupplier owns) {
        int position = panel.indexOfChild(scroll);
        if (position < 0 || starts.size() < 2) return null;
        return new HiddenPickerIndex(panel, scroll, position, width, starts, owns);
    }

    private HiddenPickerIndex(LinearLayout panel, ScrollView scroll, int position, int width,
            Map<String, View> starts, BooleanSupplier owns) {
        this.panel = panel;
        this.scroll = scroll;
        this.starts = new LinkedHashMap<>(starts);
        this.sections = new ArrayList<>(this.starts.entrySet());
        this.owns = owns;
        Context context = panel.getContext();
        rail = new DrawerSectionRail(new ContextThemeWrapper(context,
                android.R.style.Theme_Material_Light_NoActionBar), null);
        rail.setBackgroundColor(Color.WHITE);
        rail.bind(this::jump);
        rail.showSections(new ArrayList<>(this.starts.keySet()));

        previousParams = scroll.getLayoutParams();
        strip = new LinearLayout(context);
        strip.setOrientation(LinearLayout.HORIZONTAL);
        panel.removeView(scroll);
        strip.addView(scroll, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        strip.addView(rail, new LinearLayout.LayoutParams(width, ViewGroup.LayoutParams.MATCH_PARENT));
        panel.addView(strip, position, previousParams);
        scroll.setOnScrollChangeListener((v, x, y, oldX, oldY) -> highlight());
        scroll.addOnLayoutChangeListener(laidOut);
    }

    private boolean current() {
        return !closed && owns.getAsBoolean() && rail.isAttachedToWindow()
                && scroll.isAttachedToWindow() && rail.isShown() && scroll.isShown();
    }

    private void jump(String section) {
        if (!current()) return;
        View row = starts.get(section);
        if (row == null || !row.isAttachedToWindow() || !row.isLaidOut()
                || row.getParent() != scroll.getChildAt(0)) return;
        // The anchor is in the direct scroll child. No deferred motion survives picker exit.
        scroll.scrollTo(0, row.getTop());
        highlight();
    }

    private void highlight() {
        if (!current() || scroll.getChildCount() != 1) return;
        int top = scroll.getScrollY(), bottom = top + scroll.getHeight();
        Set<String> visible = new LinkedHashSet<>();
        for (int i = 0; i < sections.size(); i++) {
            Map.Entry<String, View> entry = sections.get(i);
            View row = entry.getValue();
            if (!row.isLaidOut()) continue;
            int nextTop = i + 1 == sections.size() ? scroll.getChildAt(0).getBottom()
                    : sections.get(i + 1).getValue().getTop();
            if (row.getTop() < bottom && nextTop > top) visible.add(entry.getKey());
        }
        rail.highlight(visible);
    }

    public void close(boolean restoreScroll) {
        if (closed) return;
        closed = true;
        rail.bind(ignored -> {});
        rail.showSections(Collections.emptyList());
        scroll.setOnScrollChangeListener(null);
        scroll.removeOnLayoutChangeListener(laidOut);
        int position = panel.indexOfChild(strip);
        if (restoreScroll && position >= 0) {
            strip.removeView(scroll);
            panel.removeView(strip);
            panel.addView(scroll, position, previousParams);
        }
        starts.clear();
        sections.clear();
    }
}
