package com.android.launcher3;

import android.animation.ValueAnimator;
import android.graphics.Color;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;

/** Old's replacement wheel owns a side panel inside the existing menu window. */
final class OldQuickMenuPanel extends FrameLayout {
    private static final int SLIDE_MS = 200;
    private final FrameLayout host;
    private final ViewGroup underlay;
    private final View settings;
    private final LinearLayout side;
    private final ListView list;
    private final Button cancel;
    private final boolean keyboard;
    private Runnable onDismiss;
    private boolean retiring;
    private int underlayAccessibility;
    private int underlayFocusability;
    private boolean settingsEnabled;
    private int sceneWidth;
    private int sceneHeight;
    private final OnLayoutChangeListener resized = (view, l, t, r, b, oldL, oldT, oldR, oldB) -> {
        if (r - l != sceneWidth || b - t != sceneHeight) remove();
    };

    OldQuickMenuPanel(FrameLayout host, ViewGroup underlay, View settings,
            CharSequence title, ListAdapter adapter, boolean keyboard) {
        super(host.getContext());
        this.host = host;
        this.underlay = underlay;
        this.settings = settings;
        this.keyboard = keyboard;
        setOnClickListener(v -> dismiss());
        setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);

        side = new LinearLayout(getContext());
        side.setOrientation(LinearLayout.VERTICAL);
        side.setBackgroundColor(HomeOldQuickMenu.SCRIM);
        side.setClickable(true); // Panel padding must not act as the outside scrim.
        side.setElevation(dp(6));
        side.setPadding(dp(8), dp(4), dp(8), dp(4));
        addView(side, new FrameLayout.LayoutParams(width(), -1, Gravity.END));

        TextView heading = new TextView(getContext());
        heading.setText(title);
        heading.setTextColor(Color.WHITE);
        heading.setTextSize(16);
        heading.setPadding(dp(4), dp(8), dp(4), dp(8));
        side.addView(heading, new LinearLayout.LayoutParams(-1, -2));

        list = new ListView(getContext());
        list.setDividerHeight(0);
        side.addView(list, new LinearLayout.LayoutParams(-1, 0, 1));
        if (adapter == null) {
            list.setVisibility(GONE);
            TextView message = new TextView(getContext());
            message.setText(R.string.desktop_old_menu_no_choices);
            message.setTextColor(Color.WHITE);
            side.addView(message, new LinearLayout.LayoutParams(-1, 0, 1));
        } else {
            list.setAdapter(adapter);
        }

        cancel = new Button(getContext(), null, android.R.attr.borderlessButtonStyle);
        cancel.setText(android.R.string.cancel);
        cancel.setTextColor(Color.WHITE);
        cancel.setMinHeight(dp(48));
        cancel.setOnClickListener(v -> dismiss());
        side.addView(cancel, new LinearLayout.LayoutParams(-1, -2));
    }

    private int width() {
        int available = host.getWidth();
        return Math.min(available, Math.min(dp(340), Math.max(dp(160), available / 2)));
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    void setOnDismissListener(Runnable listener) {
        onDismiss = listener;
    }

    ListView getListView() {
        return list;
    }

    boolean isShowing() {
        return !retiring && getParent() == host && isAttachedToWindow() && isShown();
    }

    void show() {
        if (getParent() != null || host.getWidth() <= 0 || host.getHeight() <= 0) return;
        sceneWidth = host.getWidth();
        sceneHeight = host.getHeight();
        underlayAccessibility = underlay.getImportantForAccessibility();
        underlayFocusability = underlay.getDescendantFocusability();
        settingsEnabled = settings != null && settings.isEnabled();
        // Do not allow the ListView's desired height to expand the wrap-content
        // dialog and move the row the wheel is anchored to.
        host.addView(this, new FrameLayout.LayoutParams(sceneWidth, sceneHeight));
        host.addOnLayoutChangeListener(resized);
        underlay.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        underlay.setDescendantFocusability(ViewGroup.FOCUS_BLOCK_DESCENDANTS);
        if (settings != null) settings.setEnabled(false);
        if (keyboard) cancel.requestFocus();
        if (ValueAnimator.areAnimatorsEnabled()) {
            side.setTranslationX(edge());
            side.setAlpha(0f);
            side.animate().translationX(0f).alpha(1f).setDuration(SLIDE_MS).start();
        }
    }

    private float edge() {
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL ? -width() : width();
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        return retiring || super.dispatchTouchEvent(event);
    }

    void dismiss() {
        if (!isShowing()) return;
        // Retire input before animation; an old wheel settle cannot write while sliding out.
        retiring = true;
        side.animate().cancel();
        if (ValueAnimator.areAnimatorsEnabled()) {
            side.animate().translationX(edge()).alpha(0f).setDuration(SLIDE_MS)
                    .withEndAction(this::remove).start();
        } else {
            remove();
        }
    }

    void remove() {
        if (getParent() != host) return;
        retiring = true;
        // Unlink first: a late or synchronous animation end cannot drain a newer pool.
        host.removeOnLayoutChangeListener(resized);
        host.removeView(this);
        side.animate().cancel();
        underlay.setImportantForAccessibility(underlayAccessibility);
        underlay.setDescendantFocusability(underlayFocusability);
        if (settings != null) settings.setEnabled(settingsEnabled);
        Runnable callback = onDismiss;
        onDismiss = null;
        if (callback != null) callback.run();
    }
}
