package com.android.launcher3;

import android.content.Context;
import android.graphics.Rect;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;

import com.android.launcher3.ShortcutProjection.Item;

import java.util.function.IntUnaryOperator;

/** Native four-column placement shared by all New menu surfaces. */
final class ShortcutSpanGrid extends RecyclerView {
    interface Action {
        boolean onTile(View tile, int index);
    }

    private final GridLayoutManager columns;
    private final Tiles tiles = new Tiles();
    private BaseAdapter rows;
    private Action click, longClick;

    ShortcutSpanGrid(Context context) {
        super(context);
        columns = ShortcutSpanGrid.layout(context, this::spanAt);
        setLayoutManager(columns);
        setItemAnimator(null); // The active menu owns its separate tile transitions.
        setAdapter(tiles);
    }

    static GridLayoutManager layout(Context context, IntUnaryOperator span) {
        GridLayoutManager layout = new GridLayoutManager(context, ShortcutSelection.COLUMNS);
        layout.setSpanSizeLookup(new GridLayoutManager.SpanSizeLookup() {
            @Override public int getSpanSize(int position) { return span.applyAsInt(position); }
        });
        return layout;
    }

    static int span(Object row) {
        return row instanceof Item ? ShortcutPresets.span(((Item<?>) row).preset.id) : 1;
    }

    private int spanAt(int position) {
        return position >= 0 && position < count() ? span(rows.getItem(position)) : 1;
    }

    void bindRows(BaseAdapter next, Action click, Action longClick) {
        rows = next;
        this.click = click;
        this.longClick = longClick;
        refreshRows();
    }

    void refreshRows() { tiles.notifyDataSetChanged(); }

    int firstVisible() { return columns.findFirstVisibleItemPosition(); }

    void space(int inset) {
        setPadding(inset, inset, inset, inset);
        addItemDecoration(new ItemDecoration() {
            @Override public void getItemOffsets(Rect out, View item, RecyclerView parent, State state) {
                out.set(inset, inset, inset, inset);
            }
        });
    }

    private int count() { return rows == null ? 0 : rows.getCount(); }

    private static final class Holder extends ViewHolder {
        final FrameLayout frame;
        View tile;
        Object binding;

        Holder(FrameLayout frame) {
            super(frame);
            this.frame = frame;
        }
    }

    private final class Tiles extends Adapter<Holder> {
        @Override public int getItemCount() { return count(); }

        @Override public Holder onCreateViewHolder(ViewGroup parent, int unused) {
            FrameLayout frame = new FrameLayout(parent.getContext());
            frame.setLayoutParams(new RecyclerView.LayoutParams(-1, -2));
            return new Holder(frame);
        }

        @Override public void onBindViewHolder(Holder holder, int position) {
            BaseAdapter owner = rows;
            Object exact = owner.getItem(position);
            Object binding = new Object();
            holder.binding = binding;
            if (holder.tile != null) holder.tile.cancelPendingInputEvents();
            View tile = owner.getView(position, holder.tile, holder.frame);
            if (tile != holder.tile) {
                holder.frame.removeAllViews();
                holder.frame.addView(tile, new FrameLayout.LayoutParams(-1, -2));
                holder.tile = tile;
            }
            tile.setPressed(false);
            tile.setOnClickListener(click == null ? null
                    : v -> route(holder, owner, exact, binding, v, click));
            tile.setOnLongClickListener(longClick == null ? null
                    : v -> route(holder, owner, exact, binding, v, longClick));
            tile.setClickable(click != null);
            tile.setLongClickable(longClick != null);
            tile.setFocusable(click != null || longClick != null);
        }

        private boolean route(Holder holder, BaseAdapter owner, Object exact, Object binding,
                View tile, Action action) {
            int now = holder.getAdapterPosition();
            return action != null && rows == owner && holder.binding == binding
                    && now >= 0 && now < count() && holder.tile == tile && rows.getItem(now) == exact
                    && tile.isAttachedToWindow() && tile.isShown() && tile.hasWindowFocus()
                    && action.onTile(tile, now);
        }

        @Override public void onViewRecycled(Holder holder) {
            holder.binding = null;
            if (holder.tile == null) return;
            holder.tile.cancelPendingInputEvents();
            holder.tile.setOnClickListener(null);
            holder.tile.setOnLongClickListener(null);
        }
    }
}
