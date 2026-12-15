package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.TextView;

import com.android.launcher3.HomeMenuGesture.Decision;
import com.android.launcher3.ShortcutProjection.Item;

import java.util.Collections;
import java.util.List;
import java.util.function.Supplier;

/** Provisional P6 app surfaces. Use the visible, profile-qualified drawer projection only. */
final class HomeMenuDialog extends AlertDialog {
    private final Launcher home;
    private final List<AppInfo> oldApps;
    private final HomeShortcutPool shortcuts;
    private final GridView grid;
    private final TextView empty;
    private final HomeMenuMotion motion;
    private final HomeMenuPreferences prefs;
    private final HomeMenuTileMotion tiles;
    private final boolean openedUp;
    private final ViewTreeObserver.OnPreDrawListener firstLayout = this::animateFirstLayout;
    private ViewTreeObserver awaitingLayout;
    private AlertDialog settings;
    private AlertDialog editor;
    private HomeMenuVersion version;
    private List<Item<AppInfo>> pinned = Collections.emptyList();
    private Entries entries;
    private boolean closing;
    private boolean captured;

    HomeMenuDialog(Launcher home, List<AppInfo> oldApps, HomeShortcutPool shortcuts,
            Decision direction) {
        super(home);
        this.home = home;
        this.oldApps = oldApps;
        this.shortcuts = shortcuts;
        openedUp = direction == Decision.UP;
        prefs = new HomeMenuPreferences(Utilities.getPrefs(home));
        motion = new HomeMenuMotion(home);
        grid = new GridView(getContext());
        tiles = new HomeMenuTileMotion(grid);
        grid.setOnScrollListener(new AbsListView.OnScrollListener() {
            @Override public void onScrollStateChanged(AbsListView view, int state) {
                if (state != SCROLL_STATE_IDLE && !closing) {
                    stopWaitingForLayout();
                    tiles.cancel();
                }
            }

            @Override public void onScroll(AbsListView view, int first, int count, int total) {
                if (!closing && tiles.layoutChanged(first, count)) tiles.cancel();
            }
        });
        grid.setOnItemClickListener((parent, view, index, id) -> openItem(view, index));
        grid.setOnItemLongClickListener((parent, view, index, id) -> openEditor());
        FrameLayout content = new FrameLayout(getContext());
        empty = new TextView(getContext());
        empty.setGravity(Gravity.CENTER);
        empty.setMinHeight(Math.round(56 * home.getResources().getDisplayMetrics().density));
        content.addView(grid, new FrameLayout.LayoutParams(-1, -1));
        content.addView(empty, new FrameLayout.LayoutParams(-1, -2, Gravity.CENTER));
        grid.setEmptyView(empty);
        setView(content);
        bind();
        setButton(BUTTON_POSITIVE, home.getString(R.string.shortcut_pool_edit), (OnClickListener) null);
        setButton(BUTTON_NEUTRAL, home.getString(R.string.home_menu_settings_title),
                (OnClickListener) null);
        setButton(BUTTON_NEGATIVE, home.getString(android.R.string.cancel), (OnClickListener) null);
    }

    private void bind() {
        stopWaitingForLayout();
        tiles.cancel();
        HomeMenuVersion selected = prefs.version();
        boolean labels = prefs.showsLabels();
        List<Item<AppInfo>> newItems = selected == HomeMenuVersion.SHORTCUT
                ? shortcuts.pinned() : Collections.emptyList();
        boolean sameItems = sameTargets(pinned, newItems);
        pinned = newItems;
        empty.setText(selected == HomeMenuVersion.SHORTCUT ? R.string.shortcut_pool_empty : R.string.menu_empty);
        if (version != selected || !sameItems) {
            version = selected;
            setTitle(home.getString(R.string.home_menu_title, home.getString(version.label)));
            grid.setNumColumns(version.columns);
            entries = new Entries(oldApps, shortcuts, version == HomeMenuVersion.SHORTCUT,
                    labels, () -> pinned);
            grid.setAdapter(entries);
        } else if (entries.labels != labels) {
            entries.labels = labels;
            entries.notifyDataSetChanged();
        }
        if (getButton(BUTTON_POSITIVE) != null) {
            getButton(BUTTON_POSITIVE).setVisibility(
                    version == HomeMenuVersion.SHORTCUT ? View.VISIBLE : View.GONE);
        }
    }

    private static boolean sameTargets(List<Item<AppInfo>> a, List<Item<AppInfo>> b) {
        if (a.size() != b.size()) return false;
        for (int i = 0; i < a.size(); i++) {
            if (!a.get(i).preset.id.equals(b.get(i).preset.id)
                    || !a.get(i).target().equals(b.get(i).target())) return false;
        }
        return true;
    }

    private void openItem(View view, int index) {
        if (index < 0 || closing) return;
        if (version == HomeMenuVersion.SHORTCUT) {
            if (index < pinned.size() && shortcuts.launch(view, pinned.get(index))) dismiss();
        } else if (index < oldApps.size()) {
            AppInfo item = oldApps.get(index);
            // Do not modify the intent shared with the drawer.
            if (home.startActivitySafely(view, new Intent(item.intent), item)) dismiss();
        }
    }

    private boolean openEditor() {
        if (closing || version != HomeMenuVersion.SHORTCUT) return false;
        if (editor != null && editor.isShowing()) return true;
        stopWaitingForLayout();
        tiles.cancel();
        motion.cancel();
        editor = HomeShortcutEditor.open(home, shortcuts, this::bind);
        return true;
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getButton(BUTTON_POSITIVE).setVisibility(
                version == HomeMenuVersion.SHORTCUT ? View.VISIBLE : View.GONE);
        getButton(BUTTON_POSITIVE).setOnClickListener(v -> openEditor());
        getButton(BUTTON_NEUTRAL).setOnClickListener(v -> {
            stopWaitingForLayout();
            tiles.cancel();
            settings = HomeMenuSettings.open(home, this::bind,
                    selected -> previewRows(selected, prefs.showsLabels(), oldApps, shortcuts));
        });
    }

    @Override protected void onStart() {
        super.onStart();
        if (version == HomeMenuVersion.SHORTCUT && !pinned.isEmpty()) {
            awaitingLayout = grid.getViewTreeObserver();
            awaitingLayout.addOnPreDrawListener(firstLayout);
        }
    }

    private boolean animateFirstLayout() {
        stopWaitingForLayout();
        if (!closing) tiles.start(true, openedUp, prefs.speed(), () -> {});
        return true;
    }

    private void stopWaitingForLayout() {
        if (awaitingLayout == null) return;
        // The observer acquired before Dialog.show attaches its decor may have merged.
        ViewTreeObserver observer = awaitingLayout.isAlive() ? awaitingLayout : grid.getViewTreeObserver();
        observer.removeOnPreDrawListener(firstLayout);
        awaitingLayout = null;
    }

    @Override protected void onStop() {
        stopWaitingForLayout();
        tiles.cancel();
        if (settings != null) settings.dismiss();
        if (editor != null) editor.dismiss();
        motion.cancel();
        super.onStop();
    }

    private void closeFromSwipe(Decision direction) {
        stopWaitingForLayout();
        closing = true;
        if (version != HomeMenuVersion.SHORTCUT
                || !tiles.start(false, direction == Decision.UP, prefs.speed(), this::dismiss)) {
            dismiss();
        }
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        if (closing) return true;
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) {
            captured = false;
            motion.cancel();
            // Never take a scrolling app list's stream. The title remains a dismissal surface.
            int[] location = new int[2];
            grid.getLocationOnScreen(location);
            float y = event.getRawY() - location[1];
            if (y < 0 || y >= grid.getHeight()
                    || (!grid.canScrollVertically(-1) && !grid.canScrollVertically(1))) {
                motion.start(event);
            }
        } else {
            Decision result = motion.next(event);
            if (result == Decision.CAPTURE && !captured) {
                captured = true;
                MotionEvent cancel = MotionEvent.obtain(event);
                cancel.setAction(MotionEvent.ACTION_CANCEL);
                super.dispatchTouchEvent(cancel);
                cancel.recycle();
            }
            if (result == Decision.UP || result == Decision.DOWN) closeFromSwipe(result);
            if (captured) return true;
        }
        return super.dispatchTouchEvent(event);
    }

    static BaseAdapter previewRows(HomeMenuVersion selected, boolean labels,
            List<AppInfo> oldApps, HomeShortcutPool shortcuts) {
        boolean shortcut = selected == HomeMenuVersion.SHORTCUT;
        List<Item<AppInfo>> snapshot = shortcut ? shortcuts.pinned() : Collections.emptyList();
        return new Entries(oldApps, shortcuts, shortcut, labels, () -> snapshot);
    }

    private static final class Entries extends BaseAdapter {
        private final List<AppInfo> oldApps;
        private final HomeShortcutPool shortcuts;
        private final boolean shortcut;
        private final Supplier<List<Item<AppInfo>>> rows;
        private boolean labels;

        Entries(List<AppInfo> oldApps, HomeShortcutPool shortcuts, boolean shortcut,
                boolean labels, Supplier<List<Item<AppInfo>>> rows) {
            this.oldApps = oldApps;
            this.shortcuts = shortcuts;
            this.shortcut = shortcut;
            this.labels = labels;
            this.rows = rows;
        }

        @Override public int getCount() { return shortcut ? rows.get().size() : oldApps.size(); }
        @Override public Object getItem(int index) { return shortcut ? rows.get().get(index) : oldApps.get(index); }
        @Override public long getItemId(int index) { return index; }

        @Override public View getView(int index, View recycled, ViewGroup parent) {
            TextView text = recycled == null ? new TextView(parent.getContext()) : (TextView) recycled;
            int gap = Math.round(8 * text.getResources().getDisplayMetrics().density);
            text.setGravity(shortcut ? Gravity.CENTER : Gravity.START | Gravity.CENTER_VERTICAL);
            text.setPadding(gap, gap, gap, gap);
            text.setMinHeight(6 * gap);
            text.setCompoundDrawablePadding(gap);
            Drawable icon;
            if (shortcut) {
                Item<AppInfo> item = rows.get().get(index);
                text.setText(labels ? shortcuts.title(item) : null);
                text.setContentDescription(shortcuts.description(item));
                icon = shortcuts.icon(item);
            } else {
                AppInfo app = oldApps.get(index);
                text.setText(labels ? app.title : null);
                text.setContentDescription(app.contentDescription == null ? app.title : app.contentDescription);
                icon = app.iconBitmap != null ? new BitmapDrawable(text.getResources(), app.iconBitmap)
                        : text.getContext().getDrawable(android.R.drawable.sym_def_app_icon);
            }
            if (icon != null) icon.setBounds(0, 0, gap * 5, gap * 5);
            text.setCompoundDrawablesRelative(shortcut ? null : icon, shortcut ? icon : null, null, null);
            return text;
        }
    }
}
