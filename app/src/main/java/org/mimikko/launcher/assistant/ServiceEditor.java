package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.support.v7.util.DiffUtil;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.helper.ItemTouchHelper;
import android.util.TypedValue;
import android.view.Gravity;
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
        LinearLayout panel = column();
        panel.setBackgroundColor(0x99000000);
        panel.setFitsSystemWindows(true);
        list = new RecyclerView(getContext());
        int edge = dp(20);
        list.setPadding(0, edge, 0, edge);
        list.setClipToPadding(false);
        list.setOverScrollMode(View.OVER_SCROLL_NEVER);
        list.setLayoutManager(new LinearLayoutManager(getContext()));
        list.setAdapter(rows);
        new ItemTouchHelper(new Drag()).attachToRecyclerView(list);
        panel.addView(list, new LinearLayout.LayoutParams(-1, 0, 1));
        TextView done = label(getContext().getString(android.R.string.ok), 14, false);
        done.setGravity(Gravity.CENTER);
        done.setBackgroundResource(R.drawable.desktop_service_edit_done);
        int feedback = selectable();
        if (feedback != 0) done.setForeground(getContext().getDrawable(feedback));
        done.setPadding(0, dp(8), 0, dp(8));
        done.setMinHeight(dp(48));
        done.setFocusable(true);
        done.setOnClickListener(v -> {
            if (editorFocused() && v.isAttachedToWindow()) {
                retire();
                dismiss();
            }
        });
        panel.addView(done, -1, -2);
        setContentView(panel);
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

    private Row focusedRow(Holder holder) {
        return editorFocused() && holder.itemView.isAttachedToWindow() ? rows.current(holder) : null;
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus && pendingFocus != null) scheduleRowFocus(pendingFocus);
    }

    private int selectable() {
        TypedValue value = new TypedValue();
        getContext().getTheme().resolveAttribute(android.R.attr.selectableItemBackground, value, true);
        return value.resourceId;
    }

    private int dp(int value) {
        return Math.round(getContext().getResources().getDisplayMetrics().density * value);
    }

    private LinearLayout column() {
        LinearLayout column = new LinearLayout(getContext());
        column.setOrientation(LinearLayout.VERTICAL);
        return column;
    }

    private TextView label(String name, int size, boolean bold) {
        TextView view = new TextView(getContext());
        view.setTextColor(Color.WHITE);
        view.setTextSize(size);
        if (bold) view.setTypeface(Typeface.DEFAULT_BOLD);
        view.setText(name);
        return view;
    }

    private final class Rows extends RecyclerView.Adapter<Holder> {
        private List<Row> items = session.rows();

        Rows() { setHasStableIds(true); }

        @Override public int getItemCount() { return items.size(); }

        @Override public long getItemId(int position) { return items.get(position).id; }

        @Override public Holder onCreateViewHolder(ViewGroup parent, int type) {
            LinearLayout row = column();
            row.setLayoutParams(new RecyclerView.LayoutParams(-1, -2));
            return new Holder(row);
        }

        @Override public void onBindViewHolder(Holder holder, int position) {
            LinearLayout row = (LinearLayout) holder.itemView;
            holder.bound = items.get(position);
            holder.handle = null;
            holder.toggle = null;
            row.removeAllViews();
            if (holder.bound.id == Row.TITLE) {
                TextView title = label(getContext().getString(R.string.service_grid_edit), 26, true);
                title.setPaddingRelative(dp(15), 0, dp(15), 0);
                row.addView(title);
                TextView hint = label(getContext().getString(R.string.service_grid_hint), 14, false);
                hint.setPaddingRelative(dp(15), 0, dp(15), 0);
                row.addView(hint);
            } else if (holder.bound.card == null) {
                TextView section = label(getContext().getString(holder.bound.id == Row.ADDED_LABEL
                        ? R.string.service_grid_added : R.string.service_grid_available), 14, true);
                section.setPaddingRelative(dp(18), dp(30), dp(18), dp(6));
                row.addView(section);
            } else {
                row.addView(content(holder, holder.bound));
                View line = new View(getContext());
                line.setBackgroundColor(0x33ffffff);
                LinearLayout.LayoutParams rule = new LinearLayout.LayoutParams(-1, 1);
                rule.setMarginStart(dp(holder.bound.added ? 80 : 60));
                row.addView(line, rule);
            }
            postFocusIfPending(holder);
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

    private View content(Holder holder, Row row) {
        Context context = getContext();
        LinearLayout line = new LinearLayout(context);
        line.setGravity(Gravity.CENTER_VERTICAL);
        line.setPaddingRelative(dp(15), 0, 0, 0);
        String name = context.getString(ServicePage.label(row.card));
        if (row.added) {
            ImageButton grip = button(R.drawable.desktop_service_edit_handle);
            if (row.editable()) {
                holder.handle = grip;
                grip.setContentDescription(context.getString(R.string.service_grid_move, name));
                grip.setOnClickListener(v -> {
                    if (v.isAttachedToWindow() && focusedRow(holder) == row) moveByButton(row, v);
                });
            } else {
                grip.setVisibility(View.INVISIBLE);
            }
            line.addView(grip, dp(36), dp(48));
        }

        ImageView mark = new ImageView(context);
        mark.setScaleType(ImageView.ScaleType.FIT_CENTER);
        mark.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        mark.setImageResource(editorIcon(row.card));
        line.addView(mark, dp(40), dp(40));

        LinearLayout titles = column();
        titles.setPaddingRelative(dp(5), dp(13), 0, dp(13));
        TextView title = label(row.card.route == null ? name
                : context.getString(R.string.service_grid_quick, name), 16, true);
        titles.addView(title);
        TextView status = label(context.getString(row.card == Card.USER ? R.string.service_grid_desc_user
                : row.card == Card.SCHEDULE ? R.string.service_grid_desc_schedule
                        : R.string.service_grid_desc_offline), 13, false);
        status.setPadding(0, dp(5), 0, 0);
        titles.addView(status);
        line.addView(titles, new LinearLayout.LayoutParams(0, -2, 1));
        if (!row.added || row.editable()) {
            ImageButton toggle = button(row.added ? R.drawable.desktop_service_edit_remove
                    : R.drawable.desktop_service_edit_add);
            holder.toggle = toggle;
            toggle.setContentDescription(context.getString(row.added
                    ? R.string.service_grid_remove : R.string.card_add, name));
            toggle.setOnClickListener(v -> {
                if (!v.isAttachedToWindow() || focusedRow(holder) != row) return;
                boolean follow = v.hasFocus();
                Row next = session.toggle(row);
                if (next == null) return;
                rows.replace();
                if (follow) requestRowFocus(next, false, v);
            });
            line.addView(toggle, dp(48), dp(48));
        }
        return line;
    }

    private int editorIcon(Card card) {
        if (card == Card.USER) return R.drawable.desktop_service_edit_panel;
        if (card == Card.DAILY) return R.drawable.desktop_service_edit_daily;
        return getContext().getResources().getBoolean(R.bool.desktop_service_art)
                ? ServicePage.quickIcon(card) : android.R.drawable.ic_menu_view;
    }

    private ImageButton button(int icon) {
        ImageButton button = new ImageButton(getContext());
        button.setBackgroundResource(selectable());
        button.setImageResource(icon);
        button.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        button.setFocusable(true);
        return button;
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
                    AlertDialog active = moveDialog;
                    if (active == null || active != d || !currentVisit() || !active.isShowing()) return;
                    Window window = active.getWindow();
                    if (window != null && window.getDecorView().hasWindowFocus()
                            && session.commit(choices.get(index))) rows.replace();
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

        Holder(LinearLayout item) { super(item); }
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
