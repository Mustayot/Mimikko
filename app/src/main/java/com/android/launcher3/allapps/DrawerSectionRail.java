package com.android.launcher3.allapps;

import android.content.Context;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.accessibility.AccessibilityManager;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.function.Consumer;

/** Populated section labels. A finger may scrub; each label also works with keyboard or TalkBack. */
public final class DrawerSectionRail extends LinearLayout {
    private List<String> labels = Collections.emptyList();
    private Consumer<String> select = label -> {};
    private int pointer = -1;
    private int band = -1;

    public DrawerSectionRail(Context context, AttributeSet attrs) {
        super(context, attrs);
        setOrientation(VERTICAL);
        setVisibility(GONE);
    }

    void bind(Consumer<String> callback) {
        select = callback;
    }

    void showSections(List<String> updated) {
        if (labels.equals(updated)) return;
        labels = updated;
        pointer = band = -1;
        removeAllViews();

        TypedValue background = new TypedValue();
        getContext().getTheme().resolveAttribute(android.R.attr.selectableItemBackground,
                background, true);
        for (String label : labels) {
            TextView button = new TextView(getContext());
            button.setGravity(Gravity.CENTER);
            button.setText(label);
            button.setTextSize(12);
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
            boolean active = visible.contains(labels.get(i));
            if (text.isSelected() != active) {
                text.setSelected(active);
                text.setTypeface(null, active ? android.graphics.Typeface.BOLD
                        : android.graphics.Typeface.NORMAL);
            }
        }
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        if (event.getActionMasked() != MotionEvent.ACTION_DOWN) return false;
        AccessibilityManager accessibility = getContext().getSystemService(AccessibilityManager.class);
        return accessibility == null || !accessibility.isTouchExplorationEnabled();
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                if (labels.isEmpty()) return false;
                pointer = event.getPointerId(0);
                band = -1;
                getParent().requestDisallowInterceptTouchEvent(true);
                scrub(event.getY(0));
                return true;
            case MotionEvent.ACTION_MOVE:
                int index = event.findPointerIndex(pointer);
                if (index >= 0) scrub(event.getY(index));
                return true;
            case MotionEvent.ACTION_POINTER_UP:
                if (event.getPointerId(event.getActionIndex()) == pointer) pointer = -1;
                return true;
            case MotionEvent.ACTION_UP:
                if (pointer != -1 && band >= 0) performClick();
                // Fall through to common cleanup, without selecting a new band on release.
            case MotionEvent.ACTION_CANCEL:
                pointer = band = -1;
                return true;
            default:
                return true;
        }
    }

    @Override public boolean performClick() {
        return super.performClick();
    }

    private void scrub(float y) {
        int next = DrawerSections.band(y - getPaddingTop(),
                getHeight() - getPaddingTop() - getPaddingBottom(), labels.size());
        if (next >= 0 && next != band) {
            band = next;
            select.accept(labels.get(next));
        }
    }
}
