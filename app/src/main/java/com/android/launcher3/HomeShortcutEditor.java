package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.List;

import com.android.launcher3.HomeShortcutPool.ReorderOffer;
import com.android.launcher3.ShortcutProjection.Item;

/** Compact, keyboard- and screen-reader-operable form for the original completed edits. */
final class HomeShortcutEditor {
    private final Context context;
    private final HomeShortcutPool pool;
    private final Runnable changed;
    private final LinearLayout contents;
    private final ShortcutDragGrid grid;
    private final TextView dragHint;
    private final LinearLayout actions;
    private final LinearLayout footer;
    private Item<AppInfo> selected;
    private List<Item<AppInfo>> visible;
    private AlertDialog picker;
    private boolean closed;

    static AlertDialog open(Context context, HomeShortcutPool pool, Runnable changed) {
        return new HomeShortcutEditor(context, pool, changed).show();
    }

    private HomeShortcutEditor(Context context, HomeShortcutPool pool, Runnable changed) {
        this.context = context;
        this.pool = pool;
        this.changed = changed;
        contents = new LinearLayout(context);
        contents.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(16 * context.getResources().getDisplayMetrics().density);
        contents.setPadding(pad, pad, pad, pad);
        dragHint = new TextView(context);
        dragHint.setText(R.string.shortcut_pool_drag_hint);
        contents.addView(dragHint);
        grid = new ShortcutDragGrid(context, pool, this::select, this::settle);
        contents.addView(grid, new LinearLayout.LayoutParams(-1, -2));
        actions = new LinearLayout(context);
        actions.setOrientation(LinearLayout.VERTICAL);
        contents.addView(actions);
        footer = new LinearLayout(context);
        footer.setOrientation(LinearLayout.VERTICAL);
        contents.addView(footer);
    }

    private AlertDialog show() {
        ScrollView scroll = new ScrollView(context);
        scroll.addView(contents);
        render();
        AlertDialog dialog = new AlertDialog(context) {
            @Override public boolean dispatchTouchEvent(MotionEvent event) {
                grid.onEditorTouch(event);
                try {
                    return super.dispatchTouchEvent(event);
                } finally {
                    int action = event.getActionMasked();
                    if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                        grid.endEditorTouch();
                    }
                }
            }
        };
        dialog.setTitle(context.getText(R.string.shortcut_pool_edit));
        dialog.setView(scroll);
        dialog.setButton(AlertDialog.BUTTON_POSITIVE, context.getText(android.R.string.ok),
                (DialogInterface.OnClickListener) null);
        dialog.setOnDismissListener(d -> {
            closed = true;
            grid.close();
            if (picker != null) picker.dismiss();
        });
        dialog.show();
        return dialog;
    }

    private void render() {
        if (closed) return;
        ReorderOffer offer = pool.offerReorder();
        visible = offer.shown;
        int index = selectedIndex();
        selected = index >= 0 ? visible.get(index) : (visible.isEmpty() ? null : visible.get(0));
        int visibility = visible.isEmpty() ? View.GONE : View.VISIBLE;
        grid.setVisibility(visibility);
        dragHint.setVisibility(visibility);
        grid.show(offer, selected);
        renderActions();
        footer.removeAllViews();
        if (visible.isEmpty()) {
            TextView hint = new TextView(context);
            hint.setText(R.string.shortcut_pool_empty);
            footer.addView(hint);
        }
        addButton(footer, R.string.shortcut_pool_add, null, !pool.choices().isEmpty(), this::choose);
        HomeShortcutPool.ReleasePlan unavailable = pool.unavailable();
        if (unavailable.count() != 0) {
            TextView status = new TextView(context);
            status.setText(context.getString(R.string.shortcut_pool_unavailable_count, unavailable.count()));
            footer.addView(status);
            addButton(footer, R.string.shortcut_pool_release, null, true, () -> confirmRelease(unavailable));
        }
    }

    private int selectedIndex() {
        if (selected == null) return -1;
        for (int i = 0; i < visible.size(); i++) {
            if (HomeShortcutPool.sameSlot(visible.get(i), selected)) return i;
        }
        return -1;
    }

    private void select(Item<AppInfo> item) {
        if (closed) return;
        selected = item;
        grid.select(item);
        renderActions();
    }

    private void renderActions() {
        actions.removeAllViews();
        int index = selectedIndex();
        if (index < 0) return;
        Item<AppInfo> item = visible.get(index);
        Button replace = new Button(context);
        replace.setText(context.getString(R.string.shortcut_pool_replace_slot, pool.description(item)));
        replace.setOnClickListener(v -> chooseReplacement(item));
        actions.addView(replace, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        addButton(row, R.string.shortcut_pool_up, item, index > 0,
                () -> edited(pool.move(item, -1)));
        addButton(row, R.string.shortcut_pool_down, item, index + 1 < visible.size(),
                () -> edited(pool.move(item, 1)));
        addButton(row, R.string.shortcut_pool_remove, item, true,
                () -> edited(pool.remove(item)));
        actions.addView(row);
    }

    private void settle(ReorderOffer offer, List<Item<AppInfo>> proposed) {
        if (closed) return;
        if (proposed != null) {
            if (pool.reorder(offer, proposed)) changed.run();
            else Toast.makeText(context, R.string.shortcut_pool_reorder_changed, Toast.LENGTH_SHORT).show();
        }
        // The helper can call this during its layout/settling pass. Rebind outside that pass.
        grid.post(this::render);
    }

    private void confirmRelease(HomeShortcutPool.ReleasePlan unavailable) {
        picker = new AlertDialog.Builder(context).setTitle(R.string.shortcut_pool_release)
                .setMessage(R.string.shortcut_pool_release_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok,
                        (dialog, which) -> edited(pool.releaseUnavailable(unavailable))).show();
    }

    private void addButton(LinearLayout parent, int text, Item<AppInfo> target,
            boolean enabled, Runnable action) {
        Button button = new Button(context);
        button.setText(text);
        button.setEnabled(enabled);
        if (target != null) {
            button.setContentDescription(context.getString(R.string.shortcut_pool_action,
                    context.getText(text), pool.description(target)));
        }
        button.setOnClickListener(v -> action.run());
        boolean fullWidth = parent == footer;
        parent.addView(button, new LinearLayout.LayoutParams(
                fullWidth ? -1 : 0, -2, fullWidth ? 0 : 1));
    }

    private void choose() {
        HomeShortcutPool.Picker offered = pool.picker();
        List<Item<AppInfo>> options = offered.options;
        if (options.isEmpty()) return;
        CharSequence[] names = new CharSequence[options.size()];
        for (int i = 0; i < options.size(); i++) {
            names[i] = pool.choiceLabel(options.get(i), offered.shown);
        }
        picker = new AlertDialog.Builder(context).setTitle(R.string.shortcut_pool_add)
                .setItems(names, (dialog, index) -> {
                    if (index < 0 || index >= options.size()) return;
                    HomeShortcutPool.Change change = pool.choose(offered, options.get(index));
                    if (change == HomeShortcutPool.Change.FULL || change == HomeShortcutPool.Change.STALE) {
                        Toast.makeText(context, change == HomeShortcutPool.Change.FULL
                                ? R.string.shortcut_pool_full : R.string.shortcut_pool_changed,
                                Toast.LENGTH_SHORT).show();
                    }
                    edited(change == HomeShortcutPool.Change.SAVED);
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void chooseReplacement(Item<AppInfo> item) {
        List<Item<AppInfo>> options = pool.replacements(item);
        if (options.isEmpty()) {
            Toast.makeText(context, R.string.shortcut_pool_no_replacement, Toast.LENGTH_SHORT).show();
            return;
        }
        CharSequence[] names = new CharSequence[options.size()];
        for (int i = 0; i < options.size(); i++) names[i] = pool.targetLabel(options.get(i));
        picker = new AlertDialog.Builder(context)
                .setTitle(context.getString(R.string.shortcut_pool_replace_slot, pool.description(item)))
                .setItems(names, (dialog, index) -> {
                    if (index >= 0 && index < options.size()) edited(pool.replace(item, options.get(index)));
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void edited(boolean saved) {
        if (saved) changed.run();
        render();
    }
}
