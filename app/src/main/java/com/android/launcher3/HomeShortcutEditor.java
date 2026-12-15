package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.HomeShortcutPool.ReorderOffer;
import com.android.launcher3.ShortcutProjection.Item;

import java.util.List;
import java.util.function.Function;

/** New P6 editor (L3 mode 2), with a separately owned mode-3 preview. */
final class HomeShortcutEditor {
    private final Context context;
    private final HomeShortcutPool pool;
    private final Runnable changed;
    private final Function<Runnable, AlertDialog> configure;
    private final LinearLayout contents;
    private final ShortcutDragGrid grid;
    private final TextView dragHint;
    private final LinearLayout actions;
    private final LinearLayout footer;
    private Item<AppInfo> selected;
    private List<Item<AppInfo>> visible;
    private AlertDialog panel;
    private AlertDialog picker;
    private ShortcutPickerBack pickerBack;
    private AlertDialog settings;
    private ShortcutDraft<AppInfo> draft;
    private boolean closed;

    static AlertDialog open(Context context, HomeShortcutPool pool, Runnable changed,
            Function<Runnable, AlertDialog> configure) {
        return new HomeShortcutEditor(context, pool, changed, configure).show();
    }

    private HomeShortcutEditor(Context context, HomeShortcutPool pool, Runnable changed,
            Function<Runnable, AlertDialog> configure) {
        this.context = context;
        this.pool = pool;
        this.changed = changed;
        this.configure = configure;
        contents = column();
        int pad = dp(16);
        contents.setPadding(pad, pad, pad, pad);
        dragHint = new TextView(context);
        dragHint.setText(R.string.shortcut_pool_drag_hint);
        contents.addView(dragHint);
        grid = new ShortcutDragGrid(context, pool, this::select, this::settle);
        contents.addView(grid, new LinearLayout.LayoutParams(-1, -2));
        actions = column();
        contents.addView(actions);
        footer = column();
        contents.addView(footer);
    }

    private LinearLayout column() {
        LinearLayout column = new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        return column;
    }

    private int dp(int n) {
        return Math.round(n * context.getResources().getDisplayMetrics().density);
    }

    private AlertDialog show() {
        ScrollView scroll = new ScrollView(context);
        scroll.addView(contents);
        render();
        panel = new AlertDialog(context) {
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

            @Override protected void onStop() {
                closeChildren();
                super.onStop();
            }
        };
        panel.setTitle(context.getText(R.string.shortcut_pool_edit));
        panel.setView(scroll);
        panel.setButton(AlertDialog.BUTTON_POSITIVE, context.getText(android.R.string.ok),
                (DialogInterface.OnClickListener) null);
        panel.setButton(AlertDialog.BUTTON_NEUTRAL, context.getText(R.string.home_menu_settings_title),
                (DialogInterface.OnClickListener) null);
        panel.show();
        panel.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(view -> openSettings());
        return panel;
    }

    private void closeChildren() {
        if (closed) return;
        closed = true;
        grid.close();
        if (draft != null) draft.cancel();
        draft = null;
        retirePickerBack();
        AlertDialog previous = picker;
        picker = null;
        if (previous != null) previous.dismiss();
        previous = settings;
        settings = null;
        if (previous != null) previous.dismiss();
    }

    private boolean active() {
        return !closed && panel != null && panel.isShowing() && picker == null && settings == null;
    }

    private void openSettings() {
        if (!active()) return;
        grid.endEditorTouch();
        settings = configure.apply(() -> {
            settings = null;
            if (closed) return;
            if (new HomeMenuPreferences(Utilities.getPrefs(context)).version() != HomeMenuVersion.SHORTCUT) {
                panel.dismiss();
            } else {
                render();
            }
        });
    }

    private void render() {
        if (closed) return;
        ReorderOffer offer = pool.offerReorder();
        visible = offer.shown;
        int index = selectedIndex();
        selected = index >= 0 ? visible.get(index) : (visible.isEmpty() ? null : visible.get(0));
        boolean add = pool.draft(null) != null;
        grid.setVisibility(visible.isEmpty() && !add ? View.GONE : View.VISIBLE);
        dragHint.setVisibility(visible.isEmpty() ? View.GONE : View.VISIBLE);
        grid.show(offer, selected, add ? () -> openDraft(null) : null);
        renderActions();
        footer.removeAllViews();
        if (visible.isEmpty()) {
            TextView hint = new TextView(context);
            hint.setText(R.string.shortcut_pool_empty);
            footer.addView(hint);
        }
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
        if (!active()) return;
        selected = item;
        grid.select(item);
        renderActions();
        openDraft(item);
    }

    private void renderActions() {
        actions.removeAllViews();
        int index = selectedIndex();
        if (index < 0) return;
        Item<AppInfo> item = visible.get(index);
        Button replace = new Button(context);
        replace.setText(context.getString(R.string.shortcut_pool_replace_slot, pool.description(item)));
        replace.setOnClickListener(v -> openDraft(item));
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
        if (proposed != null && active()) {
            if (pool.reorder(offer, proposed)) changed.run();
            else Toast.makeText(context, R.string.shortcut_pool_reorder_changed, Toast.LENGTH_SHORT).show();
        }
        // The helper can call this during its layout/settling pass. Rebind outside that pass.
        grid.post(this::render);
    }

    private void confirmRelease(HomeShortcutPool.ReleasePlan unavailable) {
        if (!active()) return;
        AlertDialog dialog = new AlertDialog.Builder(context).setTitle(R.string.shortcut_pool_release)
                .setMessage(R.string.shortcut_pool_release_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (owned, which) -> {
                    if (!closed && owned == picker) edited(pool.releaseUnavailable(unavailable));
                }).create();
        showPicker(dialog);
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
        button.setOnClickListener(v -> { if (active()) action.run(); });
        boolean fullWidth = parent == footer;
        parent.addView(button, new LinearLayout.LayoutParams(
                fullWidth ? -1 : 0, -2, fullWidth ? 0 : 1));
    }

    private void openDraft(Item<AppInfo> item) {
        if (!active()) return;
        ShortcutDraft<AppInfo> offered = pool.draft(item);
        if (offered == null || offered.options.size() <= (item == null ? 0 : 1)) {
            Toast.makeText(context, item == null ? R.string.desktop_new_menu_no_choices
                    : R.string.shortcut_pool_no_replacement, Toast.LENGTH_SHORT).show();
            return;
        }
        grid.endEditorTouch();
        draft = offered;
        LinearLayout head = column();
        head.setPadding(dp(24), dp(8), dp(24), dp(8));
        TextView preview = new TextView(context);
        head.addView(preview);
        TextView hint = new TextView(context);
        hint.setText(R.string.desktop_new_menu_preview_hint);
        head.addView(hint);
        updatePreview(preview, offered);
        CharSequence[] names = new CharSequence[offered.options.size()];
        int checked = -1;
        for (int i = 0; i < names.length; i++) {
            Item<AppInfo> choice = offered.options.get(i);
            if (choice == offered.original) {
                checked = i;
                names[i] = context.getString(R.string.desktop_new_menu_keep, pool.description(choice));
            } else {
                names[i] = pool.targetLabel(choice);
            }
        }
        AlertDialog dialog = new AlertDialog.Builder(context)
                .setTitle(item == null ? context.getText(R.string.shortcut_pool_add)
                        : context.getString(R.string.shortcut_pool_replace_slot, pool.description(item)))
                .setView(head)
                .setSingleChoiceItems(names, checked, (owner, index) -> {
                    if (!closed && owner == picker && draft == offered
                            && offered.stage(offered.options.get(index))) updatePreview(preview, offered);
                })
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (owner, which) -> finishDraft(owner, offered))
                .create();
        // L3 commits on the real Back action. Generic cancel and owner dismissal only discard.
        dialog.setCanceledOnTouchOutside(false);
        showPicker(dialog, () -> finishDraft(dialog, offered));
    }

    private void showPicker(AlertDialog owner) {
        showPicker(owner, null);
    }

    private void showPicker(AlertDialog owner, Runnable confirmedBack) {
        picker = owner;
        owner.setOnDismissListener(dialog -> {
            if (picker != owner) return;
            retirePickerBack();
            picker = null;
            if (draft != null) draft.cancel();
            draft = null;
            if (!closed) render();
        });
        owner.show();
        if (confirmedBack != null) pickerBack = ShortcutPickerBack.attach(owner, confirmedBack);
    }

    private void retirePickerBack() {
        ShortcutPickerBack handler = pickerBack;
        pickerBack = null;
        if (handler != null) handler.close();
    }

    private void updatePreview(TextView preview, ShortcutDraft<AppInfo> offered) {
        Item<AppInfo> choice = offered.preview();
        preview.setText(choice == null ? context.getText(R.string.desktop_new_menu_preview_empty)
                : context.getString(R.string.desktop_new_menu_preview, pool.description(choice)));
        Drawable icon = choice == null ? null : pool.icon(choice);
        if (icon != null) icon.setBounds(0, 0, dp(32), dp(32));
        preview.setCompoundDrawablesRelative(icon, null, null, null);
        preview.setCompoundDrawablePadding(dp(8));
    }

    private void finishDraft(DialogInterface owner, ShortcutDraft<AppInfo> offered) {
        if (closed || owner != picker || draft != offered || !picker.isShowing()) return;
        draft = null;
        Item<AppInfo> result = offered.preview();
        ShortcutDraft.Result status = pool.finish(offered);
        if (status == ShortcutDraft.Result.SAVED) {
            selected = result;
            changed.run();
        } else if (status == ShortcutDraft.Result.STALE) {
            Toast.makeText(context, R.string.shortcut_pool_changed, Toast.LENGTH_SHORT).show();
        }
    }

    private void edited(boolean saved) {
        if (saved) changed.run();
        render();
    }
}
