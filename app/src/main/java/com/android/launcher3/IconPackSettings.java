package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.text.TextUtils;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

/** The mounted M150 icon-pack row owns its dialogs and any acknowledged local return. */
final class IconPackSettings {
    private final Activity owner;
    private final Runnable returnToHome;
    private LinearLayout row;
    private TextView value;
    private CharSequence description;
    private boolean foreground;
    private long visit;
    private Object operation;
    private AlertDialog visible;
    private final View.OnAttachStateChangeListener mount = new View.OnAttachStateChangeListener() {
        @Override public void onViewAttachedToWindow(View view) {
            if (view == row && foreground) refreshAfterAttach();
        }

        @Override public void onViewDetachedFromWindow(View view) {
            if (view == row) retire();
        }
    };

    IconPackSettings(Activity owner, Runnable returnToHome) {
        this.owner = owner;
        this.returnToHome = returnToHome;
    }

    void bind(LinearLayout next) {
        if (row == next) return;
        retire();
        if (row != null) row.removeOnAttachStateChangeListener(mount);
        row = next;
        row.addOnAttachStateChangeListener(mount);
        description = next.getContentDescription();
        value = new TextView(owner);
        value.setTextColor(0xff536d8a);
        value.setTextSize(13);
        value.setMaxLines(2);
        value.setEllipsize(TextUtils.TruncateAt.END);
        value.setMaxWidth(dp(124));
        value.setVisibility(View.GONE);
        value.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-2, -2);
        params.setMarginStart(dp(8));
        row.addView(value, params);
        if (foreground) refreshAfterAttach();
    }

    private void refreshAfterAttach() {
        long stamp = visit;
        row.post(() -> {
            if (owns(stamp)) refresh();
        });
    }

    void resume() {
        foreground = true;
        refresh();
    }

    void pause() {
        foreground = false;
        retire();
    }

    void retire() {
        visit++;
        operation = null;
        AlertDialog outgoing = visible;
        visible = null;
        if (outgoing != null) outgoing.dismiss();
    }

    private void refresh() {
        long stamp = visit;
        if (!owns(stamp)) return;
        IconCache icons = LauncherAppState.getInstance(owner).getIconCache();
        String expected = icons.localIconPackSelection();
        if (expected.isEmpty()) {
            renderValue(owner.getString(R.string.launcher_icon_pack_default));
            return;
        }
        renderValue(null);
        icons.loadLocalIconPackChoices(packs -> {
            if (!owns(stamp) || !expected.equals(icons.localIconPackSelection())) return;
            for (LocalIconPack.Choice pack : packs) {
                if (expected.equals(pack.packageName)) {
                    renderValue(pack.label);
                    return;
                }
            }
            renderValue(owner.getString(R.string.launcher_icon_pack_missing));
        });
    }

    void choose() {
        if (!ready()) return;
        IconCache icons = LauncherAppState.getInstance(owner).getIconCache();
        long stamp = visit;
        Object request = new Object();
        operation = request;
        if (!icons.loadLocalIconPackChoices(packs -> {
            if (!finish(stamp, request)) return;
            String expected = icons.localIconPackSelection();
            CharSequence[] choices = new CharSequence[packs.size() + 1];
            choices[0] = owner.getString(R.string.launcher_icon_pack_default);
            int checked = expected.isEmpty() ? 0 : -1;
            for (int i = 0; i < packs.size(); i++) {
                LocalIconPack.Choice pack = packs.get(i);
                choices[i + 1] = pack.label;
                if (expected.equals(pack.packageName)) checked = i + 1;
            }
            int current = checked;
            renderValue(current < 0 ? owner.getString(R.string.launcher_icon_pack_missing) : choices[current]);
            visible = new AlertDialog.Builder(owner)
                    .setTitle(current >= 0 ? R.string.launcher_icon_pack : R.string.launcher_icon_pack_missing)
                    .setSingleChoiceItems(choices, checked, (dialog, which) -> {
                        if (!isCurrent(stamp, dialog) || which < 0 || which >= choices.length
                                || which == current) return;
                        dialog.dismiss();
                        String picked = which == 0 ? "" : packs.get(which - 1).packageName;
                        apply(icons, stamp, expected, picked, choices[which]);
                    })
                    .setNegativeButton(android.R.string.cancel, null)
                    .show();
        }) && finish(stamp, request)) {
            toast(R.string.launcher_icon_pack_unavailable);
        }
    }

    private void apply(IconCache icons, long stamp, String expected, String picked, CharSequence label) {
        Object request = new Object();
        operation = request;
        if (!icons.chooseLocalIconPack(expected, picked, outcome -> {
            if (!finish(stamp, request)) return;
            if (outcome == IconPackSession.Result.APPLIED && picked.equals(icons.localIconPackSelection())) {
                renderValue(label);
                toast(R.string.launcher_icon_pack_applied);
                returnToHome.run();
            } else if (outcome != IconPackSession.Result.UNCHANGED) {
                refresh();
                toast(R.string.launcher_icon_pack_unavailable);
            }
        }) && finish(stamp, request)) {
            toast(R.string.launcher_icon_pack_unavailable);
        }
    }

    void confirmClear() {
        if (!ready()) return;
        long stamp = visit;
        visible = new AlertDialog.Builder(owner)
                .setTitle(R.string.launcher_icon_cache_clear)
                .setMessage(R.string.launcher_icon_cache_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> {
                    if (!isCurrent(stamp, dialog)) return;
                    dialog.dismiss();
                    IconCache icons = LauncherAppState.getInstance(owner).getIconCache();
                    Object request = new Object();
                    operation = request;
                    if (!icons.clearLocalIconPackCache(cleared -> {
                        if (finish(stamp, request)) {
                            toast(cleared ? R.string.launcher_icon_cache_cleared : R.string.launcher_icon_cache_failed);
                        }
                    }) && finish(stamp, request)) {
                        toast(R.string.launcher_icon_cache_failed);
                    }
                }).show();
    }

    private void renderValue(CharSequence label) {
        value.setVisibility(label == null ? View.GONE : View.VISIBLE);
        value.setText(label);
        row.setContentDescription(label == null ? description : description + "\n" + label);
    }

    private boolean owns(long stamp) {
        return visit == stamp && foreground && row != null && row.isAttachedToWindow()
                && row.isShown() && !owner.isFinishing() && !owner.isDestroyed();
    }

    private boolean ready() {
        return owns(visit) && operation == null && (visible == null || !visible.isShowing());
    }

    private boolean isCurrent(long stamp, DialogInterface dialog) {
        return owns(stamp) && operation == null && visible != null && visible == dialog && visible.isShowing();
    }

    private boolean finish(long stamp, Object request) {
        if (operation != request) return false;
        operation = null;
        return owns(stamp);
    }

    private int dp(int n) {
        return Math.round(n * owner.getResources().getDisplayMetrics().density);
    }

    private void toast(int text) { Toast.makeText(owner, text, Toast.LENGTH_SHORT).show(); }
}
