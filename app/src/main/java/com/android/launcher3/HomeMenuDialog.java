package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.drawable.BitmapDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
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
    private AlertDialog chooser;
    private boolean captured;

    HomeMenuDialog(Launcher home, List<AppInfo> apps) {
        super(home);
        this.home = home;
        this.apps = apps;
        motion = new HomeMenuMotion(home);
        grid = new GridView(getContext());
        grid.setOnItemClickListener((parent, view, index, id) -> {
            AppInfo item = apps.get(index);
            // Do not modify the intent shared with the drawer.
            if (home.startActivitySafely(view, new Intent(item.intent), item)) dismiss();
        });
        if (apps.isEmpty()) setMessage(home.getString(R.string.menu_empty));
        else setView(grid);
        bind();
        setButton(BUTTON_NEUTRAL, home.getString(R.string.home_menu_version),
                (OnClickListener) null);
        setButton(BUTTON_NEGATIVE, home.getString(android.R.string.cancel), (OnClickListener) null);
    }

    private void bind() {
        HomeMenuVersion version = HomeMenuVersion.read(Utilities.getPrefs(home));
        setTitle(home.getString(R.string.home_menu_title, home.getString(version.label)));
        grid.setNumColumns(version.columns);
        grid.setAdapter(new Entries(version == HomeMenuVersion.SHORTCUT));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        // Back from the picker returns to this menu without changing the selection.
        getButton(BUTTON_NEUTRAL).setOnClickListener(v ->
                chooser = HomeMenuVersion.choose(home, this::bind));
    }

    @Override protected void onStop() {
        if (chooser != null) chooser.dismiss();
        motion.cancel();
        super.onStop();
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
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
            if (result == Decision.UP || result == Decision.DOWN) dismiss();
            if (captured) return true;
        }
        return super.dispatchTouchEvent(event);
    }

    private final class Entries extends BaseAdapter {
        private final boolean tiles;

        Entries(boolean tiles) {
            this.tiles = tiles;
        }

        @Override public int getCount() { return apps.size(); }
        @Override public AppInfo getItem(int index) { return apps.get(index); }
        @Override public long getItemId(int index) { return index; }

        @Override public View getView(int index, View recycled, ViewGroup parent) {
            TextView text = recycled == null ? new TextView(getContext()) : (TextView) recycled;
            AppInfo app = getItem(index);
            int gap = Math.round(8 * home.getResources().getDisplayMetrics().density);
            text.setGravity(tiles ? Gravity.CENTER : Gravity.START | Gravity.CENTER_VERTICAL);
            text.setPadding(gap, gap, gap, gap);
            text.setMinHeight(6 * gap);
            text.setCompoundDrawablePadding(gap);
            text.setText(app.title);
            text.setContentDescription(app.contentDescription == null ? app.title : app.contentDescription);
            BitmapDrawable icon = null;
            if (app.iconBitmap != null) {
                icon = new BitmapDrawable(home.getResources(), app.iconBitmap);
                icon.setBounds(0, 0, gap * 5, gap * 5);
            }
            text.setCompoundDrawablesRelative(tiles ? null : icon, tiles ? icon : null, null, null);
            return text;
        }
    }
}
