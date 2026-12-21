package com.android.launcher3;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.TextView;

/** Only the ordinary New shortcut mode. The existing window, adapters and routes remain the owner. */
final class NewShortcutModal {
    private final FrameLayout formerParent;
    private final GridView grid;
    private final TextView empty;
    private final Runnable edit, dismiss;
    private Overlay overlay;
    private ViewGroup host;
    private View alertBody;
    private Window window;
    private Drawable windowBackground;
    private int oldWidth, oldHeight, oldVisibility;
    private float oldDim;
    private boolean hadDim;

    NewShortcutModal(FrameLayout formerParent, GridView grid, TextView empty,
            Runnable edit, Runnable dismiss) {
        this.formerParent = formerParent;
        this.grid = grid;
        this.empty = empty;
        this.edit = edit;
        this.dismiss = dismiss;
    }

    boolean active() { return window != null; }

    void show(Window target, boolean showTip) {
        if (target == null) return;
        if (active()) {
            if (target == window) overlay.showTip(showTip);
            return;
        }
        View container = target.findViewById(android.R.id.content);
        if (!(container instanceof ViewGroup)) return;
        ViewGroup parent = (ViewGroup) container;
        // Platform AlertDialog has one content root. Leave any unexpected hierarchy untouched.
        if (parent.getChildCount() != 1) return;
        host = parent;
        alertBody = parent.getChildAt(0);
        if (overlay == null) {
            formerParent.removeView(grid);
            formerParent.removeView(empty);
            overlay = new Overlay(formerParent.getContext());
        }
        overlay.showTip(showTip);
        WindowManager.LayoutParams before = target.getAttributes();
        oldWidth = before.width;
        oldHeight = before.height;
        oldDim = before.dimAmount;
        hadDim = (before.flags & WindowManager.LayoutParams.FLAG_DIM_BEHIND) != 0;
        windowBackground = target.getDecorView().getBackground();
        window = target;
        oldVisibility = alertBody.getVisibility();
        alertBody.cancelPendingInputEvents();
        alertBody.setVisibility(View.INVISIBLE);
        host.addView(overlay, ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        target.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        target.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        target.setDimAmount(.6f); // Donor mask color ah = #99000000, not a wallpaper read.
        target.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        if (!overlay.isInTouchMode()) focus();
    }

    void focus() {
        if (!active()) return;
        if (grid.getVisibility() == View.VISIBLE && grid.requestFocus()) return;
        overlay.editButton.requestFocus();
    }

    void hide() {
        Window previous = window;
        if (previous == null) return;
        window = null; // Invalidate callbacks before any detach and focus notifications.
        overlay.cancelPendingInputEvents();
        host.removeView(overlay);
        alertBody.setVisibility(oldVisibility);
        previous.setBackgroundDrawable(windowBackground);
        previous.setDimAmount(oldDim);
        if (!hadDim) previous.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        previous.setLayout(oldWidth, oldHeight);
        host = null;
        alertBody = null;
        windowBackground = null;
    }

    private boolean owns(View source) {
        return active() && source.isAttachedToWindow() && source.isShown() && source.hasWindowFocus();
    }

    private final class Overlay extends ViewGroup {
        private final FrameLayout board;
        private final Button editButton;
        private final TextView tip;
        private boolean tipRequested;
        private NewShortcutBounds bounds;

        Overlay(Context context) {
            super(context);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            setOnClickListener(view -> { if (owns(view)) dismiss.run(); });
            setFocusable(false); // Blank background stays a touch dismissal target; Back is available.
            board = new FrameLayout(context);
            board.setClickable(true); // Do not close on unused cells inside the board.
            board.setFocusable(false);
            board.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            int space = dp(5) / 2;
            grid.setVerticalSpacing(2 * space);
            grid.setHorizontalSpacing(2 * space);
            grid.setPadding(space, space, space, space);
            grid.setOverScrollMode(OVER_SCROLL_NEVER);
            board.addView(grid, new FrameLayout.LayoutParams(-1, -1));
            empty.setTextColor(Color.WHITE);
            board.addView(empty, new FrameLayout.LayoutParams(-1, -2, Gravity.CENTER));
            addView(board, new LayoutParams(-1, -1));
            editButton = new Button(context, null, android.R.attr.borderlessButtonStyle);
            editButton.setText(R.string.shortcut_pool_edit);
            editButton.setTextColor(Color.WHITE);
            editButton.setMinHeight(dp(48));
            editButton.setOnClickListener(view -> { if (owns(view)) edit.run(); });
            addView(editButton, new LayoutParams(-2, -2));
            tip = new TextView(context);
            tip.setText(R.string.shortcut_pool_enter_hint);
            tip.setTextColor(Color.WHITE);
            tip.setTextSize(13);
            tip.setGravity(Gravity.CENTER);
            tip.setVisibility(View.GONE);
            addView(tip, new LayoutParams(-2, -2));
        }

        void showTip(boolean show) {
            if (tipRequested == show) return;
            tipRequested = show;
            tip.setVisibility(show ? View.VISIBLE : View.GONE);
        }

        @Override protected void onMeasure(int widthSpec, int heightSpec) {
            int width = MeasureSpec.getSize(widthSpec), height = MeasureSpec.getSize(heightSpec);
            editButton.measure(MeasureSpec.makeMeasureSpec(width, MeasureSpec.AT_MOST),
                    MeasureSpec.makeMeasureSpec(height, MeasureSpec.AT_MOST));
            int tipHeight = 0;
            if (tipRequested) {
                tip.measure(MeasureSpec.makeMeasureSpec(width, MeasureSpec.AT_MOST),
                        MeasureSpec.makeMeasureSpec(Math.max(0, height - editButton.getMeasuredHeight()),
                                MeasureSpec.AT_MOST));
                tipHeight = tip.getMeasuredHeight();
            }
            bounds = NewShortcutBounds.fit(width, height, editButton.getMeasuredHeight() + tipHeight,
                    getResources().getDisplayMetrics().density);
            if (tipRequested) {
                // Keep an actionable row and Edit ahead of an optional caption on short windows.
                boolean fits = bounds.size >= dp(48) + 2 * (dp(5) / 2);
                tip.setVisibility(fits ? View.VISIBLE : View.GONE);
                if (!fits) bounds = NewShortcutBounds.fit(width, height, editButton.getMeasuredHeight(),
                        getResources().getDisplayMetrics().density);
            }
            if (grid.getNumColumns() != bounds.columns) grid.setNumColumns(bounds.columns);
            int side = MeasureSpec.makeMeasureSpec(bounds.size, MeasureSpec.EXACTLY);
            board.measure(side, side);
            setMeasuredDimension(width, height);
        }

        @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
            int width = right - left;
            int x = (width - bounds.size) / 2;
            board.layout(x, bounds.top, x + bounds.size, bounds.top + bounds.size);
            int editWidth = editButton.getMeasuredWidth();
            int editX = (width - editWidth) / 2;
            int editTop = bounds.editTop;
            if (tip.getVisibility() == View.VISIBLE) {
                int tipWidth = tip.getMeasuredWidth();
                int tipX = (width - tipWidth) / 2;
                tip.layout(tipX, editTop, tipX + tipWidth, editTop + tip.getMeasuredHeight());
                editTop += tip.getMeasuredHeight();
            }
            editButton.layout(editX, editTop, editX + editWidth, editTop + editButton.getMeasuredHeight());
        }

        private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
    }
}
