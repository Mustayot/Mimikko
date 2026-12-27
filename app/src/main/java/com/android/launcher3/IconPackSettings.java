package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ArrayAdapter;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.ref.WeakReference;

/** The mounted M150 icon-pack row owns its dialogs and any acknowledged local return. */
final class IconPackSettings {
    // IconCache is process-local. A retired successful transaction can refresh the latest
    // mounted reader, but it must never transfer its acknowledgement or navigation rights.
    private static WeakReference<IconPackSettings> currentReadout = new WeakReference<>(null);

    private static final class LabelRead {
        final String selection;

        LabelRead(String selection) { this.selection = selection; }
    }

    private static final class ApplyReceipt {
        boolean received;
    }

    private final Activity owner;
    private final Runnable returnToHome;
    private LinearLayout row;
    private TextView value;
    private CharSequence description;
    private boolean foreground;
    private long visit;
    private Object operation;
    private AlertDialog visible;
    private LabelRead labelRead;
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
            if (owns(stamp)) activateReadout();
        });
    }

    void resume() {
        foreground = true;
        activateReadout();
    }

    void pause() {
        foreground = false;
        retire();
    }

    void retire() {
        visit++;
        operation = null;
        labelRead = null;
        AlertDialog outgoing = visible;
        visible = null;
        if (outgoing != null) outgoing.dismiss();
    }

    private void activateReadout() {
        if (!owns(visit)) return;
        currentReadout = new WeakReference<>(this);
        refresh();
    }

    private void refresh() {
        if (owns(visit)) refresh(LauncherAppState.getInstance(owner).getIconCache(), visit, true);
    }

    private void refresh(IconCache icons, long stamp, boolean retryIfStale) {
        String expected = icons.localIconPackSelection();
        if (expected.isEmpty()) {
            labelRead = null;
            renderValue(owner.getString(R.string.launcher_icon_pack_default));
            return;
        }
        if (labelRead != null && expected.equals(labelRead.selection)) return;
        LabelRead read = new LabelRead(expected);
        labelRead = read;
        renderValue(null);
        if (!icons.loadLocalIconPackChoices(packs -> {
            if (labelRead != read || !owns(stamp)) return;
            labelRead = null;
            if (!expected.equals(icons.localIconPackSelection())) {
                if (retryIfStale) refresh(icons, stamp, false);
                return;
            }
            for (LocalIconPack.Choice pack : packs) {
                if (expected.equals(pack.packageName)) {
                    renderValue(pack.label);
                    return;
                }
            }
            renderValue(owner.getString(R.string.launcher_icon_pack_missing));
        }) && labelRead == read) labelRead = null;
    }

    private static void refreshMountedReadout(IconCache icons) {
        IconPackSettings current = currentReadout.get();
        if (current == null || !current.owns(current.visit)) return;
        if (LauncherAppState.getInstance(current.owner).getIconCache() == icons) {
            current.refresh(icons, current.visit, true);
        }
    }

    void choose() {
        if (!ready() || !LayoutPreference.ownsFocus(row)) return;
        currentReadout = new WeakReference<>(this);
        IconCache icons = LauncherAppState.getInstance(owner).getIconCache();
        long stamp = visit;
        Object request = new Object();
        operation = request;
        if (!icons.loadLocalIconPackChoices(packs -> {
            if (!finish(stamp, request) || !LayoutPreference.ownsFocus(row)) return;
            String expected = icons.localIconPackSelection();
            String[] packages = new String[packs.size() + 1];
            CharSequence[] labels = new CharSequence[packages.length];
            packages[0] = "";
            labels[0] = owner.getString(R.string.launcher_icon_pack_default);
            int checked = expected.isEmpty() ? 0 : -1;
            for (int i = 0; i < packs.size(); i++) {
                LocalIconPack.Choice pack = packs.get(i);
                packages[i + 1] = pack.packageName;
                labels[i + 1] = pack.label;
                if (expected.equals(pack.packageName)) checked = i + 1;
            }
            renderValue(checked < 0 ? owner.getString(R.string.launcher_icon_pack_missing) : labels[checked]);
            showPackPicker(icons, stamp, expected, packages, labels, checked);
        }) && finish(stamp, request)) {
            toast(R.string.launcher_icon_pack_unavailable);
        }
    }

    private void showPackPicker(IconCache icons, long stamp, String expected,
            String[] packages, CharSequence[] labels, int checked) {
        View panel = owner.getLayoutInflater().inflate(R.layout.launcher_choice_panel, null);
        TextView title = panel.findViewById(R.id.launcher_choice_title);
        if (android.os.Build.VERSION.SDK_INT >= 28) title.setAccessibilityHeading(true);
        title.setText(R.string.launcher_icon_pack_choose);
        ListView list = panel.findViewById(R.id.launcher_choice_items);
        list.setChoiceMode(ListView.CHOICE_MODE_SINGLE);
        list.setAdapter(new ArrayAdapter<>(owner, R.layout.launcher_choice_item, labels));
        if (checked >= 0) {
            list.setItemChecked(checked, true);
            list.setSelection(checked);
        }

        AlertDialog dialog = new AlertDialog.Builder(owner).setView(panel).create();
        visible = dialog;
        list.setOnItemClickListener((parent, item, which, id) -> {
            if (parent != list || !isCurrent(stamp, dialog)) return;
            if (!LayoutPreference.ownsFocus(list) || which < 0 || which >= packages.length) {
                // Android checks the row before dispatching the click. It has not been chosen.
                list.clearChoices();
                if (checked >= 0) list.setItemChecked(checked, true);
                list.invalidateViews();
                return;
            }
            if (!expected.equals(icons.localIconPackSelection())) {
                closePackPicker(dialog);
                refresh();
            } else if (which != checked) {
                closePackPicker(dialog);
                if (owns(stamp)) apply(icons, stamp, expected, packages[which], labels[which]);
            }
        });
        View cancel = panel.findViewById(R.id.launcher_choice_cancel);
        cancel.setOnClickListener(button -> {
            if (button == cancel && isCurrent(stamp, dialog) && LayoutPreference.ownsFocus(button)) {
                closePackPicker(dialog);
            }
        });
        dialog.setCanceledOnTouchOutside(false);
        dialog.setOnDismissListener(dismissed -> {
            if (visible == dialog) visible = null;
        });
        try {
            dialog.show();
            Window window = dialog.getWindow();
            if (window != null) {
                window.setBackgroundDrawableResource(android.R.color.transparent);
                int width = owner.getResources().getDisplayMetrics().widthPixels;
                window.setLayout(Math.min(dp(293), Math.max(1, width - dp(32))),
                        ViewGroup.LayoutParams.WRAP_CONTENT);
            }
        } catch (RuntimeException unavailable) {
            if (visible == dialog) closePackPicker(dialog);
            if (owns(stamp) && LayoutPreference.ownsFocus(row)) toast(R.string.launcher_icon_pack_unavailable);
        }
    }

    private void closePackPicker(AlertDialog dialog) {
        visible = null;
        dialog.dismiss();
    }

    private void apply(IconCache icons, long stamp, String expected, String picked, CharSequence label) {
        ApplyReceipt request = new ApplyReceipt();
        operation = request;
        if (!icons.chooseLocalIconPack(expected, picked, outcome -> {
            if (request.received) return;
            request.received = true;
            boolean ownsReceipt = finish(stamp, request) && currentReadout.get() == this;
            if (outcome == IconPackSession.Result.APPLIED) {
                if (ownsReceipt && picked.equals(icons.localIconPackSelection())) {
                    labelRead = null;
                    renderValue(label);
                    toast(R.string.launcher_icon_pack_applied);
                    returnToHome.run();
                } else {
                    refreshMountedReadout(icons);
                    if (ownsReceipt) toast(R.string.launcher_icon_pack_unavailable);
                }
            } else if (ownsReceipt && outcome != IconPackSession.Result.UNCHANGED) {
                refresh();
                toast(R.string.launcher_icon_pack_unavailable);
            }
        }) && finish(stamp, request)) {
            toast(R.string.launcher_icon_pack_unavailable);
        }
    }

    void confirmClear() {
        if (!ready()) return;
        currentReadout = new WeakReference<>(this);
        long stamp = visit;
        AlertDialog confirmation = new AlertDialog.Builder(owner)
                .setTitle(R.string.launcher_icon_cache_clear)
                .setMessage(R.string.launcher_icon_cache_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null).create();
        visible = confirmation;
        try {
            confirmation.show();
            confirmation.getButton(AlertDialog.BUTTON_NEGATIVE).setOnClickListener(view -> {
                if (!ownsClearChoice(stamp, confirmation, view)) return;
                // Do not leave this question live until a queued platform dismissal.
                visible = null;
                confirmation.dismiss();
            });
            confirmation.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> {
                if (!ownsClearChoice(stamp, confirmation, view)) return;
                visible = null;
                confirmation.dismiss();
                clearCache(stamp);
            });
        } catch (RuntimeException unavailable) {
            if (visible != confirmation) return;
            visible = null;
            confirmation.dismiss();
            if (owns(stamp)) toast(R.string.launcher_icon_cache_failed);
        }
    }

    private boolean ownsClearChoice(long stamp, AlertDialog confirmation, View button) {
        return isCurrent(stamp, confirmation) && button.isEnabled() && button.isAttachedToWindow()
                && button.isShown() && button.hasWindowFocus();
    }

    private void clearCache(long stamp) {
        if (!owns(stamp)) return;
        ProgressBar indicator = new ProgressBar(owner);
        indicator.setIndeterminate(true);
        AlertDialog progress = new AlertDialog.Builder(owner)
                .setMessage(R.string.launcher_icon_cache_clearing)
                .setView(indicator).setCancelable(false).create();
        Object request = new Object();
        operation = request;
        visible = progress;
        try {
            progress.show();
            IconCache icons = LauncherAppState.getInstance(owner).getIconCache();
            if (!icons.clearLocalIconPackCache(cleared -> finishClear(stamp, request, progress, cleared))) {
                finishClear(stamp, request, progress, false);
            }
        } catch (RuntimeException unavailable) {
            finishClear(stamp, request, progress, false);
        }
    }

    private void finishClear(long stamp, Object request, AlertDialog progress, boolean cleared) {
        if (visible != progress || !finish(stamp, request)) return;
        visible = null;
        progress.dismiss();
        if (currentReadout.get() != this) return;
        toast(cleared ? R.string.launcher_icon_cache_cleared : R.string.launcher_icon_cache_failed);
        if (cleared) returnToHome.run();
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
