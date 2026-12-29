package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.support.v7.util.DiffUtil;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.helper.ItemTouchHelper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import org.mimikko.launcher.assistant.ServiceEditSession.Move;
import org.mimikko.launcher.assistant.ServiceEditSession.Row;
import org.mimikko.launcher.assistant.ServiceGrid.Card;

import java.util.ArrayList;
import java.util.List;
import java.util.function.BiConsumer;
import java.util.function.Predicate;

/** M147: bo/gy/gz/h0 layout, two sections, write-through edits and an exit-only OK. */
final class ServiceEditor extends Dialog {
    private final ServiceEditSession session;
    private final Rows rows;
    private final Predicate<ServiceEditor> ownsVisit;
    private RecyclerView list;
    private AlertDialog moveDialog;
    private Row pendingFocus;
    private View focusOrigin;
    private boolean restoreHandle;

    ServiceEditor(Context context, ServiceGrid grid, Predicate<ServiceEditor> ownsVisit,
            BiConsumer<ServiceEditor, String> save) {
        super(context, android.R.style.Theme_Material_NoActionBar);
        this.ownsVisit = ownsVisit;
        session = new ServiceEditSession(grid, encoded -> save.accept(this, encoded),
                this::currentVisit);
        rows = new Rows();
    }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        setContentView(R.layout.service_edit_panel);
        list = findViewById(R.id.service_edit_list);
        list.setLayoutManager(new LinearLayoutManager(getContext()));
        list.setAdapter(rows);
        new ItemTouchHelper(new Drag()).attachToRecyclerView(list);
        findViewById(R.id.service_edit_done).setOnClickListener(v -> {
            if (editorFocused() && v.isAttachedToWindow()) {
                retire();
                dismiss();
            }
        });
    }

    @Override protected void onStart() {
        super.onStart();
        if (getWindow() != null) getWindow().setLayout(-1, -1);
    }

    @Override protected void onStop() {
        retire();
        super.onStop();
    }

    void retire() {
        session.close();
        clearRowFocus();
        AlertDialog picker = moveDialog;
        moveDialog = null;
        if (picker != null) picker.dismiss();
    }

    private boolean currentVisit() {
        return isShowing() && list != null && list.isAttachedToWindow() && ownsVisit.test(this);
    }

    private boolean editorFocused() {
        return currentVisit() && moveDialog == null && list.hasWindowFocus();
    }

    private boolean childFocused(DialogInterface candidate) {
        AlertDialog active = moveDialog;
        if (active == null || active != candidate || !currentVisit() || !active.isShowing()) {
            return false;
        }
        Window window = active.getWindow();
        return window != null && window.getDecorView().hasWindowFocus();
    }

    private Row focusedRow(Holder holder) {
        return editorFocused() && holder.itemView.isAttachedToWindow() ? rows.current(holder) : null;
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus && pendingFocus != null) scheduleRowFocus(pendingFocus);
    }

    private int dp(int value) {
        return Math.round(getContext().getResources().getDisplayMetrics().density * value);
    }

    private final class Rows extends RecyclerView.Adapter<Holder> {
        private List<Row> items = session.rows();

        Rows() { setHasStableIds(true); }

        @Override public int getItemCount() { return items.size(); }

        @Override public long getItemId(int position) { return items.get(position).id; }

        @Override public int getItemViewType(int position) {
            Row row = items.get(position);
            if (row.id == Row.TITLE) return R.layout.service_edit_header;
            return row.card == null ? R.layout.service_edit_section : R.layout.service_edit_item;
        }

        @Override public Holder onCreateViewHolder(ViewGroup parent, int layout) {
            return new Holder(LayoutInflater.from(parent.getContext()).inflate(layout, parent, false));
        }

        @Override public void onBindViewHolder(Holder holder, int position) {
            holder.bound = items.get(position);
            if (holder.bound.card != null) {
                bindCard(holder, holder.bound);
            } else if (holder.bound.id != Row.TITLE) {
                ((TextView) holder.itemView).setText(holder.bound.id == Row.ADDED_LABEL
                        ? R.string.service_grid_added : R.string.service_grid_available);
            }
            postFocusIfPending(holder);
        }

        @Override public void onViewRecycled(Holder holder) {
            holder.bound = null;
            super.onViewRecycled(holder);
        }

        @Override public void onViewAttachedToWindow(Holder holder) {
            super.onViewAttachedToWindow(holder);
            postFocusIfPending(holder);
        }

        Row current(Holder holder) {
            int position = holder.getAdapterPosition();
            return position >= 0 && position < items.size() && items.get(position) == holder.bound
                    ? holder.bound : null;
        }

        void replace() {
            List<Row> old = items;
            List<Row> next = session.rows();
            items = next;
            DiffUtil.calculateDiff(new DiffUtil.Callback() {
                @Override public int getOldListSize() { return old.size(); }
                @Override public int getNewListSize() { return next.size(); }
                @Override public boolean areItemsTheSame(int from, int to) {
                    return old.get(from).id == next.get(to).id;
                }
                @Override public boolean areContentsTheSame(int from, int to) {
                    Row a = old.get(from), b = next.get(to);
                    return a.card == b.card && a.added == b.added;
                }
            }).dispatchUpdatesTo(this);
        }

        void moved(int from, int to) {
            items = session.rows();
            notifyItemMoved(from, to);
            // Use the L3 swap, not a range rotation.
            if (Math.abs(from - to) > 1) notifyItemMoved(to + Integer.signum(from - to), from);
        }
    }

    private void bindCard(Holder holder, Row row) {
        Context context = getContext();
        String name = context.getString(ServicePage.label(row.card));
        ImageButton handle = holder.itemView.findViewById(R.id.service_edit_handle);
        handle.setVisibility(!row.added ? View.GONE : row.editable() ? View.VISIBLE : View.INVISIBLE);
        handle.setContentDescription(row.editable()
                ? context.getString(R.string.service_grid_move, name) : null);
        handle.setOnClickListener(row.editable() ? v -> {
            if (v.isAttachedToWindow() && focusedRow(holder) == row) moveByButton(row, v);
        } : null);
        holder.handle = row.editable() ? handle : null;

        ImageView mark = holder.itemView.findViewById(R.id.service_edit_icon);
        mark.setImageResource(editorIcon(row.card));
        TextView title = holder.itemView.findViewById(R.id.service_edit_item_title);
        title.setText(row.card.route == null ? name : context.getString(R.string.service_grid_quick, name));
        TextView status = holder.itemView.findViewById(R.id.service_edit_item_desc);
        status.setText(cardDescription(row.card));
        View line = holder.itemView.findViewById(R.id.service_edit_divider);
        LinearLayout.LayoutParams rule = (LinearLayout.LayoutParams) line.getLayoutParams();
        rule.setMarginStart(dp(row.added ? 96 : 60));
        line.setLayoutParams(rule);

        boolean editable = !row.added || row.editable();
        ImageButton toggle = holder.itemView.findViewById(R.id.service_edit_toggle);
        toggle.setVisibility(editable ? View.VISIBLE : View.GONE);
        toggle.setImageResource(row.added ? R.drawable.desktop_service_edit_remove
                : R.drawable.desktop_service_edit_add);
        toggle.setContentDescription(editable ? context.getString(row.added
                ? R.string.service_grid_remove : R.string.card_add, name) : null);
        toggle.setOnClickListener(editable ? v -> {
            if (!v.isAttachedToWindow() || focusedRow(holder) != row) return;
            boolean follow = v.hasFocus();
            Row next = session.toggle(row);
            if (next == null) return;
            rows.replace();
            if (follow) requestRowFocus(next, false, v);
        } : null);
        holder.toggle = editable ? toggle : null;
    }

    private static int cardDescription(Card card) {
        switch (card) {
            case USER: return R.string.service_grid_desc_user;
            case DAILY: return R.string.service_grid_desc_daily;
            case NEWS: return R.string.service_grid_desc_news;
            case WALLPAPER: return R.string.service_grid_desc_wallpaper;
            case BANGUMI: return R.string.service_grid_desc_bangumi;
            case SCHEDULE: return R.string.service_grid_desc_schedule;
            case GAMES: return R.string.service_grid_desc_offline;
            default: throw new AssertionError(card);
        }
    }

    private int editorIcon(Card card) {
        if (card == Card.USER) return R.drawable.desktop_service_edit_panel;
        if (card == Card.DAILY) return R.drawable.desktop_service_edit_daily;
        return getContext().getResources().getBoolean(R.bool.desktop_service_art)
                ? ServicePage.quickIcon(card) : android.R.drawable.ic_menu_view;
    }

    private void moveByButton(Row row, View origin) {
        if (!editorFocused()) return;
        List<String> names = new ArrayList<>();
        List<Move> choices = new ArrayList<>();
        for (int direction : new int[]{-1, 1}) {
            Move next = session.choice(row, direction);
            if (next == null) continue;
            choices.add(next);
            names.add(getContext().getString(direction < 0 ? R.string.card_up : R.string.card_down));
        }
        if (names.isEmpty()) return;
        AlertDialog picker = new AlertDialog.Builder(getContext()).setTitle(ServicePage.label(row.card))
                .setItems(names.toArray(new String[0]), (d, index) -> {
                    if (childFocused(d) && session.commit(choices.get(index))) rows.replace();
                }).create();
        moveDialog = picker;
        picker.setOnDismissListener(d -> {
            if (moveDialog != picker) return;
            moveDialog = null;
            if (currentVisit() && !list.isInTouchMode()) requestRowFocus(row, true, origin);
        });
        picker.show();
    }

    private void requestRowFocus(Row row, boolean handle, View origin) {
        pendingFocus = row;
        focusOrigin = origin;
        restoreHandle = handle;
        scheduleRowFocus(row);
    }

    private void scheduleRowFocus(Row row) {
        list.post(() -> {
            if (!currentVisit() || pendingFocus != row) return;
            RecyclerView.ViewHolder candidate = list.findViewHolderForItemId(row.id);
            if (candidate instanceof Holder && ((Holder) candidate).bound == row) {
                focusIfReady((Holder) candidate);
                return;
            }
            if (!canRetryFocus(null)) return;
            int position = rows.items.indexOf(row);
            if (position >= 0) list.scrollToPosition(position);
        });
    }

    private void postFocusIfPending(Holder holder) {
        Row expected = pendingFocus;
        if (expected == null || holder.bound != expected) return;
        list.post(() -> {
            if (pendingFocus == expected && holder.bound == expected) focusIfReady(holder);
        });
    }

    private boolean canRetryFocus(View goal) {
        if (pendingFocus == null || !editorFocused()) {
            return false;
        }
        View focused = getCurrentFocus();
        if (list.isInTouchMode() || (focused != null && focused != list
                && focused != focusOrigin && focused != goal)) {
            clearRowFocus();
            return false;
        }
        return true;
    }

    private void clearRowFocus() {
        pendingFocus = null;
        focusOrigin = null;
    }

    private boolean focusIfReady(Holder holder) {
        if (pendingFocus == null || holder.bound != pendingFocus || !holder.itemView.isAttachedToWindow()) {
            return false;
        }
        View target = restoreHandle ? holder.handle : holder.toggle;
        if (target == null || !canRetryFocus(target)) return false;
        if (getCurrentFocus() != target && !target.requestFocus()) return false;
        clearRowFocus();
        return true;
    }

    private static final class Holder extends RecyclerView.ViewHolder {
        Row bound;
        View handle, toggle;

        Holder(View item) { super(item); }
    }

    private final class Drag extends ItemTouchHelper.Callback {
        @Override public int getMovementFlags(RecyclerView view, RecyclerView.ViewHolder holder) {
            Row row = focusedRow((Holder) holder);
            return makeMovementFlags(row != null && row.editable()
                    ? ItemTouchHelper.UP | ItemTouchHelper.DOWN : 0, 0);
        }

        @Override public boolean onMove(RecyclerView view, RecyclerView.ViewHolder row,
                RecyclerView.ViewHolder target) {
            int from = row.getAdapterPosition(), to = target.getAdapterPosition();
            if (!session.swap(focusedRow((Holder) row), focusedRow((Holder) target))) return false;
            rows.moved(from, to);
            return true;
        }

        @Override public void onSwiped(RecyclerView.ViewHolder row, int direction) {}
    }
}
