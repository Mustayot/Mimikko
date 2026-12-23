package com.android.launcher3;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewConfiguration;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.util.function.Supplier;

/** One full-screen New shortcut window; the existing menu and inline editor own their routes. */
final class NewShortcutModal {
    private final FrameLayout formerParent;
    private final View grid;
    private final TextView empty;
    private final Runnable edit, dismiss;
    private Overlay overlay;
    private EditOverlay editOverlay;
    private ViewGroup.LayoutParams alertParams;
    private ViewGroup host;
    private View alertBody;
    private Window window;
    private Drawable windowBackground;
    private int oldWidth, oldHeight, oldVisibility;
    private float oldDim;
    private boolean hadDim;

    NewShortcutModal(FrameLayout formerParent, View grid, TextView empty,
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
            if (target == window) {
                if (editOverlay != null) {
                    restoreEditorBody();
                    alertBody.setVisibility(View.INVISIBLE);
                    host.addView(overlay, ViewGroup.LayoutParams.MATCH_PARENT,
                            ViewGroup.LayoutParams.MATCH_PARENT);
                    if (!overlay.isInTouchMode()) focus();
                }
                overlay.showTip(showTip);
            }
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

    boolean showEditor(Window target, Supplier<Runnable> backdrop) {
        if (!active() || target != window || editOverlay != null
                || alertBody.getParent() != host || host.indexOfChild(overlay) < 0) return false;
        alertParams = alertBody.getLayoutParams();
        if (alertParams == null) return false;
        overlay.cancelPendingInputEvents();
        alertBody.cancelPendingInputEvents();
        host.removeView(overlay);
        host.removeView(alertBody);
        alertBody.setVisibility(oldVisibility);
        editOverlay = new EditOverlay(formerParent.getContext(), backdrop);
        editOverlay.panel.addView(alertBody, new FrameLayout.LayoutParams(-1, -2));
        host.addView(editOverlay, ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        return true;
    }

    private void restoreEditorBody() {
        EditOverlay previous = editOverlay;
        editOverlay = null; // A retired backdrop cannot accept a preview or close a newer editor.
        previous.cancelPendingInputEvents();
        alertBody.cancelPendingInputEvents();
        previous.panel.removeView(alertBody);
        host.removeView(previous);
        host.addView(alertBody, alertParams);
        alertParams = null;
    }

    void focus() {
        if (!active() || editOverlay != null) return;
        if (grid.getVisibility() == View.VISIBLE && grid.requestFocus()) return;
        overlay.editButton.requestFocus();
    }

    void hide() {
        Window previous = window;
        if (previous == null) return;
        window = null; // Invalidate callbacks before any detach and focus notifications.
        if (editOverlay != null) {
            restoreEditorBody();
        } else {
            overlay.cancelPendingInputEvents();
            host.removeView(overlay);
        }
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

    private final class EditOverlay extends ViewGroup {
        private final FrameLayout panel;
        private final Supplier<Runnable> backdrop;
        private final int slop;
        private boolean outsideStream;
        private float startX, startY;
        private int finger;
        private Runnable pressed;

        EditOverlay(Context context, Supplier<Runnable> backdrop) {
            super(context);
            this.backdrop = backdrop;
            slop = ViewConfiguration.get(context).getScaledTouchSlop();
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            setFocusable(false);
            panel = new FrameLayout(context);
            panel.setClickable(true); // Controls and gaps within the editor do not own the backdrop.
            panel.setFocusable(false);
            panel.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            Drawable.ConstantState state = windowBackground == null ? null
                    : windowBackground.getConstantState();
            panel.setBackground(state == null ? new ColorDrawable(0xfffafafa)
                    : state.newDrawable(getResources()).mutate());
            addView(panel, new LayoutParams(-1, -2));
        }

        @Override public void onWindowFocusChanged(boolean focused) {
            // A focus round-trip does not prove Android sent CANCEL to this attached view.
            if (!focused) pressed = null;
            // Still consume the old outside stream through its terminal event.
            super.onWindowFocusChanged(focused);
        }

        @Override public boolean dispatchTouchEvent(MotionEvent event) {
            int action = event.getActionMasked();
            float x = event.getX(), y = event.getY();
            boolean inside = x >= panel.getLeft() && x < panel.getRight()
                    && y >= panel.getTop() && y < panel.getBottom();
            if (action == MotionEvent.ACTION_DOWN) {
                outsideStream = !inside;
                pressed = null;
                if (!outsideStream) return super.dispatchTouchEvent(event);
                startX = x;
                startY = y;
                finger = event.getPointerId(0);
                if (editOverlay == this && owns(this)) pressed = backdrop.get();
            }
            if (!outsideStream) return super.dispatchTouchEvent(event);
            float dx = x - startX, dy = y - startY;
            if (event.getPointerCount() != 1 || event.getPointerId(0) != finger
                    || dx * dx + dy * dy > (float) slop * slop || inside) pressed = null;
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                Runnable release = pressed;
                pressed = null;
                outsideStream = false;
                if (action == MotionEvent.ACTION_UP && release != null
                        && editOverlay == this && owns(this)) release.run();
            }
            return true;
        }

        @Override protected void onMeasure(int widthSpec, int heightSpec) {
            int width = MeasureSpec.getSize(widthSpec), height = MeasureSpec.getSize(heightSpec);
            int margin = Math.round(12 * getResources().getDisplayMetrics().density);
            int maxWidth = Math.round(360 * getResources().getDisplayMetrics().density);
            panel.measure(MeasureSpec.makeMeasureSpec(Math.min(maxWidth, Math.max(0, width - 2 * margin)),
                            MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(Math.max(0, height - 2 * margin), MeasureSpec.AT_MOST));
            setMeasuredDimension(width, height);
        }

        @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
            int w = panel.getMeasuredWidth(), h = panel.getMeasuredHeight();
            int x = (right - left - w) / 2, y = (bottom - top - h) / 2;
            panel.layout(x, y, x + w, y + h);
        }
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
            board.measure(MeasureSpec.makeMeasureSpec(bounds.width, MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(bounds.size, MeasureSpec.EXACTLY));
            setMeasuredDimension(width, height);
        }

        @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
            int width = right - left;
            int boardWidth = board.getMeasuredWidth();
            int x = (width - boardWidth) / 2;
            board.layout(x, bounds.top, x + boardWidth, bounds.top + bounds.size);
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
