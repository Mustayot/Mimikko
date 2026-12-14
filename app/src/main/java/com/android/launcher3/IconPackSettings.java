package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.widget.Toast;

/** Native M150 local choice and deliberate derived-cache reset. */
final class IconPackSettings {
    private final Activity owner;
    private AlertDialog visible;
    private boolean working;

    IconPackSettings(Activity owner) {
        this.owner = owner;
    }

    void choose() {
        if (!ready()) return;
        IconCache icons = LauncherAppState.getInstance(owner).getIconCache();
        working = true;
        if (!icons.loadLocalIconPackChoices(packs -> {
            working = false;
            if (!ready()) return;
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
            visible = new AlertDialog.Builder(owner)
                    .setTitle(current >= 0 ? R.string.launcher_icon_pack : R.string.launcher_icon_pack_missing)
                    .setSingleChoiceItems(choices, checked, (dialog, which) -> {
                        if (!isCurrent(dialog) || which < 0 || which >= choices.length) return;
                        dialog.dismiss();
                        if (which == current) return;
                        String picked = which == 0 ? "" : packs.get(which - 1).packageName;
                        working = true;
                        if (!icons.chooseLocalIconPack(expected, picked, outcome -> {
                            working = false;
                            if (outcome == IconPackSession.Result.STALE
                                    || outcome == IconPackSession.Result.REJECTED) {
                                toast(R.string.launcher_icon_pack_unavailable);
                            }
                        })) {
                            working = false;
                            toast(R.string.launcher_icon_pack_unavailable);
                        }
                    })
                    .setNegativeButton(android.R.string.cancel, null)
                    .show();
        })) {
            working = false;
            toast(R.string.launcher_icon_pack_unavailable);
        }
    }

    void confirmClear() {
        if (!ready()) return;
        visible = new AlertDialog.Builder(owner)
                .setTitle(R.string.launcher_icon_cache_clear)
                .setMessage(R.string.launcher_icon_cache_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> {
                    if (!isCurrent(dialog)) return;
                    dialog.dismiss();
                    IconCache icons = LauncherAppState.getInstance(owner).getIconCache();
                    working = true;
                    if (!icons.clearLocalIconPackCache(cleared -> {
                        working = false;
                        toast(cleared ? R.string.launcher_icon_cache_cleared
                                : R.string.launcher_icon_cache_failed);
                    })) {
                        working = false;
                        toast(R.string.launcher_icon_cache_failed);
                    }
                }).show();
    }

    private boolean alive() {
        return !owner.isFinishing() && !owner.isDestroyed();
    }

    private boolean ready() {
        return alive() && !working && (visible == null || !visible.isShowing());
    }

    private boolean isCurrent(DialogInterface dialog) {
        return alive() && !working && visible != null && visible == dialog && visible.isShowing();
    }

    private void toast(int text) {
        if (alive()) Toast.makeText(owner, text, Toast.LENGTH_SHORT).show();
    }
}
