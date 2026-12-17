package org.mimikko.launcher.assistant;

import android.app.AlertDialog;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.CheckBox;
import android.widget.TextView;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.ClassicReadiness;
import org.mimikko.launcher.companion.ClassicWardrobeEntry;
import org.mimikko.launcher.companion.CompanionVoiceControls;

/** P9 My assistant reaches the M123 settings without a server or a second playback owner. */
final class MyAssistantRoute implements View.OnAttachStateChangeListener {
    private final Context context;
    private final View servicePage;
    private final ClassicWardrobeEntry wardrobe;
    private ClassicWardrobeEntry.Owner appearance;
    private ViewTreeObserver menuTree;
    private ViewTreeObserver.OnWindowFocusChangeListener refreshRows;
    private AlertDialog menu;
    private AlertDialog settings;
    private CompanionVoiceControls voiceControls;
    private boolean disposed;

    MyAssistantRoute(Context context, View servicePage) {
        this(context, servicePage, null);
    }

    MyAssistantRoute(Context context, View servicePage, ClassicWardrobeEntry wardrobe) {
        this.context = context;
        this.wardrobe = wardrobe;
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
        if (wardrobe != null && ClassicReadiness.hasOriginalSource()) {
            Runnable[] fields = {
                    field(prompt, content, R.id.my_assistant_role, ClassicWardrobeEntry.Row.ASSISTANT),
                    field(prompt, content, R.id.my_assistant_outfit, ClassicWardrobeEntry.Row.OUTFIT),
                    field(prompt, content, R.id.my_assistant_color, ClassicWardrobeEntry.Row.COLOR),
                    field(prompt, content, R.id.my_assistant_language, ClassicWardrobeEntry.Row.LANGUAGE),
                    field(prompt, content, R.id.my_assistant_level, ClassicWardrobeEntry.Row.LEVEL),
                    field(prompt, content, R.id.my_assistant_salutation, ClassicWardrobeEntry.Row.SALUTATION)
            };
            refreshRows = focused -> {
                if (focused && ownsParent(prompt)) {
                    for (Runnable field : fields) field.run();
                }
            };
            for (Runnable field : fields) field.run();
        }
        prompt.show();
        if (refreshRows != null && ownsParent(prompt)) {
            menuTree = content.getViewTreeObserver();
            menuTree.addOnWindowFocusChangeListener(refreshRows);
        }
    }

    private boolean ownsParent(AlertDialog parent) {
        return !disposed && menu == parent && parent.isShowing() && servicePage.isAttachedToWindow();
    }

    // Capture the inflated, localized title once. Never append to a previous value on return.
    private Runnable field(AlertDialog parent, View content, int id, ClassicWardrobeEntry.Row row) {
        TextView view = content.findViewById(id);
        CharSequence title = view.getText();
        boolean voice = row == ClassicWardrobeEntry.Row.LANGUAGE || row == ClassicWardrobeEntry.Row.LEVEL
                || row == ClassicWardrobeEntry.Row.SALUTATION;
        return () -> {
            String value = wardrobe.currentLabel(row);
            boolean canOpen = !voice || wardrobe.hasVoiceChoices(row);
            if (value != null) {
                view.setAllCaps(false);
                view.setSingleLine(false);
            }
            view.setText(value == null ? title : title + "\n" + value);
            view.setVisibility(canOpen || value != null ? View.VISIBLE : View.GONE);
            view.setOnClickListener(canOpen ? v -> openAppearance(parent, v, row) : null);
            view.setEnabled(canOpen);
        };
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
        View content = LayoutInflater.from(context).inflate(R.layout.my_assistant_voice, null);
        CheckBox master = content.findViewById(R.id.my_assistant_voice_master);
        CheckBox dressUp = content.findViewById(R.id.my_assistant_dressup_voice);
        CheckBox shake = content.findViewById(R.id.my_assistant_shake_voice);
        CheckBox touch = content.findViewById(R.id.my_assistant_touch_voice);
        CheckBox battery = content.findViewById(R.id.my_assistant_battery_voice);
        AlertDialog prompt = new AlertDialog.Builder(context)
                .setTitle(R.string.my_assistant_settings).setView(content)
                .setNegativeButton(R.string.my_assistant_back, null).create();
        settings = prompt;
        closeAppearance();
        if (!ownsParent(parent) || settings != prompt) return;
        // Network cues still have no supported input on Home; do not expose an inert switch.
        voiceControls = CompanionVoiceControls.forAssistant(CompanionVoiceControls.preferences(context),
                master, dressUp, shake, touch, battery, null, () -> isCurrent(parent, prompt));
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
        menu = null;
        if (menuTree != null && menuTree.isAlive()) {
            menuTree.removeOnWindowFocusChangeListener(refreshRows);
        }
        menuTree = null;
        refreshRows = null;
        clearSettings();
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
