package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.widget.LinearLayout;
import android.widget.Button;
import android.widget.Switch;

/** M165's two independent preferences. Opening or canceling the chooser never writes. */
final class WorkspaceScrollSettings {
    private static final String EFFECT = "workspace.scroll.effect";
    private static final String COMPANION = "workspace.scroll.companion";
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

    static WorkspaceScrollSettings read(Context context) {
        SharedPreferences prefs = Utilities.getPrefs(context);
        return new WorkspaceScrollSettings(
                WorkspaceMotion.Effect.fromId(prefs.getInt(EFFECT, 0)),
                prefs.getBoolean(COMPANION, false));
    }

    static void bind(Context context, LinearLayout body) {
        Button effect = new Button(context);
        updateEffectLabel(context, effect, read(context));
        effect.setOnClickListener(v -> choose(context, effect));
        body.addView(effect);

        Switch companion = new Switch(context);
        companion.setText(R.string.scroll_companion);
        companion.setChecked(read(context).companion);
        companion.setOnCheckedChangeListener((view, enabled) -> Utilities.getPrefs(context).edit()
                .putBoolean(COMPANION, enabled).apply());
        body.addView(companion);
    }

    private static void updateEffectLabel(Context context, Button row, WorkspaceScrollSettings current) {
        row.setText(context.getString(R.string.scroll_effect_summary,
                context.getString(LABELS[current.effect.ordinal()])));
    }

    private static void choose(Context context, Button row) {
        int selected = read(context).effect.ordinal();
        String[] labels = new String[LABELS.length];
        for (int i = 0; i < labels.length; i++) labels[i] = context.getString(LABELS[i]);
        new AlertDialog.Builder(context)
                .setTitle(R.string.scroll_choose_effect)
                .setSingleChoiceItems(labels, selected, (dialog, index) -> {
                    if (index < 0 || index >= LABELS.length || index == selected) return;
                    Utilities.getPrefs(context).edit()
                            .putInt(EFFECT, WorkspaceMotion.Effect.values()[index].id).apply();
                    updateEffectLabel(context, row, read(context));
                    dialog.dismiss();
                })
                .setNegativeButton(android.R.string.cancel, null).show();
    }
}
