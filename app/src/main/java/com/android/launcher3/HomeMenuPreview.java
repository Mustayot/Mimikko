package com.android.launcher3;

import android.content.Context;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.TextView;

import java.util.function.Function;

/** Read-only M167 projection. Share menu rows without sharing its launch/edit handlers. */
final class HomeMenuPreview extends FrameLayout {
    private final GridView grid;
    private final TextView empty;
    private final Function<HomeMenuVersion, BaseAdapter> source;
    private HomeMenuVersion version;
    private boolean labels;

    HomeMenuPreview(Context context, Function<HomeMenuVersion, BaseAdapter> source) {
        super(context);
        this.source = source;
        grid = new GridView(context);
        grid.setContentDescription(context.getText(R.string.home_menu_preview));
        empty = new TextView(context);
        empty.setGravity(Gravity.CENTER);
        addView(grid, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        addView(empty, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT,
                Gravity.CENTER));
        grid.setEmptyView(empty);
    }

    void bind(HomeMenuVersion selected, boolean showLabels) {
        if (version == selected && labels == showLabels) return;
        version = selected;
        labels = showLabels;
        empty.setText(selected == HomeMenuVersion.SHORTCUT
                ? R.string.shortcut_pool_empty : R.string.menu_empty);
        grid.setNumColumns(selected.columns);
        grid.setAdapter(new ReadOnlyRows(source.apply(selected)));
    }

    private static final class ReadOnlyRows extends BaseAdapter {
        private final BaseAdapter source;

        ReadOnlyRows(BaseAdapter source) { this.source = source; }

        @Override public int getCount() { return source.getCount(); }
        @Override public Object getItem(int index) { return source.getItem(index); }
        @Override public long getItemId(int index) { return source.getItemId(index); }
        @Override public boolean areAllItemsEnabled() { return false; }
        @Override public boolean isEnabled(int index) { return false; }

        @Override public View getView(int index, View recycled, ViewGroup parent) {
            View row = source.getView(index, recycled, parent);
            row.setClickable(false);
            row.setLongClickable(false);
            row.setFocusable(false);
            return row;
        }
    }
}
