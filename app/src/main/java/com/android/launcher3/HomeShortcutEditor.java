package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.List;

import com.android.launcher3.ShortcutProjection.Item;

/** Compact, keyboard- and screen-reader-operable form for the original completed edits. */
final class HomeShortcutEditor {
    private final Context context;
    private final HomeShortcutPool pool;
    private final Runnable changed;
    private final LinearLayout contents;
    private AlertDialog picker;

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
    }

    private AlertDialog show() {
        ScrollView scroll = new ScrollView(context);
        scroll.addView(contents);
        render();
        AlertDialog dialog = new AlertDialog.Builder(context).setTitle(R.string.shortcut_pool_edit)
                .setView(scroll).setPositiveButton(android.R.string.ok, null).create();
        dialog.setOnDismissListener(d -> {
            if (picker != null) picker.dismiss();
        });
        dialog.show();
        return dialog;
    }

    private void render() {
        contents.removeAllViews();
        List<Item<AppInfo>> items = pool.pinned();
        for (int i = 0; i < items.size(); i++) {
            Item<AppInfo> item = items.get(i);
            Button replace = new Button(context);
            replace.setText(context.getString(R.string.shortcut_pool_replace_slot, pool.description(item)));
            replace.setOnClickListener(v -> chooseReplacement(item));
            contents.addView(replace);
            LinearLayout actions = new LinearLayout(context);
            actions.setOrientation(LinearLayout.HORIZONTAL);
            addButton(actions, R.string.shortcut_pool_up, item, i != 0,
                    () -> edited(pool.move(item, -1)));
            addButton(actions, R.string.shortcut_pool_down, item, i + 1 < items.size(),
                    () -> edited(pool.move(item, 1)));
            addButton(actions, R.string.shortcut_pool_remove, item, true,
                    () -> edited(pool.remove(item)));
            contents.addView(actions);
        }
        if (items.isEmpty()) {
            TextView hint = new TextView(context);
            hint.setText(R.string.shortcut_pool_empty);
            contents.addView(hint);
        }
        addButton(contents, R.string.shortcut_pool_add, null, !pool.choices().isEmpty(), this::choose);
        HomeShortcutPool.ReleasePlan unavailable = pool.unavailable();
        if (unavailable.count() != 0) {
            TextView status = new TextView(context);
            status.setText(context.getString(R.string.shortcut_pool_unavailable_count, unavailable.count()));
            contents.addView(status);
            addButton(contents, R.string.shortcut_pool_release, null, true, () -> confirmRelease(unavailable));
        }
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
        parent.addView(button, new LinearLayout.LayoutParams(
                parent == contents ? -1 : 0, -2, parent == contents ? 0 : 1));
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
