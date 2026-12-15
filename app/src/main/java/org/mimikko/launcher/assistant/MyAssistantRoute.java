package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.CheckBox;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.CompanionDisplayControls;
import org.mimikko.launcher.companion.CompanionVoiceControls;

import java.util.function.BooleanSupplier;

/** P9 My assistant reaches the M123 settings without a server or a second playback owner. */
final class MyAssistantRoute implements View.OnAttachStateChangeListener {
    private final Context context;
    private final View servicePage;
    private AlertDialog menu;
    private AlertDialog settings;
    private CompanionVoiceControls voiceControls;
    private CompanionDisplayControls displayControls;
    private boolean disposed;

    MyAssistantRoute(Context context, View servicePage) {
        this.context = context;
        this.servicePage = servicePage;
        servicePage.addOnAttachStateChangeListener(this);
    }

    void open() {
        if (disposed || menu != null || !servicePage.isAttachedToWindow()) return;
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
        View content = LayoutInflater.from(context).inflate(R.layout.my_assistant_voice, null);
        CheckBox master = content.findViewById(R.id.my_assistant_voice_master);
        CheckBox touchVoice = content.findViewById(R.id.my_assistant_touch_voice);
        CheckBox show = content.findViewById(R.id.companion_show_character);
        CheckBox allowTouch = content.findViewById(R.id.companion_touch_character);
        AlertDialog prompt = new AlertDialog.Builder(context)
                .setTitle(R.string.my_assistant_settings).setView(content)
                .setNegativeButton(R.string.my_assistant_back, null).create();
        settings = prompt;
        SharedPreferences preferences = CompanionVoiceControls.preferences(context);
        BooleanSupplier currentOwner = () -> isCurrent(parent, prompt);
        voiceControls = new CompanionVoiceControls(preferences, master, touchVoice, currentOwner, () -> { });
        displayControls = new CompanionDisplayControls(preferences, show, allowTouch, currentOwner);
        prompt.setOnDismissListener(v -> {
            if (settings == prompt) clearSettings();
        });
        prompt.show();
        if (isCurrent(parent, prompt)) {
            voiceControls.attach();
            displayControls.attach();
        }
    }

    private boolean isCurrent(AlertDialog parent, AlertDialog prompt) {
        return !disposed && menu == parent && parent.isShowing()
                && settings == prompt && prompt.isShowing()
                && servicePage.isAttachedToWindow();
    }

    private void clearSettings() {
        settings = null;
        if (voiceControls != null) voiceControls.detach();
        if (displayControls != null) displayControls.detach();
        voiceControls = null;
        displayControls = null;
    }

    private void close() {
        AlertDialog child = settings, parent = menu;
        clearSettings();
        menu = null;
        if (child != null) child.dismiss();
        if (parent != null && parent.isShowing()) parent.dismiss();
    }

    @Override public void onViewAttachedToWindow(View view) { }

    @Override public void onViewDetachedFromWindow(View view) {
        close(); // The same service page can reattach, but never reopens its old dialogs.
    }

    void dispose() {
        disposed = true;
        servicePage.removeOnAttachStateChangeListener(this);
        close();
    }
}
