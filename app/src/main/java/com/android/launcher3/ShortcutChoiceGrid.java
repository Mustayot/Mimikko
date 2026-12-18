package com.android.launcher3;

import android.content.Context;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.GridView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.ShortcutProjection.Item;

/** The inline mode-3 pool. Selection only exchanges cells; the editor owns the return. */
final class ShortcutChoiceGrid extends LinearLayout {
    private final HomeShortcutPool pool;
    private final ShortcutDraft<AppInfo> draft;

    ShortcutChoiceGrid(Context context, HomeShortcutPool pool, ShortcutDraft<AppInfo> draft,
            TextView preview, Runnable changed) {
        super(context);
        this.pool = pool;
        this.draft = draft;
        setOrientation(VERTICAL);
        setPadding(dp(8), dp(4), dp(8), dp(4));
        preview.setGravity(Gravity.CENTER_VERTICAL);
        preview.setMaxLines(2);
        preview.setEllipsize(TextUtils.TruncateAt.END);
        preview.setMinimumHeight(dp(48));
        addView(preview, new LayoutParams(-1, -2));
        TextView hint = new TextView(context);
        hint.setText(R.string.desktop_new_menu_preview_hint);
        addView(hint, new LayoutParams(-1, -2));
        GridView grid = new GridView(context);
        grid.setNumColumns(4);
        grid.setGravity(Gravity.CENTER);
        Cells cells = new Cells();
        grid.setAdapter(cells);
        grid.setOnItemClickListener((parent, view, index, id) -> {
            if (view == null || !isShown() || index < 0 || index >= cells.getCount()) return;
            Item<AppInfo> item = cells.getItem(index);
            if (view.getTag() != item || !draft.exchange(index, item)) return;
            cells.notifyDataSetChanged();
            changed.run();
        });
        addView(grid, new LayoutParams(-1, -2, 1));
    }

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    private final class Cells extends BaseAdapter {
        @Override public int getCount() { return draft.options.size(); }
        @Override public Item<AppInfo> getItem(int index) { return draft.options.get(index); }
        @Override public long getItemId(int index) { return index; }

        @Override public View getView(int index, View recycled, ViewGroup parent) {
            ShortcutTileView cell = ShortcutTileView.obtain(recycled, getContext());
            Item<AppInfo> item = getItem(index);
            cell.setTag(item);
            cell.bind(item.preset.id, pool.title(item), pool.targetLabel(item), pool.icon(item),
                    true, item.activity == null || item.activity.currentUser);
            return cell;
        }
    }
}
