package com.android.launcher3.allapps;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.function.Consumer;
import java.util.function.IntUnaryOperator;

/** Populated section labels. A finger may scrub; each label also works with keyboard or TalkBack. */
public final class DrawerSectionRail extends LinearLayout {
    private List<String> labels = Collections.emptyList();
    private Consumer<String> select = label -> {};
    private final Rect glyph = new Rect();
    private final int interval;
    private ColorStateList colors;
    private FrameLayout overlay;
    private final IntUnaryOperator labelTop = i -> getChildAt(i).getTop();
    private final IntUnaryOperator labelBottom = i -> getChildAt(i).getBottom();
    private int pointer = -1;
    private int band = -1;

    public DrawerSectionRail(Context context, AttributeSet attrs) {
        super(context, attrs);
        setOrientation(VERTICAL);
        setGravity(Gravity.CENTER_VERTICAL);
        interval = Math.round(8 * getResources().getDisplayMetrics().density);
        colors = labelColors(context);
        setVisibility(GONE);
    }

    private static ColorStateList labelColors(Context context) {
        // The classic drawer uses light ink. Retain readable theme colors on a light Launcher3 page.
        TypedArray theme = context.obtainStyledAttributes(new int[] {
                android.R.attr.textColorPrimary, android.R.attr.textColorSecondary});
        try {
            int active = theme.getColor(0, Color.BLACK);
            int normal = theme.getColor(1, Color.DKGRAY);
            if (Color.luminance(active) > 0.5f) {
                active = Color.WHITE;
                normal = 0xffc1c1c1;
            }
            return new ColorStateList(new int[][] {{android.R.attr.state_selected}, {}},
                    new int[] {active, normal});
        } finally {
            theme.recycle();
        }
    }

    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        if (labels.isEmpty() || MeasureSpec.getMode(heightSpec) == MeasureSpec.UNSPECIFIED) {
            super.onMeasure(widthSpec, heightSpec);
            return;
        }
        TextView first = (TextView) getChildAt(0);
        first.getPaint().getTextBounds("#", 0, 1, glyph);
        if (overlay != null) {
            // j6: wrap the measured # plus an 8dp interval and 8dp right inset. The
            // donor centers the glyphs in that entire width, including the inset.
            int width = resolveSize(glyph.width() + interval * 2, widthSpec);
            int height = resolveSize(labels.size() * (glyph.height() + interval), heightSpec);
            super.onMeasure(MeasureSpec.makeMeasureSpec(width, MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(height, MeasureSpec.EXACTLY));
            return;
        }
        int padding = getPaddingTop() + getPaddingBottom();
        int available = MeasureSpec.getSize(heightSpec) - padding;
        int strip = DrawerSections.height(labels.size(), glyph.height(), interval, available);
        // The parent reserves a full-height gutter. Center the weighted children inside it.
        super.onMeasure(widthSpec, MeasureSpec.makeMeasureSpec(strip + padding, MeasureSpec.EXACTLY));
        setMeasuredDimension(getMeasuredWidthAndState(), resolveSize(strip + padding, heightSpec));
    }

    void bind(Consumer<String> callback) {
        select = callback;
        if (overlay != null || getId() != R.id.drawer_section_rail
                || !(getParent() instanceof RelativeLayout)) return;
        RelativeLayout parent = (RelativeLayout) getParent();
        View list = parent.findViewById(R.id.apps_list_view);
        if (list == null || list.getParent() != parent
                || !(list.getLayoutParams() instanceof RelativeLayout.LayoutParams)
                || !(getLayoutParams() instanceof RelativeLayout.LayoutParams)) return;
        RelativeLayout.LayoutParams listParams = (RelativeLayout.LayoutParams) list.getLayoutParams();
        if (listParams.getRule(RelativeLayout.START_OF) != getId()) return;

        // j6 overlays the short rail on the full-width list in ordinary P4 too.
        // Leave the wrapper noninteractive outside the real rail's measured bounds.
        RelativeLayout.LayoutParams hostParams = (RelativeLayout.LayoutParams) getLayoutParams();
        int position = parent.indexOfChild(this);
        parent.removeView(this);
        listParams.removeRule(RelativeLayout.START_OF);
        list.setLayoutParams(listParams);
        hostParams.width = ViewGroup.LayoutParams.WRAP_CONTENT;
        hostParams.removeRule(RelativeLayout.ALIGN_PARENT_END);
        hostParams.addRule(RelativeLayout.ALIGN_PARENT_RIGHT);
        overlay = new FrameLayout(getContext());
        overlay.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        overlay.setPadding(0, 0, 0, getPaddingBottom());
        setPadding(0, 0, 0, 0);
        FrameLayout.LayoutParams inside = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.RIGHT | Gravity.CENTER_VERTICAL);
        overlay.addView(this, inside);
        parent.addView(overlay, position, hostParams);
        // Keep the comparison build's ink; the ordinary drawer still uses its own theme.
        if (getResources().getBoolean(R.bool.classic_drawer_placement)) {
            colors = new ColorStateList(new int[][] {{android.R.attr.state_selected}, {}},
                    new int[]{Color.WHITE, 0xffc1c1c1});
        }
    }

    void setBottomInset(int bottom) {
        if (overlay == null) setPadding(0, 0, 0, bottom);
        else overlay.setPadding(0, 0, 0, bottom);
    }

    void showSections(List<String> updated) {
        if (labels.equals(updated)) return;
        endScrub();
        labels = updated;
        removeAllViews();

        TypedValue background = new TypedValue();
        getContext().getTheme().resolveAttribute(android.R.attr.selectableItemBackground,
                background, true);
        for (String label : labels) {
            TextView button = new TextView(getContext());
            button.setGravity(Gravity.CENTER);
            button.setText(label);
            button.setTextSize(13);
            button.setTextColor(colors);
            button.setIncludeFontPadding(false);
            button.setSingleLine(true);
            button.setContentDescription(getContext().getString(R.string.drawer_jump_to, label));
            button.setFocusable(true);
            if (background.resourceId != 0) button.setBackgroundResource(background.resourceId);
            button.setOnClickListener(v -> select.accept(label));
            addView(button, new LayoutParams(LayoutParams.MATCH_PARENT, 0, 1));
        }
        setVisibility(labels.isEmpty() ? GONE : VISIBLE);
    }

    void highlight(Set<String> visible) {
        for (int i = 0; i < labels.size(); i++) {
            TextView text = (TextView) getChildAt(i);
            text.setSelected(visible.contains(labels.get(i)));
        }
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        if (event.getActionMasked() != MotionEvent.ACTION_DOWN) return false;
        AccessibilityManager accessibility = getContext().getSystemService(AccessibilityManager.class);
        return accessibility == null || !accessibility.isTouchExplorationEnabled();
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (!isShown() || getWindowVisibility() != VISIBLE || !hasWindowFocus()) {
            endScrub();
            return false;
        }
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                endScrub();
                if (bandAt(event.getY(0)) < 0) return false;
                pointer = event.getPointerId(0);
                setScrubbing(true);
                getParent().requestDisallowInterceptTouchEvent(true);
                scrub(event.getY(0));
                return true;
            case MotionEvent.ACTION_MOVE:
                int index = event.findPointerIndex(pointer);
                if (index >= 0) scrub(event.getY(index));
                else endScrub();
                return true;
            case MotionEvent.ACTION_POINTER_UP:
                if (event.getPointerId(event.getActionIndex()) == pointer) endScrub();
                return true;
            case MotionEvent.ACTION_UP:
                if (pointer != -1 && band >= 0) performClick();
                // Fall through to common cleanup, without selecting a new band on release.
            case MotionEvent.ACTION_CANCEL:
                endScrub();
                return true;
            default:
                return true;
        }
    }

    @Override public boolean performClick() {
        return super.performClick();
    }

    private void setScrubbing(boolean pressed) {
        // Scroll position controls color, not weight. A scrub bolds the entire alphabet.
        for (int i = 0; i < getChildCount(); i++) {
            TextView label = (TextView) getChildAt(i);
            label.getPaint().setFakeBoldText(pressed);
            label.invalidate();
        }
    }

    private void endScrub() {
        if (pointer != -1) setScrubbing(false);
        pointer = band = -1;
    }

    @Override public void onWindowFocusChanged(boolean hasWindowFocus) {
        super.onWindowFocusChanged(hasWindowFocus);
        if (!hasWindowFocus) endScrub();
    }

    @Override protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (visibility != VISIBLE) endScrub();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        if (visibility != VISIBLE) endScrub();
    }

    @Override protected void onDetachedFromWindow() {
        endScrub();
        super.onDetachedFromWindow();
    }

    private int bandAt(float y) {
        return DrawerSections.band(y, getChildCount(), labelTop, labelBottom);
    }

    private void scrub(float y) {
        int next = bandAt(y);
        if (next >= 0 && next != band) {
            band = next;
            select.accept(labels.get(next));
        }
    }
}
