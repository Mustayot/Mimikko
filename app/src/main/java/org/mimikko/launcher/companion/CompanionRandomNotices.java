package org.mimikko.launcher.companion;

import android.content.SharedPreferences;
import android.view.View;
import android.widget.CheckBox;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;

/** M123 /servant/setting/random_notice. The switch gates, but never resets, the five flags. */
public final class CompanionRandomNotices implements SharedPreferences.OnSharedPreferenceChangeListener {
    private static final String ENABLED = "key_servant_random_notice";
    private static final String FLAGS = "key_servant_random_notice_flag";
    // ServantNoticeSettingActivity.b: bit 4 is not a row. Preserve it and any other unknown bits.
    private static final int[] BITS = {1, 2, 8, 16, 32};
    private static final int DEFAULT_FLAGS = 59;

    private final SharedPreferences settings;
    private final BooleanSupplier visibleOwner;
    private final CheckBox master;
    private final CheckBox[] rows;

    static int effectiveFlags(SharedPreferences settings) {
        return settings.getBoolean(ENABLED, true) ? settings.getInt(FLAGS, DEFAULT_FLAGS) : 0;
    }

    public CompanionRandomNotices(SharedPreferences settings, View body, BooleanSupplier visibleOwner) {
        this.settings = settings;
        this.visibleOwner = visibleOwner;
        master = body.findViewById(R.id.notice_random);
        rows = new CheckBox[] {
                body.findViewById(R.id.notice_identity), body.findViewById(R.id.notice_official),
                body.findViewById(R.id.notice_cute), body.findViewById(R.id.notice_birthday),
                body.findViewById(R.id.notice_daily)
        };
        master.setOnClickListener(v -> change(master, 0));
        for (int i = 0; i < rows.length; i++) {
            CheckBox row = rows[i];
            int bit = BITS[i];
            row.setOnClickListener(v -> change(row, bit));
        }
    }

    public void attach() {
        settings.registerOnSharedPreferenceChangeListener(this);
        render();
    }

    public void detach() {
        settings.unregisterOnSharedPreferenceChangeListener(this);
    }

    @Override public void onSharedPreferenceChanged(SharedPreferences prefs, String key) {
        if (prefs == settings && (key == null || ENABLED.equals(key) || FLAGS.equals(key))) render();
    }

    private void change(CheckBox row, int bit) {
        if (!visibleOwner.getAsBoolean()) return;
        // A pending notification may leave a row looking enabled or checked. Re-read both values.
        boolean requested = row.isChecked();
        try {
            boolean enabled = settings.getBoolean(ENABLED, true);
            int flags = settings.getInt(FLAGS, DEFAULT_FLAGS);
            if (bit == 0) {
                if (enabled != requested) settings.edit().putBoolean(ENABLED, requested).apply();
            } else if (enabled) {
                int updated = requested ? flags | bit : flags & ~bit;
                if (updated != flags) settings.edit().putInt(FLAGS, updated).apply();
            }
        } catch (ClassCastException invalidPreference) {
            // Leave incompatible storage untouched, as in ClassicReturnInput.
        }
        render();
    }

    private void render() {
        if (!visibleOwner.getAsBoolean()) return;
        boolean enabled;
        int flags;
        try {
            enabled = settings.getBoolean(ENABLED, true);
            flags = settings.getInt(FLAGS, DEFAULT_FLAGS);
            master.setEnabled(true);
        } catch (ClassCastException invalidPreference) {
            enabled = false;
            flags = 0;
            master.setEnabled(false);
        }
        master.setChecked(enabled);
        for (int i = 0; i < rows.length; i++) {
            rows[i].setChecked((flags & BITS[i]) != 0);
            rows[i].setEnabled(enabled);
        }
    }
}
