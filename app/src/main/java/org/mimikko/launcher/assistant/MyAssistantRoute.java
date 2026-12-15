package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.CheckBox;

import com.android.launcher3.R;

/** P9 My assistant reaches the M123 settings without a server or a second playback owner. */
final class MyAssistantRoute {
    private final Context context;
    private final View servicePage;
    private AlertDialog menu;
    private AlertDialog settings;

    MyAssistantRoute(Context context, View servicePage) {
        this.context = context;
        this.servicePage = servicePage;
    }

    void open() {
        if (menu != null || !servicePage.isAttachedToWindow()) return;
        View content = LayoutInflater.from(context).inflate(R.layout.my_assistant, null);
        AlertDialog prompt = new AlertDialog.Builder(context).setTitle(R.string.service_grid_mine)
                .setView(content).setNegativeButton(R.string.my_assistant_done, null).create();
        menu = prompt;
        content.findViewById(R.id.my_assistant_settings)
                .setOnClickListener(v -> openSettings(prompt));
        prompt.setOnDismissListener(v -> {
            if (menu == prompt) close();
        });
        prompt.show();
    }

    private void openSettings(AlertDialog parent) {
        if (menu != parent || !parent.isShowing() || settings != null
                || !servicePage.isAttachedToWindow()) return;
        CheckBox currentMaster = servicePage.findViewById(R.id.bird_mute);
        CheckBox currentTouch = servicePage.findViewById(R.id.bird_touch_voice);
        if (currentMaster == null || currentTouch == null) return;

        View content = LayoutInflater.from(context).inflate(R.layout.my_assistant_voice, null);
        CheckBox master = content.findViewById(R.id.my_assistant_voice_master);
        CheckBox touch = content.findViewById(R.id.my_assistant_touch_voice);
        Runnable refresh = () -> {
            master.setChecked(currentMaster.isChecked());
            touch.setChecked(currentTouch.isChecked());
            touch.setEnabled(currentMaster.isChecked() && currentTouch.isEnabled());
        };
        refresh.run();

        AlertDialog prompt = new AlertDialog.Builder(context)
                .setTitle(R.string.my_assistant_settings).setView(content)
                .setNegativeButton(R.string.my_assistant_back, null).create();
        settings = prompt;
        // Forward only physical/accessibility clicks, never refreshes. The active
        // Home controls own storage, immediate mute and the subordinate toggle.
        master.setOnClickListener(v -> {
            if (!isCurrent(parent, prompt)) return;
            if (currentMaster.isEnabled()) currentMaster.setChecked(master.isChecked());
            refresh.run();
        });
        touch.setOnClickListener(v -> {
            if (!isCurrent(parent, prompt)) return;
            if (currentMaster.isChecked() && currentTouch.isEnabled()) {
                currentTouch.setChecked(touch.isChecked());
            }
            refresh.run();
        });
        prompt.setOnDismissListener(v -> {
            if (settings == prompt) settings = null;
        });
        prompt.show();
    }

    private boolean isCurrent(AlertDialog parent, AlertDialog prompt) {
        return menu == parent && settings == prompt && prompt.isShowing()
                && servicePage.isAttachedToWindow();
    }

    void close() {
        AlertDialog child = settings, parent = menu;
        settings = null;
        menu = null;
        if (child != null) child.dismiss();
        if (parent != null && parent.isShowing()) parent.dismiss();
    }
}
