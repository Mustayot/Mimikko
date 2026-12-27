package com.android.launcher3;

import android.content.Context;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.helper.ItemTouchHelper;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;

import com.android.launcher3.HomeShortcutPool.ReorderOffer;
import com.android.launcher3.ShortcutProjection.Item;

import java.util.Collections;
import java.util.List;
import java.util.function.BiConsumer;
import java.util.function.Consumer;

/** Editor-only grid; ItemTouchHelper moves a preview, never the saved shortcut list. */
final class ShortcutDragGrid extends RecyclerView {
    private final HomeShortcutPool pool;
    private final Consumer<Item<AppInfo>> choose;
    private final Consumer<Item<AppInfo>> remove;
    private final BiConsumer<ReorderOffer, List<Item<AppInfo>>> settle;
    private final TileAdapter tiles = new TileAdapter();
    private ItemTouchHelper helper;

    private ReorderOffer offer;
    private Item<AppInfo> selected;
    private Runnable add;
    private boolean showAdd;
    private List<Item<AppInfo>> rows = Collections.emptyList();
    private ShortcutDragOrder<Item<AppInfo>> drag;
    private boolean editorSinglePointer;
    private boolean singlePointer;
    private boolean release;
    private boolean closed;
    private boolean awaitingRefresh;
    private boolean detachedWithPreview;

    ShortcutDragGrid(Context context, HomeShortcutPool pool, Consumer<Item<AppInfo>> choose,
            BiConsumer<ReorderOffer, List<Item<AppInfo>>> settle, Consumer<Item<AppInfo>> remove) {
        super(context);
        this.pool = pool;
        this.choose = choose;
        this.settle = settle;
        this.remove = remove;
        setLayoutManager(ShortcutSpanGrid.layout(context, position ->
                validPosition(position) ? ShortcutSpanGrid.span(rows.get(position)) : 1));
        setNestedScrollingEnabled(false);
        setAdapter(tiles);
    }

    void show(ReorderOffer offer, Item<AppInfo> selected) {
        show(offer, selected, null);
    }

    void show(ReorderOffer offer, Item<AppInfo> selected, Runnable add) {
        if (closed) return;
        finish(false, false);
        awaitingRefresh = detachedWithPreview = false;
        this.offer = offer;
        this.selected = selected;
        this.add = add;
        rows = offer.shown;
        refreshAddPresence();
        tiles.notifyDataSetChanged();
    }

    void select(Item<AppInfo> current) {
        selected = current;
        tiles.notifyDataSetChanged();
    }

    void close() {
        closed = true;
        retireHelper();
    }

    /** Observe the dialog's complete stream, before sibling ViewGroups split pointers. */
    void onEditorTouch(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            cancelActiveGesture();
            editorSinglePointer = event.getPointerCount() == 1;
        } else if (action == MotionEvent.ACTION_CANCEL || event.getPointerCount() > 1) {
            editorSinglePointer = false;
            cancelActiveGesture();
        }
    }

    void endEditorTouch() {
        editorSinglePointer = false;
        cancelActiveGesture();
    }

    private void cancelActiveGesture() {
        singlePointer = release = false;
        if (drag != null) {
            finish(false, true);
            if (helper != null) requestDisallowInterceptTouchEvent(true);
        }
    }

    private void retireHelper() {
        editorSinglePointer = singlePointer = release = false;
        finish(false, false);
        if (helper == null) return;
        // The pinned helper does not clear selection on detach. Clear it through the
        // RecyclerView listener first, so a queued old scroll has no selected tile.
        requestDisallowInterceptTouchEvent(true);
        helper.attachToRecyclerView(null);
        helper = null;
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (closed) return;
        // Never let an old frame see the selection of a newly attached helper.
        helper = new ItemTouchHelper(new Drag());
        helper.attachToRecyclerView(this);
        if (detachedWithPreview) {
            detachedWithPreview = false;
            awaitingRefresh = true;
            settle.accept(offer, null);
        }
    }

    @Override protected void onDetachedFromWindow() {
        detachedWithPreview = drag != null || awaitingRefresh;
        retireHelper();
        super.onDetachedFromWindow();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        if (visibility != View.VISIBLE) endEditorTouch();
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            finish(false, true);
            singlePointer = editorSinglePointer && event.getPointerCount() == 1 && !touchesRemove(event);
        } else if (action == MotionEvent.ACTION_POINTER_DOWN || action == MotionEvent.ACTION_CANCEL) {
            singlePointer = false;
        }
        // Idle can also follow CANCEL or detach; only this pointer release may save.
        release = action == MotionEvent.ACTION_UP && editorSinglePointer && singlePointer
                && event.getPointerCount() == 1;
        try {
            return super.dispatchTouchEvent(event);
        } finally {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                singlePointer = release = false;
                finish(false, true);
            }
        }
    }

    private boolean touchesRemove(MotionEvent event) {
        View child = findChildViewUnder(event.getX(), event.getY());
        return child instanceof ShortcutTileView
                && ((ShortcutTileView) child).hitsEditorRemoval(event.getX() - child.getX(), event.getY() - child.getY());
    }

    private void finish(boolean commit, boolean notify) {
        if (drag == null) return;
        List<Item<AppInfo>> result = drag.finish(commit);
        drag = null;
        // Keep the last notified rows and Add count together until the editor posts its
        // authoritative render. The preview is inert while that rebind is pending.
        if (notify && !closed) {
            awaitingRefresh = true;
            settle.accept(offer, result);
        }
    }

    private boolean validPosition(int position) { return position >= 0 && position < rows.size(); }

    private void refreshAddPresence() {
        showAdd = add != null && offer.hasAdd(rows);
    }

    private final class Drag extends ItemTouchHelper.Callback {
        @Override public boolean isLongPressDragEnabled() {
            return singlePointer && !closed && !awaitingRefresh;
        }

        @Override public boolean isItemViewSwipeEnabled() { return false; }

        @Override public int getMovementFlags(RecyclerView list, ViewHolder tile) {
            int position = tile.getAdapterPosition();
            int flags = isLongPressDragEnabled() && validPosition(position)
                    ? ItemTouchHelper.UP | ItemTouchHelper.DOWN | ItemTouchHelper.START | ItemTouchHelper.END
                    : 0;
            return makeMovementFlags(flags, 0);
        }

        @Override public void onSelectedChanged(ViewHolder tile, int action) {
            super.onSelectedChanged(tile, action);
            if (action == ItemTouchHelper.ACTION_STATE_DRAG && tile != null
                    && drag == null && isLongPressDragEnabled()) {
                int position = tile.getAdapterPosition();
                if (offer != null && validPosition(position)) {
                    drag = new ShortcutDragOrder<>(offer.shown, position);
                }
            } else if (action == ItemTouchHelper.ACTION_STATE_IDLE) {
                finish(release && isAttachedToWindow(), true);
            }
        }

        @Override public boolean onMove(RecyclerView list, ViewHolder tile, ViewHolder target) {
            int from = tile.getAdapterPosition();
            int to = target.getAdapterPosition();
            if (!singlePointer || drag == null || !validPosition(to) || !drag.move(from, to, offer::allows)) return false;
            boolean previousAdd = showAdd;
            rows = drag.preview();
            refreshAddPresence();
            tiles.notifyItemMoved(from, to);
            if (previousAdd != showAdd) {
                if (showAdd) tiles.notifyItemInserted(rows.size());
                else tiles.notifyItemRemoved(rows.size());
            }
            return true;
        }

        @Override public void onSwiped(ViewHolder tile, int direction) {}
    }

    private final class TileAdapter extends Adapter<Tile> {
        @Override public int getItemCount() { return rows.size() + (showAdd ? 1 : 0); }

        @Override public Tile onCreateViewHolder(ViewGroup parent, int type) {
            Tile holder = new Tile(new ShortcutTileView(parent.getContext()));
            holder.view.setLayoutParams(new LayoutParams(-1, -2));
            holder.view.setFocusable(true);
            holder.view.setOnClickListener(view -> {
                int current = holder.getAdapterPosition();
                if (closed || awaitingRefresh || drag != null) return;
                if (validPosition(current)) choose.accept(rows.get(current));
                else if (current == rows.size() && showAdd && add != null) add.run();
            });
            return holder;
        }

        @Override public void onBindViewHolder(Tile holder, int position) {
            holder.view.cancelPendingInputEvents();
            if (position == rows.size() && showAdd) {
                CharSequence name = getContext().getText(R.string.shortcut_pool_add);
                holder.view.bind("add", name, name, getContext().getDrawable(android.R.drawable.ic_input_add),
                        false, true);
                holder.view.setSelected(false);
                holder.view.setEditorRemoval(null, null);
                return;
            }
            Item<AppInfo> expected = rows.get(position);
            holder.view.bind(expected.preset.id, pool.title(expected), pool.description(expected), pool.icon(expected),
                    true, expected.activity == null || expected.activity.currentUser);
            holder.view.setSelected(selected != null && HomeShortcutPool.sameSlot(expected, selected));
            holder.view.setEditorRemoval(getContext().getString(R.string.shortcut_pool_remove_slot,
                    pool.description(expected)), () -> {
                int index = holder.getAdapterPosition();
                if (!closed && !awaitingRefresh && drag == null && validPosition(index)
                        && HomeShortcutPool.sameSlot(expected, rows.get(index))) remove.accept(expected);
            });
        }

        @Override public void onViewRecycled(Tile holder) {
            holder.view.setEditorRemoval(null, null);
            super.onViewRecycled(holder);
        }
    }

    private static final class Tile extends ViewHolder {
        final ShortcutTileView view;

        Tile(ShortcutTileView view) {
            super(view);
            this.view = view;
        }
    }
}
