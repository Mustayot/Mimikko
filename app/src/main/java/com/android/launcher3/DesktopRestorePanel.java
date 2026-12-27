package com.android.launcher3;

import android.app.Activity;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

import java.text.DateFormat;
import java.util.Date;
import java.util.function.Consumer;

/** Native M160 connected to one validated snapshot and its explicitly confirmed Home write. */
final class DesktopRestorePanel {
    private final Activity owner;
    final LinearLayout content;
    final DesktopRestoreRead read = new DesktopRestoreRead();
    final DesktopRestoreSession state = new DesktopRestoreSession();
    private final Consumer<DesktopRestoreSession.Plan> review;
    private final Consumer<DesktopRestoreSession.Plan> apply;
    private final Runnable leave;
    private final String title;
    private final Long modifiedMillis;
    private int renderEpoch;

    DesktopRestorePanel(Activity owner, String title, Long modifiedMillis,
            Consumer<DesktopRestoreSession.Plan> review, Consumer<DesktopRestoreSession.Plan> apply,
            Runnable leave) {
        this.owner = owner;
        this.title = title;
        this.modifiedMillis = modifiedMillis;
        this.review = review;
        this.apply = apply;
        this.leave = leave;
        content = new LinearLayout(owner);
        content.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(16 * owner.getResources().getDisplayMetrics().density);
        content.setPadding(pad, pad, pad, pad);
        render();
    }

    void back() {
        DesktopRestoreSession.Back next = state.back();
        if (next == DesktopRestoreSession.Back.LEAVE) leave.run();
        else if (next == DesktopRestoreSession.Back.OPTIONS) render();
    }

    void render() {
        int shown = ++renderEpoch;
        content.removeAllViews();
        switch (state.step()) {
            case LOADING:
                busy(R.string.snapshot_restore_loading);
                action(android.R.string.cancel, this::back);
                break;
            case UNREADABLE:
                status(R.string.snapshot_restore_unreadable);
                action(android.R.string.ok, this::back);
                break;
            case OPTIONS:
                metadata();
                if (state.retry()) status(R.string.snapshot_restore_again);
                text(owner.getText(R.string.snapshot_restore_scope));
                CheckBox home = category(R.string.snapshot_home, DesktopSnapshot.HOME);
                CheckBox settings = category(R.string.snapshot_settings, DesktopSnapshot.SETTINGS);
                CheckBox wallpaper = category(R.string.snapshot_wallpaper, DesktopSnapshot.WALLPAPER);
                category(R.string.snapshot_notes, 0);
                Button next = action(R.string.snapshot_restore_review, () -> {
                    DesktopRestoreSession.Plan plan = state.review();
                    if (plan == null) return;
                    render();
                    review.accept(plan);
                });
                next.setEnabled(state.selected() != 0);
                home.setOnCheckedChangeListener((v, checked) -> {
                    if (owns(v, shown) && state.select(DesktopSnapshot.HOME, checked)) {
                        next.setEnabled(state.selected() != 0);
                    }
                });
                settings.setOnCheckedChangeListener((v, checked) -> {
                    if (owns(v, shown) && state.select(DesktopSnapshot.SETTINGS, checked)) {
                        next.setEnabled(state.selected() != 0);
                    }
                });
                wallpaper.setOnCheckedChangeListener((v, checked) -> {
                    if (owns(v, shown) && state.select(DesktopSnapshot.WALLPAPER, checked)) {
                        next.setEnabled(state.selected() != 0);
                    }
                });
                action(android.R.string.cancel, this::back);
                break;
            case CHECKING:
                metadata();
                busy(R.string.snapshot_restore_checking);
                action(R.string.snapshot_restore_back, this::back);
                break;
            case REVIEW:
                metadata();
                review(state.plan());
                action(R.string.snapshot_restore_back, this::back);
                if (state.plan().sections() != 0) {
                    action(R.string.snapshot_device_restore, () -> {
                        DesktopRestoreSession.Plan plan = state.authorize();
                        if (plan == null) return;
                        render();
                        apply.accept(plan);
                    });
                }
                break;
            case APPLYING:
                metadata();
                busy(R.string.snapshot_restore_writing);
                break;
            case PARTIAL:
                metadata();
                status(R.string.snapshot_restore_partial);
                if ((state.plan().committedSections() & DesktopSnapshot.HOME) != 0) text(owner.getText(R.string.snapshot_home));
                if ((state.plan().committedSections() & DesktopSnapshot.SETTINGS) != 0) text(owner.getText(R.string.snapshot_settings));
                action(android.R.string.ok, this::back);
                break;
            case COMPLETE:
                metadata();
                status(R.string.snapshot_restore_complete);
                if ((state.plan().sections() & DesktopSnapshot.HOME) != 0) {
                    text(owner.getText(R.string.snapshot_home));
                }
                if ((state.plan().sections() & DesktopSnapshot.SETTINGS) != 0) {
                    text(owner.getText(R.string.snapshot_settings));
                }
                if ((state.plan().sections() & DesktopSnapshot.WALLPAPER) != 0) {
                    text(owner.getText(R.string.snapshot_wallpaper));
                }
                if (state.plan().needsWidgets()) text(owner.getText(R.string.widget_rebind));
                action(android.R.string.ok, this::back);
                break;
        }
    }

    private void metadata() {
        text(owner.getString(R.string.snapshot_restore_source,
                title == null ? owner.getText(R.string.snapshot_restore_document) : title));
        if (modifiedMillis != null) {
            text(owner.getString(R.string.snapshot_restore_date,
                    DateFormat.getDateTimeInstance().format(new Date(modifiedMillis))));
        }
    }

    private void review(DesktopRestoreSession.Plan plan) {
        DesktopSnapshot desired = plan.desired;
        if (desired.includes(DesktopSnapshot.WALLPAPER)) {
            text(owner.getText(R.string.snapshot_wallpaper_replace));
            if (plan.desktop == null) return;
            if ((plan.sections() & DesktopSnapshot.BOTH) != 0) text(owner.getText(R.string.snapshot_restore_mixed));
        }
        if ((plan.sections() & DesktopSnapshot.BOTH) != 0) text(owner.getText(R.string.snapshot_confirm));
        if (desired.includes(DesktopSnapshot.HOME)) {
            text((plan.sections() & DesktopSnapshot.HOME) == 0
                    ? owner.getText(R.string.snapshot_nomatch)
                    : owner.getString(R.string.desktop_preview, plan.prior().count(desired),
                            desired.spots.size()));
            if (plan.needsWidgets()) text(owner.getText(R.string.widget_rebind));
        }
        if ((plan.sections() & DesktopSnapshot.SETTINGS) != 0) {
            text(owner.getText(R.string.snapshot_replace));
            for (int i = 0; i < DesktopTools.SNAPSHOT_SETTING_LABELS.length; i++) {
                text(((desired.flags & (1 << i)) == 0 ? "○ " : "● ")
                        + owner.getString(DesktopTools.SNAPSHOT_SETTING_LABELS[i]));
            }
            DesktopSnapshot.Options options = desired.options;
            int icon = options.value(DesktopSnapshot.Options.ICON, -1);
            int label = options.value(DesktopSnapshot.Options.LABEL, -1);
            int columns = options.value(DesktopSnapshot.Options.COLUMNS, -1);
            int effect = options.value(DesktopSnapshot.Options.EFFECT, -1);
            if (icon >= 0) text(owner.getString(R.string.desktop_sizing_summary,
                    owner.getText(R.string.desktop_sizing_icon), icon));
            if (label >= 0) text(owner.getString(R.string.desktop_sizing_summary,
                    owner.getText(R.string.desktop_sizing_labels), label));
            if (columns >= 0) text(owner.getString(R.string.snapshot_drawer_columns, columns));
            if (effect >= 0) text(owner.getString(R.string.snapshot_scroll_effect,
                    owner.getText(WorkspaceScrollSettings.effectLabel(effect))));
            option(options, DesktopSnapshot.Options.COMPANION_SCROLL, R.string.scroll_companion);
            option(options, DesktopSnapshot.Options.WALLPAPER_SCROLL, R.string.desktop_wallpaper_scroll);
            option(options, DesktopSnapshot.Options.LIGHT_WALLPAPER, R.string.desktop_wallpaper_adapt);
        }
    }

    private void option(DesktopSnapshot.Options options, int bit, int label) {
        int value = options.value(bit, -1);
        if (value >= 0) text((value == 0 ? "○ " : "● ") + owner.getText(label));
    }

    private CheckBox category(int label, int section) {
        CheckBox option = new CheckBox(owner);
        option.setText(label);
        option.setEnabled(section != 0 && (state.available() & section) != 0);
        option.setChecked(section != 0 && (state.selected() & section) != 0);
        content.addView(option);
        return option;
    }

    private TextView text(CharSequence label) {
        TextView view = new TextView(owner);
        view.setText(label);
        content.addView(view);
        return view;
    }

    private void busy(int label) {
        ProgressBar progress = new ProgressBar(owner);
        progress.setIndeterminate(true);
        content.addView(progress);
        status(label);
    }

    private void status(int label) {
        TextView view = text(owner.getText(label));
        view.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
    }

    private Button action(int label, Runnable run) {
        Button button = new Button(owner);
        int shown = renderEpoch;
        button.setText(label);
        button.setOnClickListener(v -> { if (owns(v, shown)) run.run(); });
        content.addView(button);
        return button;
    }

    private boolean owns(View view, int shown) {
        return shown == renderEpoch && view.isAttachedToWindow() && view.isShown()
                && view.hasWindowFocus() && !owner.isFinishing() && !owner.isDestroyed();
    }
}
