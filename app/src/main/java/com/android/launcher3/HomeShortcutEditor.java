package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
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
    private final Runnable returned;
    private final FrameLayout container;
    private final ScrollView edit;
    private ShortcutChoiceGrid choices;
    private final Function<Runnable, AlertDialog> configure;
    private final LinearLayout contents;
    private final ShortcutDragGrid grid;
    private final ShortcutEditMotion editMotion;
    private final LinearLayout tipRow;
    private final HomeMenuPreferences prefs;
    private final LinearLayout actions;
    private final LinearLayout footer;
    private Item<AppInfo> selected;
    private List<Item<AppInfo>> visible;
    private final AlertDialog panel;
    private AlertDialog picker;
    private ShortcutPickerBack pickerBack;
    private AlertDialog settings;
    private ShortcutDraft<AppInfo> draft;
    private final ShortcutPoolTransition transition = new ShortcutPoolTransition();
    private boolean editorTouch, dropTransitionTouch;
    private boolean closed;

    HomeShortcutEditor(AlertDialog panel, FrameLayout container, HomeShortcutPool pool,
            Runnable returned, Function<Runnable, AlertDialog> configure) {
        this.panel = panel;
        this.container = container;
        this.context = panel.getContext();
        this.pool = pool;
        this.returned = returned;
        edit = new ScrollView(context);
        this.configure = configure;
        contents = column();
        int pad = dp(16);
        contents.setPadding(pad, pad, pad, pad);
        prefs = new HomeMenuPreferences(Utilities.getPrefs(context));
        grid = new ShortcutDragGrid(context, pool, this::select, this::settle,
                item -> { if (active()) edited(pool.remove(item)); });
        contents.addView(grid, new LinearLayout.LayoutParams(-1, -2));
        tipRow = new LinearLayout(context);
        tipRow.setGravity(android.view.Gravity.CENTER_VERTICAL);
        TextView tip = new TextView(context);
        tip.setText(R.string.shortcut_pool_drag_hint);
        tip.setTextSize(13);
        tipRow.addView(tip, new LinearLayout.LayoutParams(0, -2, 1));
        Button hideTip = new Button(context, null, android.R.attr.borderlessButtonStyle);
        hideTip.setText(R.string.shortcut_pool_hide_hint);
        hideTip.setMinHeight(dp(48));
        hideTip.setOnClickListener(this::dismissTip);
        tipRow.addView(hideTip, new LinearLayout.LayoutParams(-2, -2));
        contents.addView(tipRow);
        editMotion = new ShortcutEditMotion(grid, tipRow, this::canAnimateEdit);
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

    void show() {
        edit.addView(contents);
        container.addView(edit, new FrameLayout.LayoutParams(-1, -1));
        panel.setCanceledOnTouchOutside(false);
        showEdit();
    }

    private void showEdit() {
        backdropVisit++;
        retirePickerBack();
        if (choices != null) container.removeView(choices);
        choices = null;
        edit.setVisibility(View.VISIBLE);
        panel.setTitle(context.getText(R.string.shortcut_pool_edit));
        panel.getButton(AlertDialog.BUTTON_NEGATIVE).setVisibility(View.GONE);
        panel.getButton(AlertDialog.BUTTON_NEUTRAL).setVisibility(View.VISIBLE);
        panel.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(view -> openSettings());
        Button done = panel.getButton(AlertDialog.BUTTON_POSITIVE);
        done.setEnabled(true);
        panel.getButton(AlertDialog.BUTTON_NEGATIVE).setEnabled(true);
        done.setText(android.R.string.ok);
        done.setOnClickListener(v -> exitEdit());
        pickerBack = ShortcutPickerBack.attach(panel, this::exitEdit);
        render();
    }

    private int backdropVisit;

    /** Start a blank-surface tap against this exact edit or draft visit. */
    Runnable captureBackdrop() {
        if (closed || transition.running() || !panel.isShowing() || picker != null || settings != null) return null;
        ShortcutDraft<AppInfo> offered = draft;
        int visit = backdropVisit;
        return () -> {
            if (closed || transition.running() || visit != backdropVisit || draft != offered
                    || !panel.isShowing() || picker != null || settings != null) return;
            if (offered == null) exitEdit();
            else finishDraft(offered, true);
        };
    }

    private void exitEdit() {
        if (active()) returned.run();
    }

    boolean beforeTouch(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            editorTouch = true;
            editMotion.suspend();
            dropTransitionTouch = transition.running();
        } else if (transition.running()) {
            dropTransitionTouch = true;
        }
        if (dropTransitionTouch) {
            afterTouch(event);
            return true;
        }
        if (active()) grid.onEditorTouch(event);
        return false;
    }

    void afterTouch(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            editorTouch = dropTransitionTouch = false;
            if (!closed) grid.endEditorTouch();
        }
    }

    void close() {
        if (closed) return;
        closed = true;
        editMotion.close();
        transition.cancel();
        grid.close();
        container.removeView(edit);
        if (choices != null) container.removeView(choices);
        choices = null;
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
        return !closed && !transition.running() && panel.isShowing()
                && draft == null && picker == null && settings == null;
    }

    private boolean canAnimateEdit() {
        return !editorTouch && active();
    }

    private void openSettings() {
        if (!active()) return;
        editMotion.suspend();
        backdropVisit++;
        grid.endEditorTouch();
        settings = configure.apply(() -> {
            settings = null;
            if (closed) return;
            if (new HomeMenuPreferences(Utilities.getPrefs(context)).version() != HomeMenuVersion.SHORTCUT) {
                returned.run();
            } else {
                render();
            }
        });
    }

    private void render() {
        if (closed || draft != null) return;
        ReorderOffer offer = pool.offerReorder();
        visible = offer.shown;
        int index = selectedIndex();
        selected = index >= 0 ? visible.get(index) : (visible.isEmpty() ? null : visible.get(0));
        boolean add = offer.hasAdd(visible);
        grid.setVisibility(visible.isEmpty() && !add ? View.GONE : View.VISIBLE);
        tipRow.setVisibility(!visible.isEmpty() && prefs.needsTip(HomeMenuPreferences.Tip.ARRANGE)
                ? View.VISIBLE : View.GONE);
        grid.show(offer, selected, () -> openDraft(null));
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

    private void dismissTip(View source) {
        if (!active() || !source.isAttachedToWindow() || !source.isShown() || !source.hasWindowFocus()
                || !prefs.needsTip(HomeMenuPreferences.Tip.ARRANGE)) return;
        prefs.retireTip(HomeMenuPreferences.Tip.ARRANGE);
        tipRow.setVisibility(View.GONE);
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
            if (!pool.reorder(offer, proposed)) {
                Toast.makeText(context, R.string.shortcut_pool_reorder_changed, Toast.LENGTH_SHORT).show();
            }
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
        if (!active() || !windowFocused()) return;
        ShortcutDraft<AppInfo> offered = pool.draft(item);
        if (offered == null || offered.options.isEmpty()) {
            Toast.makeText(context, item == null ? R.string.desktop_new_menu_no_choices
                    : R.string.shortcut_pool_no_replacement, Toast.LENGTH_SHORT).show();
            return;
        }
        grid.endEditorTouch();
        backdropVisit++;
        draft = offered;
        editMotion.suspend();
        TextView preview = new TextView(context);
        preview.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        updatePreview(preview, offered);
        ShortcutChoiceGrid incoming = new ShortcutChoiceGrid(context, pool, offered, preview,
                () -> ownsDraft(offered), () -> updatePreview(preview, offered));
        choices = incoming;
        incoming.setVisibility(View.INVISIBLE);
        container.addView(incoming, new FrameLayout.LayoutParams(-1, -1));
        panel.setTitle(item == null ? context.getText(R.string.shortcut_pool_add)
                : context.getString(R.string.shortcut_pool_replace_slot, pool.description(item)));
        panel.getButton(AlertDialog.BUTTON_NEUTRAL).setVisibility(View.GONE);
        Button cancel = panel.getButton(AlertDialog.BUTTON_NEGATIVE);
        cancel.setVisibility(View.VISIBLE);
        cancel.setOnClickListener(v -> finishDraft(offered, false));
        panel.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> finishDraft(offered, true));
        retirePickerBack();
        pickerBack = ShortcutPickerBack.attach(panel, () -> ownsDraft(offered),
                () -> finishDraft(offered, true));
        blockTransitInput();
        transition.swap(edit, incoming, true, () -> {
            if (closed || draft != offered || choices != incoming) return;
            cancel.setEnabled(true);
            panel.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(true);
            if (ownsDraft(offered) && !incoming.isInTouchMode()) cancel.requestFocus();
        });
    }

    private boolean ownsDraft(ShortcutDraft<AppInfo> offered) {
        return !closed && !transition.running() && draft == offered && panel.isShowing()
                && choices != null && choices.isAttachedToWindow() && windowFocused();
    }

    private boolean windowFocused() {
        return panel.getWindow() != null && panel.getWindow().getDecorView().hasWindowFocus();
    }

    private void blockTransitInput() {
        if (editorTouch) dropTransitionTouch = true;
        container.cancelPendingInputEvents();
        panel.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
        panel.getButton(AlertDialog.BUTTON_NEGATIVE).setEnabled(false);
    }

    private void showPicker(AlertDialog owner) {
        backdropVisit++;
        picker = owner;
        editMotion.suspend();
        owner.setOnDismissListener(dialog -> {
            if (picker != owner) return;
            picker = null;
            render();
        });
        owner.show();
    }

    private void retirePickerBack() {
        ShortcutPickerBack handler = pickerBack;
        pickerBack = null;
        if (handler != null) handler.close();
    }

    private void updatePreview(TextView preview, ShortcutDraft<AppInfo> offered) {
        Item<AppInfo> choice = offered.preview();
        preview.setText(choice == null ? context.getText(R.string.desktop_new_menu_preview_empty)
                : context.getString(R.string.desktop_new_menu_preview, pool.targetLabel(choice)));
        Drawable icon = choice == null ? null : pool.icon(choice);
        if (icon != null) icon.setBounds(0, 0, dp(32), dp(32));
        preview.setCompoundDrawablesRelative(icon, null, null, null);
        preview.setCompoundDrawablePadding(dp(8));
    }

    private void finishDraft(ShortcutDraft<AppInfo> offered, boolean commit) {
        if (!ownsDraft(offered)) return;
        ShortcutChoiceGrid outgoing = choices;
        draft = null;
        backdropVisit++;
        if (commit) {
            Item<AppInfo> result = offered.preview();
            ShortcutDraft.Result status = pool.finish(offered);
            if (status == ShortcutDraft.Result.SAVED) selected = result;
            else if (status == ShortcutDraft.Result.STALE) {
                Toast.makeText(context, R.string.shortcut_pool_changed, Toast.LENGTH_SHORT).show();
            }
        } else {
            offered.cancel();
        }
        retirePickerBack();
        // Back is consumed while the old choice surface is retiring, not replayed in Edit.
        pickerBack = ShortcutPickerBack.attach(panel, () -> false, this::exitEdit);
        blockTransitInput();
        transition.swap(outgoing, edit, false, () -> {
            if (!closed && choices == outgoing) showEdit();
        });
    }

    private void edited(HomeShortcutPool.Removal result) {
        if (result == HomeShortcutPool.Removal.LAST) {
            Toast.makeText(context, R.string.shortcut_pool_min_item, Toast.LENGTH_SHORT).show();
            render();
        } else {
            edited(result == HomeShortcutPool.Removal.SAVED);
        }
    }

    private void edited(boolean saved) {
        if (!saved) Toast.makeText(context, R.string.shortcut_pool_changed, Toast.LENGTH_SHORT).show();
        render();
    }
}
