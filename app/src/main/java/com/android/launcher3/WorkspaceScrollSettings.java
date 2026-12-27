package com.android.launcher3;

import android.app.Activity;
import android.content.Context;
import com.android.launcher3.DesktopSnapshot.Options;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

/** M165's two independent preferences. Opening or canceling the chooser never writes. */
final class WorkspaceScrollSettings {
    private static final int[] LABELS = {
        R.string.scroll_classic, R.string.scroll_bounce, R.string.scroll_fade, R.string.scroll_wheel,
        R.string.scroll_cube, R.string.scroll_stack, R.string.scroll_rotate
    };

    final WorkspaceMotion.Effect effect;
    final boolean companion;

    private WorkspaceScrollSettings(WorkspaceMotion.Effect effect, boolean companion) {
        this.effect = effect;
        this.companion = companion;
    }

    static int effectLabel(int id) {
        return LABELS[WorkspaceMotion.Effect.fromId(id).ordinal()];
    }

    static WorkspaceScrollSettings read(Context context) {
        Options values = DesktopStore.visual(context, Options.EFFECT | Options.COMPANION_SCROLL);
        return new WorkspaceScrollSettings(WorkspaceMotion.Effect.fromId(values.value(Options.EFFECT, 0)),
                values.value(Options.COMPANION_SCROLL, 0) == 1);
    }

    static void bind(Activity owner, LinearLayout body, LayoutPreference.PanelVisit visit) {
        View effect = row(owner, body, R.string.scroll_effect_title,
                R.string.scroll_effect_description, R.drawable.scroll_effect_icon);
        TextView value = effect.findViewById(R.id.scroll_value);
        value.setVisibility(View.VISIBLE);
        effect.findViewById(R.id.scroll_next).setVisibility(View.VISIBLE);
        String[] choices = new String[LABELS.length];
        for (int i = 0; i < LABELS.length; i++) choices[i] = owner.getString(LABELS[i]);
        LayoutPreference.bindChoice(owner, effect, R.string.scroll_choose_effect, choices,
                () -> read(owner).effect.ordinal(),
                index -> DesktopStore.setOptions(owner,
                        Options.EMPTY.with(Options.EFFECT, WorkspaceMotion.Effect.values()[index].id)),
                () -> {
                    value.setText(choices[read(owner).effect.ordinal()]);
                    LayoutPreference.describe(effect, owner.getString(R.string.scroll_effect_title),
                            owner.getString(R.string.scroll_effect_description), value.getText());
                }, visit);

        View companion = row(owner, body, R.string.scroll_companion,
                R.string.scroll_companion_description, R.drawable.scroll_companion_icon);
        Switch mark = companion.findViewById(R.id.scroll_switch);
        mark.setVisibility(View.VISIBLE);
        Runnable refreshCompanion = () -> mark.setChecked(read(owner).companion);
        refreshCompanion.run();
        visit.onReturn(refreshCompanion);
        LayoutPreference.describe(companion, owner.getString(R.string.scroll_companion),
                owner.getString(R.string.scroll_companion_description));
        companion.setAccessibilityDelegate(new View.AccessibilityDelegate() {
            @Override public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(view, info);
                info.setClassName(Switch.class.getName());
                info.setCheckable(true);
                info.setChecked(mark.isChecked());
            }
        });
        // L3 axk toggles the row. The trailing widget is a read-only reflection, not a second writer.
        companion.setOnClickListener(view -> {
            if (!visit.isResumed() || owner.isFinishing() || owner.isDestroyed()
                    || view != companion || !LayoutPreference.ownsFocus(companion)) return;
            boolean stored = read(owner).companion;
            if (stored != mark.isChecked()) {
                mark.setChecked(stored);
                return; // The click was on a stale displayed value, not the current setting.
            }
            LayoutPreference.saveAndRefresh(owner, () -> DesktopStore.setOptions(owner,
                    Options.EMPTY.with(Options.COMPANION_SCROLL, stored ? 0 : 1)), refreshCompanion);
        });
    }

    private static View row(Activity owner, LinearLayout body, int title, int description, int art) {
        View row = owner.getLayoutInflater().inflate(R.layout.scroll_setting_row, body, false);
        TextView label = row.findViewById(R.id.scroll_label);
        TextView detail = row.findViewById(R.id.scroll_description);
        label.setText(title);
        detail.setText(description);
        if (owner.getResources().getBoolean(R.bool.launcher_settings_original_art)) {
            ImageView icon = row.findViewById(R.id.scroll_icon);
            icon.setImageResource(art);
            icon.setVisibility(View.VISIBLE);
        }
        body.addView(row);
        return row;
    }
}
