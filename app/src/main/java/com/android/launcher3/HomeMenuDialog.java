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
import android.widget.GridView;
import android.widget.TextView;

import com.android.launcher3.HomeMenuGesture.Decision;

import java.util.List;

/** Provisional P6 app surfaces. Use the visible, profile-qualified drawer projection only. */
final class HomeMenuDialog extends AlertDialog {
    private final Launcher home;
    private final List<AppInfo> apps;
    private final GridView grid;
    private final HomeMenuMotion motion;
    private final HomeMenuPreferences prefs;
    private final HomeMenuTileMotion tiles;
    private final boolean openedUp;
    private final ViewTreeObserver.OnPreDrawListener firstLayout = this::animateFirstLayout;
    private ViewTreeObserver awaitingLayout;
    private AlertDialog settings;
    private HomeMenuVersion version;
    private Entries entries;
    private boolean closing;
    private boolean captured;

    HomeMenuDialog(Launcher home, List<AppInfo> apps, Decision direction) {
        super(home);
        this.home = home;
        this.apps = apps;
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
        grid.setOnItemClickListener((parent, view, index, id) -> {
            AppInfo item = apps.get(index);
            // Do not modify the intent shared with the drawer.
            if (home.startActivitySafely(view, new Intent(item.intent), item)) dismiss();
        });
        if (apps.isEmpty()) setMessage(home.getString(R.string.menu_empty));
        else setView(grid);
        bind();
        setButton(BUTTON_NEUTRAL, home.getString(R.string.home_menu_settings_title),
                (OnClickListener) null);
        setButton(BUTTON_NEGATIVE, home.getString(android.R.string.cancel), (OnClickListener) null);
    }

    private void bind() {
        stopWaitingForLayout();
        tiles.cancel();
        HomeMenuVersion selected = prefs.version();
        boolean labels = prefs.showsLabels();
        if (version != selected) {
            version = selected;
            setTitle(home.getString(R.string.home_menu_title, home.getString(version.label)));
            grid.setNumColumns(version.columns);
            entries = new Entries(version == HomeMenuVersion.SHORTCUT, labels);
            grid.setAdapter(entries);
        } else if (entries.labels != labels) {
            entries.labels = labels;
            entries.notifyDataSetChanged();
        }
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getButton(BUTTON_NEUTRAL).setOnClickListener(v -> {
            stopWaitingForLayout();
            tiles.cancel();
            settings = HomeMenuSettings.open(home, this::bind);
        });
    }

    @Override protected void onStart() {
        super.onStart();
        if (version == HomeMenuVersion.SHORTCUT && !apps.isEmpty()) {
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

    private final class Entries extends BaseAdapter {
        private final boolean shortcut;
        private boolean labels;

        Entries(boolean shortcut, boolean labels) {
            this.shortcut = shortcut;
            this.labels = labels;
        }

        @Override public int getCount() { return apps.size(); }
        @Override public AppInfo getItem(int index) { return apps.get(index); }
        @Override public long getItemId(int index) { return index; }

        @Override public View getView(int index, View recycled, ViewGroup parent) {
            TextView text = recycled == null ? new TextView(getContext()) : (TextView) recycled;
            AppInfo app = getItem(index);
            int gap = Math.round(8 * home.getResources().getDisplayMetrics().density);
            text.setGravity(shortcut ? Gravity.CENTER : Gravity.START | Gravity.CENTER_VERTICAL);
            text.setPadding(gap, gap, gap, gap);
            text.setMinHeight(6 * gap);
            text.setCompoundDrawablePadding(gap);
            text.setText(labels ? app.title : null);
            text.setContentDescription(app.contentDescription == null ? app.title : app.contentDescription);
            Drawable icon = app.iconBitmap != null
                    ? new BitmapDrawable(home.getResources(), app.iconBitmap)
                    : getContext().getDrawable(android.R.drawable.sym_def_app_icon);
            if (icon != null) icon.setBounds(0, 0, gap * 5, gap * 5);
            text.setCompoundDrawablesRelative(shortcut ? null : icon, shortcut ? icon : null, null, null);
            return text;
        }
    }
}
