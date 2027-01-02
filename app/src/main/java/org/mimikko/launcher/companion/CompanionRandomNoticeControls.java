package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.widget.CompoundButton;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;
import com.android.launcher3.PrivatePageSkin;

import java.util.function.BooleanSupplier;

/** M126 is one child of the current M123 settings window, not an activity or a renderer owner. */
public final class CompanionRandomNoticeControls implements SharedPreferences.OnSharedPreferenceChangeListener {
    private static final int[] IDS = {R.id.random_notice_enabled, R.id.random_notice_identity,
            R.id.random_notice_official, R.id.random_notice_cute, R.id.random_notice_birthday,
            R.id.random_notice_daily};
    // ServantNoticeSettingActivity ordering. Zero is the master, never a category mask.
    private static final int[] FLAGS = {0, 1, 2, 8, 16, 32};

    private static final class Visit {
        final AlertDialog dialog;
        final CompoundButton[] switches = new CompoundButton[IDS.length];
        final View unreadable;
        final ScrollView viewport;
        ViewTreeObserver scrollTree;
        ViewTreeObserver.OnPreDrawListener restoreScroll;
        int pendingScroll;
        PrivatePageSkin skin;
        boolean rendering;

        Visit(AlertDialog dialog, View content) {
            this.dialog = dialog;
            unreadable = content.findViewById(R.id.random_notice_unreadable);
            viewport = content.findViewById(R.id.my_assistant_reminder_body);
            for (int i = 0; i < IDS.length; i++) switches[i] = content.findViewById(IDS[i]);
        }

        void closeSkin() {
            if (skin != null) skin.close();
            skin = null;
        }

        void clearScroll() {
            if (scrollTree != null) {
                ViewTreeObserver current = scrollTree.isAlive() ? scrollTree : viewport.getViewTreeObserver();
                if (current.isAlive()) current.removeOnPreDrawListener(restoreScroll);
            }
            scrollTree = null;
            restoreScroll = null;
            pendingScroll = 0;
        }
    }

    private final Context context;
    private final SharedPreferences settings;
    private final View entry;
    private final BooleanSupplier owner;
    private final BooleanSupplier mayOpen;
    private Visit visit;
    private boolean attached;

    public CompanionRandomNoticeControls(Context context, SharedPreferences settings, View entry,
            BooleanSupplier owner, BooleanSupplier mayOpen) {
        this.context = context;
        this.settings = settings;
        this.entry = entry;
        this.owner = owner;
        this.mayOpen = mayOpen;
    }

    public void attach() {
        if (attached) return;
        attached = true;
        entry.setEnabled(true);
        entry.setOnClickListener(this::open);
        settings.registerOnSharedPreferenceChangeListener(this);
        refresh();
    }

    public boolean hasOpenDialog() { return visit != null && visit.dialog.isShowing(); }

    /** Reopen the same local child after its fresh Settings owner gains focus. */
    public boolean reopenForReturn(int offset) { return open(entry, offset); }

    public int scrollForReturn() {
        Visit active = visit;
        if (active == null || !owns(active) || active.viewport == null) return 0;
        return active.pendingScroll > 0 ? active.pendingScroll : active.viewport.getScrollY();
    }

    public void close() {
        if (!attached) return;
        attached = false;
        Visit previous = visit;
        visit = null;
        settings.unregisterOnSharedPreferenceChangeListener(this);
        entry.setOnClickListener(null);
        entry.setEnabled(false);
        if (previous != null) {
            previous.closeSkin();
            previous.clearScroll();
            previous.dialog.dismiss();
        }
    }

    private boolean current() {
        return attached && owner.getAsBoolean() && entry.isAttachedToWindow();
    }

    private boolean open(View source) { return open(source, 0); }

    private boolean open(View source, int offset) {
        if (!current() || visit != null || source != entry || !source.hasWindowFocus()
                || !mayOpen.getAsBoolean()) return false;
        AlertDialog.Builder page = new AlertDialog.Builder(context, R.style.ClassicAssistantPage);
        View content = LayoutInflater.from(page.getContext()).inflate(R.layout.my_assistant_reminder_screen, null);
        AlertDialog dialog = page.setView(content).create();
        content.<TextView>findViewById(R.id.assistant_page_title).setText(R.string.my_assistant_random_notice_title);
        Visit next = new Visit(dialog, content);
        for (int i = 0; i < FLAGS.length; i++) {
            final int flag = FLAGS[i];
            next.switches[i].setOnCheckedChangeListener((button, checked) -> change(next, button, flag, checked));
        }
        content.findViewById(R.id.my_assistant_screen_back).setOnClickListener(v -> {
            if (owns(next) && v.isAttachedToWindow() && v.hasWindowFocus()) dialog.dismiss();
        });
        visit = next;
        dialog.setOnDismissListener(ignored -> {
            next.closeSkin();
            next.clearScroll();
            if (visit == next) visit = null;
        });
        dialog.show();
        Window window = dialog.getWindow();
        if (owns(next)) {
            next.skin = PrivatePageSkin.assistantPage(context, window, content, R.id.assistant_child_toolbar);
            if (next.skin != null) next.skin.resume();
        }
        if (window != null) window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        refresh();
        if (!owns(next)) return false;
        restoreScroll(next, offset);
        return true;
    }

    private void restoreScroll(Visit expected, int offset) {
        ScrollView viewport = expected.viewport;
        if (viewport == null || offset <= 0) return;
        expected.pendingScroll = offset;
        expected.scrollTree = viewport.getViewTreeObserver();
        expected.restoreScroll = () -> {
            if (expected.pendingScroll <= 0 || !owns(expected) || !viewport.isAttachedToWindow()) return true;
            expected.clearScroll();
            viewport.scrollTo(0, offset); // The laid-out viewport clamps to its current range.
            return true;
        };
        expected.scrollTree.addOnPreDrawListener(expected.restoreScroll);
    }

    private boolean owns(Visit expected) {
        return current() && visit == expected && expected.dialog.isShowing();
    }

    private void change(Visit expected, CompoundButton button, int flag, boolean requested) {
        if (expected.rendering || !owns(expected)) return;
        try {
            if (button.isEnabled() && button.isAttachedToWindow() && button.hasWindowFocus()) {
                boolean enabled = CompanionRandomNotices.enabled(settings);
                int flags = CompanionRandomNotices.flags(settings);
                if (flag == 0 && enabled != requested) {
                    settings.edit().putBoolean(CompanionRandomNotices.ENABLED, requested).apply();
                } else if (flag != 0 && enabled) {
                    int changed = requested ? flags | flag : flags & ~flag;
                    if (changed != flags) settings.edit().putInt(CompanionRandomNotices.FLAGS, changed).apply();
                }
            }
        } catch (ClassCastException invalid) {
            // Preserve improperly typed stored records; never treat them as an editable default.
        }
        refresh();
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences preferences, String key) {
        if (preferences == settings) refresh();
    }

    private void refresh() {
        if (!current()) return;
        Visit shown = visit;
        if (shown == null || !owns(shown)) return;
        boolean enabled = false, available = true;
        int flags = 0;
        try {
            enabled = CompanionRandomNotices.enabled(settings);
            flags = CompanionRandomNotices.flags(settings);
        } catch (ClassCastException invalid) {
            available = false;
            enabled = false;
        }
        shown.rendering = true;
        try {
            shown.unreadable.setVisibility(available ? View.GONE : View.VISIBLE);
            for (int i = 0; i < IDS.length; i++) {
                shown.switches[i].setChecked(i == 0 ? enabled : (flags & FLAGS[i]) != 0);
                shown.switches[i].setEnabled(available && (i == 0 || enabled));
            }
        } finally {
            shown.rendering = false;
        }
    }
}
