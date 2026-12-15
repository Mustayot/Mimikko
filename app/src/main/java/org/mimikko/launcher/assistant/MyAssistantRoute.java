package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.CheckBox;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.ClassicWardrobeEntry;
import org.mimikko.launcher.companion.CompanionVoiceControls;

/** P9 My assistant reaches the M123 settings without a server or a second playback owner. */
final class MyAssistantRoute implements View.OnAttachStateChangeListener {
    private final Context context;
    private final View servicePage;
    private final ClassicWardrobeEntry wardrobe;
    private ClassicWardrobeEntry.Owner appearance;
    private AlertDialog menu;
    private AlertDialog settings;
    private CompanionVoiceControls voiceControls;
    private boolean disposed;

    MyAssistantRoute(Context context, View servicePage, ClassicWardrobeEntry wardrobe) {
        this.context = context;
        this.servicePage = servicePage;
        this.wardrobe = wardrobe;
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
        content.findViewById(R.id.my_assistant_outfit)
                .setOnClickListener(v -> openAppearance(prompt, v, ClassicWardrobeEntry.Row.OUTFIT));
        content.findViewById(R.id.my_assistant_color)
                .setOnClickListener(v -> openAppearance(prompt, v, ClassicWardrobeEntry.Row.COLOR));
        prompt.setOnDismissListener(v -> {
            if (menu == prompt) close();
        });
        prompt.show();
    }

    private void openAppearance(AlertDialog parent, View row, ClassicWardrobeEntry.Row choice) {
        ClassicWardrobeEntry.Owner owner = new ClassicWardrobeEntry.Owner() {
            @Override public View source() { return row; }

            @Override public boolean current() {
                return !disposed && menu == parent && parent.isShowing() && settings == null
                        && servicePage.isAttachedToWindow() && row.isAttachedToWindow();
            }

            @Override public boolean leaveForApply() {
                if (appearance != this || !current()) return false;
                close();
                return true;
            }
        };
        if (owner.current() && row.hasWindowFocus()
                && wardrobe.openAppearance(choice, owner)) {
            if (owner.current()) appearance = owner;
            else wardrobe.closeAppearance(owner);
        }
    }

    private void openSettings(AlertDialog parent) {
        if (menu != parent || !parent.isShowing() || settings != null
                || !servicePage.isAttachedToWindow()) return;
        closeAppearance();
        View content = LayoutInflater.from(context).inflate(R.layout.my_assistant_voice, null);
        CheckBox master = content.findViewById(R.id.my_assistant_voice_master);
        CheckBox touch = content.findViewById(R.id.my_assistant_touch_voice);
        AlertDialog prompt = new AlertDialog.Builder(context)
                .setTitle(R.string.my_assistant_settings).setView(content)
                .setNegativeButton(R.string.my_assistant_back, null).create();
        settings = prompt;
        voiceControls = new CompanionVoiceControls(CompanionVoiceControls.preferences(context),
                master, touch, () -> isCurrent(parent, prompt), () -> { });
        prompt.setOnDismissListener(v -> {
            if (settings == prompt) clearSettings();
        });
        prompt.show();
        voiceControls.attach();
    }

    private boolean isCurrent(AlertDialog parent, AlertDialog prompt) {
        return !disposed && menu == parent && parent.isShowing()
                && settings == prompt && prompt.isShowing()
                && servicePage.isAttachedToWindow();
    }

    private void clearSettings() {
        settings = null;
        if (voiceControls != null) voiceControls.detach();
        voiceControls = null;
    }

    private void closeAppearance() {
        ClassicWardrobeEntry.Owner previous = appearance;
        appearance = null;
        if (previous != null) wardrobe.closeAppearance(previous);
    }

    private void close() {
        AlertDialog child = settings, parent = menu;
        clearSettings();
        menu = null;
        closeAppearance();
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
