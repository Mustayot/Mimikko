package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.helper.ItemTouchHelper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import org.mimikko.launcher.assistant.ServiceGrid.Card;
import org.mimikko.launcher.assistant.ServicePage.Holder;

import java.util.ArrayList;
import java.util.List;

/** M147: one header, Added and Available groups. Each change persists; OK only exits. */
final class ServiceEditor extends Dialog {
    private static final int FIRST_CARD = 2;
    private final ServiceGrid grid;
    private final Runnable save;
    private final Rows rows = new Rows();
    private AlertDialog moveDialog;

    ServiceEditor(Context context, ServiceGrid grid, Runnable save) {
        super(context, android.R.style.Theme_Material_NoActionBar);
        this.grid = grid;
        this.save = save;
    }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        LinearLayout panel = column();
        panel.setBackgroundColor(0x99000000);
        panel.setFitsSystemWindows(true);
        RecyclerView list = new RecyclerView(getContext());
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
        done.setBackgroundResource(R.drawable.service_surface);
        done.setPadding(0, dp(8), 0, dp(8));
        done.setMinHeight(dp(48));
        done.setFocusable(true);
        done.setOnClickListener(v -> dismiss());
        panel.addView(done, -1, -2);
        setContentView(panel);
    }

    @Override protected void onStop() {
        if (moveDialog != null) moveDialog.dismiss();
        super.onStop();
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
        @Override public int getItemCount() {
            return FIRST_CARD + grid.added().size() + 1 + grid.available().size();
        }

        @Override public Holder onCreateViewHolder(ViewGroup parent, int type) {
            LinearLayout row = column();
            row.setLayoutParams(new RecyclerView.LayoutParams(-1, -2));
            return new Holder(row);
        }

        @Override public void onBindViewHolder(Holder holder, int position) {
            LinearLayout row = (LinearLayout) holder.itemView;
            row.removeAllViews();
            int divider = FIRST_CARD + grid.added().size();
            if (position == 0) {
                TextView title = label(getContext().getString(R.string.service_grid_edit), 26, true);
                title.setPadding(dp(15), 0, dp(15), 0);
                row.addView(title);
                TextView hint = label(getContext().getString(R.string.service_grid_hint), 14, false);
                hint.setPadding(dp(15), 0, dp(15), 0);
                row.addView(hint);
            } else if (position == 1 || position == divider) {
                TextView section = label(getContext().getString(position == 1
                        ? R.string.service_grid_added : R.string.service_grid_available), 14, true);
                section.setPadding(dp(18), dp(30), dp(18), dp(6));
                row.addView(section);
            } else {
                boolean added = position < divider;
                int index = position - FIRST_CARD;
                Card card = added ? grid.added().get(index)
                        : grid.available().get(position - divider - 1);
                row.addView(content(holder, card, added, grid.editable(index)));
                View line = new View(getContext());
                line.setBackgroundColor(0x33ffffff);
                row.addView(line, -1, 1);
            }
        }
    }

    private View content(Holder holder, Card card, boolean added, boolean movable) {
        Context context = getContext();
        LinearLayout line = new LinearLayout(context);
        line.setGravity(Gravity.CENTER_VERTICAL);
        line.setPadding(dp(15), 0, dp(10), 0);
        String name = context.getString(ServicePage.label(card));
        String preview = card.route == null ? name : context.getString(R.string.service_grid_quick, name);
        TextView title = label(preview, 16, true);
        title.setPadding(dp(5), dp(13), dp(5), dp(13));
        title.setMinHeight(dp(48));
        if (movable) {
            title.setFocusable(true);
            title.setContentDescription(context.getString(R.string.service_grid_move, name));
            title.setOnClickListener(v -> moveByButton(holder));
        }
        line.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        if (!added || movable) {
            TextView toggle = label(context.getString(added
                    ? R.string.service_grid_minus : R.string.service_grid_plus), 24, false);
            toggle.setGravity(Gravity.CENTER);
            toggle.setFocusable(true);
            toggle.setContentDescription(context.getString(added
                    ? R.string.service_grid_remove : R.string.card_add, name));
            toggle.setOnClickListener(v -> {
                int position = holder.getAdapterPosition();
                if (position == RecyclerView.NO_POSITION) return;
                boolean changed = added ? grid.remove(position - FIRST_CARD) : grid.add(card);
                if (changed) {
                    save.run();
                    rows.notifyDataSetChanged();
                }
            });
            line.addView(toggle, dp(48), dp(48));
        }
        return line;
    }

    private void moveByButton(Holder holder) {
        int from = holder.getAdapterPosition() - FIRST_CARD;
        if (!grid.editable(from)) return;
        List<String> names = new ArrayList<>();
        List<Integer> targets = new ArrayList<>();
        for (int to : new int[]{from - 1, from + 1}) {
            if (!grid.editable(to)) continue;
            names.add(getContext().getString(to < from ? R.string.card_up : R.string.card_down));
            targets.add(to);
        }
        if (names.isEmpty()) return;
        moveDialog = new AlertDialog.Builder(getContext())
                .setTitle(ServicePage.label(grid.added().get(from)))
                .setItems(names.toArray(new String[0]), (d, index) -> {
                    if (grid.swap(from, targets.get(index))) {
                        save.run();
                        rows.notifyDataSetChanged();
                    }
                }).show();
    }

    private final class Drag extends ItemTouchHelper.Callback {
        @Override public int getMovementFlags(RecyclerView view, RecyclerView.ViewHolder row) {
            return makeMovementFlags(grid.editable(row.getAdapterPosition() - FIRST_CARD)
                    ? ItemTouchHelper.UP | ItemTouchHelper.DOWN : 0, 0);
        }

        @Override public boolean onMove(RecyclerView view, RecyclerView.ViewHolder row,
                RecyclerView.ViewHolder target) {
            int from = row.getAdapterPosition();
            int to = target.getAdapterPosition();
            if (!grid.swap(from - FIRST_CARD, to - FIRST_CARD)) return false;
            save.run();
            rows.notifyItemMoved(from, to);
            // A non-adjacent swap also moves the displaced item back, not a range rotation.
            if (Math.abs(from - to) > 1) {
                rows.notifyItemMoved(to + Integer.signum(from - to), from);
            }
            return true;
        }

        @Override public void onSwiped(RecyclerView.ViewHolder row, int direction) {}
    }
}
