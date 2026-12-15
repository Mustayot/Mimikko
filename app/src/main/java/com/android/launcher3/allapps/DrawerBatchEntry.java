package com.android.launcher3.allapps;

import android.view.Gravity;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

/** The original inline mode uses the same drawer header and does not create another app list. */
public final class DrawerBatchEntry {
    private final EditText field;
    private final Button action;
    private final LinearLayout selectionBar;
    private final TextView remaining;
    private final Button cancelAction;
    private boolean selecting;
    private boolean fieldEnabled;
    private int fieldVisibility;

    public static DrawerBatchEntry bind(View container, Runnable open, Runnable confirm,
            Runnable cancel) {
        if (!(container instanceof FrameLayout)) return null;
        FrameLayout header = (FrameLayout) container;
        Object existing = header.getTag(R.id.drawer_batch_action);
        if (existing instanceof DrawerBatchEntry) return (DrawerBatchEntry) existing;
        View child = header.findViewById(R.id.search_box_input);
        if (!(child instanceof EditText) || child.getParent() != header
                || !(child.getLayoutParams() instanceof FrameLayout.LayoutParams)) return null;

        DrawerBatchEntry bound = new DrawerBatchEntry(header, (EditText) child, open, confirm, cancel);
        header.setTag(R.id.drawer_batch_action, bound);
        return bound;
    }

    private DrawerBatchEntry(FrameLayout header, EditText input, Runnable open, Runnable confirm,
            Runnable cancel) {
        field = input;
        action = new Button(header.getContext(), null, android.R.attr.borderlessButtonStyle) {
            @Override protected void onVisibilityChanged(View changed, int visibility) {
                super.onVisibilityChanged(changed, visibility);
                if (visibility != VISIBLE && selecting) cancel.run();
            }
        };
        style(action);
        action.setId(R.id.drawer_batch_action);
        action.setText(R.string.drawer_batch_add);
        action.setOnClickListener(view -> {
            if (selecting) confirm.run();
            else open.run();
        });
        action.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) { }
            @Override public void onViewDetachedFromWindow(View view) {
                if (selecting) cancel.run();
            }
        });
        int width = dp(header, 88);
        int buttonHeight = dp(header, 48);
        FrameLayout.LayoutParams fieldParams = (FrameLayout.LayoutParams) field.getLayoutParams();
        FrameLayout.LayoutParams actionParams = new FrameLayout.LayoutParams(
                width, buttonHeight, Gravity.END | Gravity.BOTTOM);
        actionParams.setMarginEnd(fieldParams.getMarginEnd());
        actionParams.bottomMargin = Math.max(0,
                fieldParams.bottomMargin + (fieldParams.height - buttonHeight) / 2);
        fieldParams.setMarginEnd(fieldParams.getMarginEnd() + width);
        field.setLayoutParams(fieldParams);

        selectionBar = new LinearLayout(header.getContext());
        selectionBar.setOrientation(LinearLayout.HORIZONTAL);
        selectionBar.setGravity(Gravity.CENTER_VERTICAL);
        selectionBar.setVisibility(View.GONE);
        cancelAction = new Button(header.getContext(), null, android.R.attr.borderlessButtonStyle);
        style(cancelAction);
        cancelAction.setText(android.R.string.cancel);
        cancelAction.setOnClickListener(view -> {
            cancel.run();
            if (action.isShown()) action.requestFocus();
        });
        selectionBar.addView(cancelAction,
                new LinearLayout.LayoutParams(dp(header, 68), buttonHeight));
        remaining = new TextView(header.getContext());
        remaining.setTextColor(field.getCurrentTextColor());
        remaining.setTextSize(14);
        remaining.setGravity(Gravity.CENTER_VERTICAL);
        remaining.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        selectionBar.addView(remaining,
                new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.MATCH_PARENT, 1));
        FrameLayout.LayoutParams strip = new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, buttonHeight, Gravity.BOTTOM);
        strip.setMarginStart(fieldParams.getMarginStart());
        strip.setMarginEnd(fieldParams.getMarginEnd());
        strip.bottomMargin = actionParams.bottomMargin;
        header.addView(selectionBar, strip);
        header.addView(action, actionParams);
    }

    public void enter(int capacity) {
        selecting = true;
        fieldEnabled = field.isEnabled();
        fieldVisibility = field.getVisibility();
        InputMethodManager keyboard = field.getContext().getSystemService(InputMethodManager.class);
        if (keyboard != null) keyboard.hideSoftInputFromWindow(field.getWindowToken(), 0);
        field.clearFocus();
        field.setText("");
        field.setEnabled(false);
        field.setVisibility(View.INVISIBLE);
        action.setText(android.R.string.ok);
        selectionBar.setVisibility(View.VISIBLE);
        showRemaining(capacity, false);
        cancelAction.requestFocus();
    }

    public void showRemaining(int count, boolean canConfirm) {
        remaining.setText(remaining.getResources().getQuantityString(
                R.plurals.drawer_batch_remaining, count, count));
        action.setEnabled(canConfirm);
    }

    public void leave() {
        if (!selecting) return;
        selecting = false;
        selectionBar.setVisibility(View.GONE);
        field.setEnabled(fieldEnabled);
        field.setVisibility(fieldVisibility);
        action.setText(R.string.drawer_batch_add);
        action.setEnabled(true);
    }

    private static void style(Button button) {
        button.setTextSize(12);
        button.setAllCaps(false);
        button.setMinWidth(0);
        button.setMinimumWidth(0);
        button.setPadding(0, 0, 0, 0);
    }

    private static int dp(View host, int value) {
        return Math.round(value * host.getResources().getDisplayMetrics().density);
    }
}
