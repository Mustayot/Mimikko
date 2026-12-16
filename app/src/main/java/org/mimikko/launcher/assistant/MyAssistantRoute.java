package org.mimikko.launcher.assistant;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.CheckBox;
import android.widget.TextView;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.ClassicWardrobeEntry;
import org.mimikko.launcher.companion.CompanionDisplayControls;
import org.mimikko.launcher.companion.CompanionRandomNotices;
import org.mimikko.launcher.companion.CompanionVoiceControls;

/** P9 My assistant reaches the M123 settings without a server or a second playback owner. */
public final class MyAssistantRoute implements View.OnAttachStateChangeListener {
    private final Context context;
    private final View servicePage;
    private final ClassicWardrobeEntry wardrobe;
    private ClassicWardrobeEntry.Owner appearance;
    private AlertDialog menu;
    private ViewTreeObserver menuTree;
    private ViewTreeObserver.OnWindowFocusChangeListener onReturn;
    private SettingsBinding settings;
    private boolean disposed;

    MyAssistantRoute(Context context, View servicePage, ClassicWardrobeEntry wardrobe) {
        this.context = context;
        this.servicePage = servicePage;
        this.wardrobe = wardrobe;
        servicePage.addOnAttachStateChangeListener(this);
    }

    /** The private floating page may edit local settings, but cannot own a Home wardrobe. */
    public static MyAssistantRoute forLocalProxy(Activity activity, View page) {
        return new MyAssistantRoute(activity, page, null);
    }

    public void open() {
        if (disposed || menu != null || !servicePage.isAttachedToWindow()) return;
        View content = LayoutInflater.from(context).inflate(R.layout.my_assistant, null);
        AlertDialog prompt = new AlertDialog.Builder(context).setTitle(R.string.service_grid_mine)
                .setView(content).setNegativeButton(R.string.my_assistant_done, null).create();
        menu = prompt;
        content.findViewById(R.id.my_assistant_settings)
                .setOnClickListener(v -> openSettings(prompt));
        if (wardrobe == null) {
            content.findViewById(R.id.my_assistant_role).setEnabled(false);
            content.findViewById(R.id.my_assistant_outfit).setEnabled(false);
            content.findViewById(R.id.my_assistant_color).setEnabled(false);
            content.findViewById(R.id.my_assistant_wardrobe_home).setVisibility(View.VISIBLE);
        }
        prompt.setOnDismissListener(v -> {
            if (menu == prompt) close();
        });
        if (wardrobe != null) {
            Runnable[] fields = {
                    field(prompt, content, R.id.my_assistant_role, ClassicWardrobeEntry.Row.ASSISTANT),
                    field(prompt, content, R.id.my_assistant_outfit, ClassicWardrobeEntry.Row.OUTFIT),
                    field(prompt, content, R.id.my_assistant_color, ClassicWardrobeEntry.Row.COLOR),
                    field(prompt, content, R.id.my_assistant_language, ClassicWardrobeEntry.Row.LANGUAGE),
                    field(prompt, content, R.id.my_assistant_level, ClassicWardrobeEntry.Row.LEVEL),
                    field(prompt, content, R.id.my_assistant_salutation, ClassicWardrobeEntry.Row.SALUTATION)
            };
            for (Runnable field : fields) field.run();
            onReturn = focused -> {
                if (focused && ownsParent(prompt)) {
                    for (Runnable field : fields) field.run();
                }
            };
        }
        prompt.show();
        if (onReturn != null && ownsParent(prompt)) {
            menuTree = content.getViewTreeObserver();
            menuTree.addOnWindowFocusChangeListener(onReturn);
        }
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

    private final class SettingsBinding {
        final AlertDialog parent;
        final AlertDialog dialog;
        final CompanionVoiceControls voice;
        final CompanionDisplayControls display;
        AlertDialog notices;
        CompanionRandomNotices choices;

        SettingsBinding(AlertDialog parent, AlertDialog dialog, View body) {
            this.parent = parent;
            this.dialog = dialog;
            SharedPreferences prefs = CompanionVoiceControls.preferences(context);
            CheckBox master = body.findViewById(R.id.my_assistant_voice_master);
            CheckBox touchVoice = body.findViewById(R.id.my_assistant_touch_voice);
            CheckBox show = body.findViewById(R.id.my_assistant_show_character);
            CheckBox touch = body.findViewById(R.id.my_assistant_touch_character);
            voice = CompanionVoiceControls.forAssistant(prefs, master,
                    body.findViewById(R.id.my_assistant_dressup_voice),
                    body.findViewById(R.id.my_assistant_shake_voice), touchVoice,
                    body.findViewById(R.id.my_assistant_battery_voice),
                    body.findViewById(R.id.my_assistant_network_voice), () -> isCurrent(this));
            display = new CompanionDisplayControls(prefs, show, touch, () -> isCurrent(this));
            display.bindPositionLock(body.findViewById(R.id.my_assistant_lock));
            body.findViewById(R.id.my_assistant_position_reset).setOnClickListener(v -> display.resetPosition());
            body.findViewById(R.id.my_assistant_notices).setOnClickListener(v -> openNotices(prefs));
        }

        private boolean ownsNotices(AlertDialog child) {
            return notices == child && child.isShowing() && isCurrent(this);
        }

        private void openNotices(SharedPreferences prefs) {
            if (!isCurrent(this) || notices != null) return;
            View body = LayoutInflater.from(context).inflate(R.layout.my_assistant_notices, null);
            AlertDialog child = new AlertDialog.Builder(context).setTitle(R.string.my_assistant_notices)
                    .setView(body).setNegativeButton(R.string.my_assistant_back, null).create();
            choices = new CompanionRandomNotices(prefs, body, () -> ownsNotices(child));
            notices = child;
            child.setOnDismissListener(v -> clearNotices(child));
            boolean mounted = false;
            try {
                child.show();
                if (!ownsNotices(child)) return;
                choices.attach();
                mounted = ownsNotices(child);
            } finally {
                if (!mounted) clearNotices(child);
            }
        }

        private void clearNotices(AlertDialog child) {
            if (child == null || notices != child) return;
            notices = null;
            choices.detach();
            choices = null;
            if (child.isShowing()) child.dismiss();
        }
    }

    private boolean ownsParent(AlertDialog parent) {
        return !disposed && menu == parent && parent.isShowing() && servicePage.isAttachedToWindow();
    }

    private void openSettings(AlertDialog parent) {
        if (!ownsParent(parent) || settings != null) return;
        View content = LayoutInflater.from(context).inflate(R.layout.my_assistant_voice, null);
        AlertDialog prompt = new AlertDialog.Builder(context)
                .setTitle(R.string.my_assistant_settings).setView(content)
                .setNegativeButton(R.string.my_assistant_back, null).create();
        SettingsBinding binding = new SettingsBinding(parent, prompt, content);
        settings = binding;
        prompt.setOnDismissListener(v -> clearSettings(binding));
        boolean mounted = false;
        try {
            // Revoke an apparel attempt only after reserving this exact settings owner.
            closeAppearance();
            if (settings != binding || !ownsParent(parent)) return;
            prompt.show();
            if (!isCurrent(binding)) return;
            binding.voice.attach();
            if (!isCurrent(binding)) return;
            binding.display.attach();
            mounted = isCurrent(binding);
        } finally {
            if (!mounted) {
                clearSettings(binding);
                prompt.dismiss();
            }
        }
    }

    private boolean isCurrent(SettingsBinding binding) {
        return settings == binding && ownsParent(binding.parent) && binding.dialog.isShowing();
    }

    private void clearSettings(SettingsBinding binding) {
        if (binding == null || settings != binding) return;
        settings = null;
        try {
            binding.clearNotices(binding.notices);
        } finally {
            try {
                binding.voice.detach();
            } finally {
                binding.display.detach();
            }
        }
    }

    private void closeAppearance() {
        ClassicWardrobeEntry.Owner previous = appearance;
        appearance = null;
        if (previous != null) wardrobe.closeAppearance(previous);
    }

    private void close() {
        SettingsBinding child = settings;
        AlertDialog parent = menu;
        menu = null;
        if (menuTree != null && menuTree.isAlive()) {
            menuTree.removeOnWindowFocusChangeListener(onReturn);
        }
        menuTree = null;
        onReturn = null;
        clearSettings(child);
        closeAppearance();
        if (child != null) child.dialog.dismiss();
        if (parent != null && parent.isShowing()) parent.dismiss();
    }

    @Override public void onViewAttachedToWindow(View view) { }

    @Override public void onViewDetachedFromWindow(View view) {
        close(); // The same service page can reattach, but never reopens its old dialogs.
    }

    public void dismiss() { close(); }

    public void dispose() {
        disposed = true;
        servicePage.removeOnAttachStateChangeListener(this);
        close();
    }
}
