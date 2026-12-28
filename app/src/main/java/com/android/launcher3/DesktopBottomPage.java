package com.android.launcher3;

import android.animation.ValueAnimator;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.PagerSnapHelper;
import android.support.v7.widget.RecyclerView;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;

import com.android.launcher3.DesktopBottomPageState.Action;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** Separate P6 BottomPage. Dim the live Home underlay; do not capture or copy it. */
final class DesktopBottomPage extends Dialog {
    interface Closed {
        void onClosed(DesktopBottomPage panel, Action action);
    }

    private final DesktopBottomPageState state = new DesktopBottomPageState();
    private final Closed closed;
    private final PagerSnapHelper snap = new PagerSnapHelper();
    private FrameLayout surface;
    private RecyclerView pager;
    private Object back;
    private final Runnable completeExit = this::finish;

    DesktopBottomPage(Context owner, Closed closed) {
        super(owner);
        this.closed = closed;
        setCanceledOnTouchOutside(false);
    }

    @Override protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        surface = new FrameLayout(getContext());
        surface.setFitsSystemWindows(true);
        surface.setOnClickListener(view -> exit(null, null));
        surface.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);

        FrameLayout panel = new FrameLayout(getContext());
        panel.setBackgroundColor(0xe9423548);
        panel.setClickable(true); // Gaps inside the panel must not hit the scrim.
        pager = new RecyclerView(getContext());
        pager.setOverScrollMode(View.OVER_SCROLL_NEVER);
        pager.setContentDescription(getContext().getText(R.string.desktop_bottom_panel));
        pager.setLayoutManager(new LinearLayoutManager(getContext(), RecyclerView.HORIZONTAL, false));
        pager.setAdapter(new PageAdapter());
        pager.setItemAnimator(null);
        snap.attachToRecyclerView(pager);
        pager.addOnChildAttachStateChangeListener(new RecyclerView.OnChildAttachStateChangeListener() {
            @Override public void onChildViewAttachedToWindow(View page) {
                if (!state.isOpen()) return;
                List<Tile> visible = tiles(page);
                if (ValueAnimator.areAnimatorsEnabled()) animate(visible, true);
                else for (Tile tile : visible) tile.showImmediately();
            }

            @Override public void onChildViewDetachedFromWindow(View page) {
                stop(tiles(page));
            }
        });
        panel.addView(pager, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        float scale = getContext().getResources().getConfiguration().fontScale;
        int viewport = getContext().getResources().getConfiguration().screenHeightDp;
        int height = DesktopBottomPageState.HEIGHT_DP + Math.max(0, Math.round((scale - 1f) * 72));
        if (viewport > 0) height = Math.min(height, Math.max(1, viewport - 48));
        FrameLayout.LayoutParams position = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(height), Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        position.bottomMargin = dp(DesktopBottomPageState.TRANSLATE_DP);
        surface.addView(panel, position);
        setContentView(surface);
    }

    @Override protected void onStart() {
        super.onStart();
        Window window = getWindow();
        if (window == null) return;
        window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        window.setDimAmount(0.42f);
        window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            OnBackInvokedCallback callback = () -> exit(null, null);
            window.getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    OnBackInvokedDispatcher.PRIORITY_DEFAULT, callback);
            back = callback;
        }
    }

    @Override @SuppressWarnings("deprecation")
    public void onBackPressed() {
        exit(null, null);
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        // A View can post its click on UP before the panel loses window focus.
        if (!hasFocus && surface != null) surface.cancelPendingInputEvents();
    }

    @Override protected void onStop() {
        Window window = getWindow();
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU && back != null && window != null) {
            window.getOnBackInvokedDispatcher().unregisterOnBackInvokedCallback((OnBackInvokedCallback) back);
        }
        back = null;
        abandon();
        super.onStop();
    }

    private List<Tile> tiles(View page) {
        RecyclerView.ViewHolder holder = page == null ? null : pager.findContainingViewHolder(page);
        return holder instanceof PageHolder ? ((PageHolder) holder).tiles : Collections.emptyList();
    }

    private void exit(Action action, Tile source) {
        if (!isShowing() || pager == null) return;
        View page = snap.findSnapView(pager.getLayoutManager());
        int position = page == null ? RecyclerView.NO_POSITION : pager.getChildAdapterPosition(page);
        List<Tile> visible = tiles(page);
        if (action != null && (pager.getScrollState() != RecyclerView.SCROLL_STATE_IDLE
                || source == null || !source.canActivate() || !visible.contains(source))) return;
        if (!state.exit(action, position)) return;

        pager.stopScroll();
        if (visible.isEmpty() || !ValueAnimator.areAnimatorsEnabled()) {
            finish();
        } else {
            animate(visible, false);
            surface.postDelayed(completeExit, DesktopBottomPageState.EXIT_MS
                    + DesktopBottomPageState.exitDelay(visible.size(), 0));
        }
    }

    private void finish() {
        if (!isShowing()) return;
        Action action = state.finish();
        // Capture first: onStop revokes unfinished actions and drops pending callbacks.
        super.dismiss();
        closed.onClosed(this, action);
    }

    private void abandon() {
        state.revoke();
        if (surface != null) surface.removeCallbacks(completeExit);
        if (pager == null) return;
        for (int i = 0; i < pager.getChildCount(); i++) stop(tiles(pager.getChildAt(i)));
    }

    @Override public void dismiss() {
        abandon();
        super.dismiss();
    }

    private void animate(List<Tile> tiles, boolean entering) {
        float offset = dp(DesktopBottomPageState.TRANSLATE_DP);
        for (int i = 0; i < tiles.size(); i++) {
            Tile tile = tiles.get(i);
            int motion = tile.cancelMotion();
            float targetAlpha = entering ? 1f : 0f;
            if (entering) {
                tile.setTranslationY(offset);
                tile.setAlpha(0);
                tile.label.setEnabled(true);
                tile.label.setVisibility(View.INVISIBLE);
            } else {
                tile.label.setPressed(false);
                tile.label.setEnabled(false);
            }
            int delay = entering ? DesktopBottomPageState.enterDelay(i)
                    : DesktopBottomPageState.exitDelay(tiles.size(), i);
            tile.animate().alpha(targetAlpha).translationY(entering ? 0f : offset)
                    .setDuration(entering ? DesktopBottomPageState.ENTER_MS : DesktopBottomPageState.EXIT_MS)
                    .setStartDelay(delay)
                    .withStartAction(entering ? () -> tile.reveal(motion) : null)
                    .start();
        }
    }

    private static void stop(List<Tile> tiles) {
        for (Tile tile : tiles) {
            tile.cancelMotion();
            tile.label.setPressed(false);
        }
    }

    private int dp(int value) {
        return Math.round(value * getContext().getResources().getDisplayMetrics().density);
    }

    private final class PageAdapter extends RecyclerView.Adapter<PageHolder> {
        @Override public PageHolder onCreateViewHolder(ViewGroup parent, int type) {
            LinearLayout page = new LinearLayout(parent.getContext());
            page.setLayoutParams(new RecyclerView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            page.setOrientation(LinearLayout.VERTICAL);
            return new PageHolder(page);
        }

        @Override public int getItemCount() {
            return state.pages().size();
        }

        @Override public void onBindViewHolder(PageHolder holder, int position) {
            LinearLayout page = (LinearLayout) holder.itemView;
            stop(holder.tiles);
            holder.tiles.clear();
            page.removeAllViews();

            LinearLayout row = null;
            List<Action> actions = state.pages().get(position);
            for (int i = 0; i < actions.size(); i++) {
                if (i % DesktopBottomPageState.COLUMNS == 0) {
                    row = new LinearLayout(page.getContext());
                    row.setGravity(Gravity.CENTER);
                    page.addView(row, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                            0, 1f));
                }
                Tile tile = new Tile(page.getContext(), actions.get(i));
                row.addView(tile, new LinearLayout.LayoutParams(0,
                        ViewGroup.LayoutParams.MATCH_PARENT, 1f));
                holder.tiles.add(tile);
            }
        }
    }

    // L3 d0 centers a wrap-content tile inside each cell. Keep the wider cell as layout,
    // not as a second hit target. Press alpha belongs to the label, travel to its parent.
    private final class Tile extends FrameLayout {
        final TextView label;
        private int motion;

        Tile(Context context, Action action) {
            super(context);
            label = (TextView) LayoutInflater.from(context).inflate(R.layout.desktop_bottom_tile, this, false);
            label.setText(label(action));
            if (context.getResources().getBoolean(R.bool.desktop_drawer_art)) {
                Drawable icon = context.getDrawable(icon(action));
                if (icon != null) label.setCompoundDrawablesRelativeWithIntrinsicBounds(null, icon, null, null);
            }
            label.setOnClickListener(view -> exit(action, this));
            addView(label);
        }

        boolean canActivate() {
            return label.isAttachedToWindow() && label.hasWindowFocus()
                    && label.isShown() && label.isEnabled();
        }

        int cancelMotion() {
            int next = ++motion;
            // Cancel can synchronously dispatch start for a delayed animation.
            animate().cancel();
            return next;
        }

        void reveal(int owner) {
            if (motion == owner) label.setVisibility(View.VISIBLE);
        }

        void showImmediately() {
            cancelMotion();
            setAlpha(1f);
            setTranslationY(0);
            label.setEnabled(true);
            label.setVisibility(View.VISIBLE);
        }
    }

    private static int label(Action action) {
        switch (action) {
            case WIDGETS: return R.string.desktop_bottom_widgets;
            case DESKTOP_SETTINGS: return R.string.desktop_bottom_settings;
            case CHECK_IN: return R.string.desktop_bottom_check_in;
            case HIDDEN_APPS: return R.string.desktop_bottom_hidden;
            case SYSTEM_SETTINGS: return R.string.desktop_bottom_system;
            case HELP: return R.string.desktop_bottom_help;
            default: throw new AssertionError(action);
        }
    }

    private static int icon(Action action) {
        switch (action) {
            case WIDGETS: return R.drawable.desktop_bottom_widgets_mark;
            case DESKTOP_SETTINGS: return R.drawable.desktop_bottom_settings_mark;
            case CHECK_IN: return R.drawable.desktop_bottom_check_in_mark;
            case HIDDEN_APPS: return R.drawable.desktop_bottom_hidden_mark;
            case SYSTEM_SETTINGS: return R.drawable.desktop_bottom_system_mark;
            case HELP: return R.drawable.desktop_bottom_help_mark;
            default: throw new AssertionError(action);
        }
    }

    private static final class PageHolder extends RecyclerView.ViewHolder {
        final List<Tile> tiles = new ArrayList<>(DesktopBottomPageState.PAGE_SIZE);

        PageHolder(View itemView) {
            super(itemView);
        }
    }
}
