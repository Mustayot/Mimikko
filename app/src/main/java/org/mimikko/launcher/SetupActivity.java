package org.mimikko.launcher;

import android.app.Activity;
import android.app.role.RoleManager;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.widget.Button;
import android.widget.TextView;

import com.android.launcher3.BuildConfig;
import com.android.launcher3.R;

import org.mimikko.launcher.companion.FixtureActivity;

/** Never request a role on startup or loop after refusal. Android owns the selection. */
public final class SetupActivity extends Activity {
    private TextView status;
    private Button action;

    @Override
    protected void onCreate(Bundle state) {
        // M46 is transparent during the icon handoff. Only the setup screen paints a light window.
        boolean icon = Intent.ACTION_MAIN.equals(getIntent().getAction())
                && getIntent().hasCategory(Intent.CATEGORY_LAUNCHER);
        if (!icon) setTheme(android.R.style.Theme_Material_Light_NoActionBar);
        super.onCreate(state);
        if (icon && HomeEntry.open(this)) {
            finish();
            return;
        }
        setContentView(R.layout.home_setup);
        if (BuildConfig.COMPANION_FIXTURE) {
            Button preview = findViewById(R.id.fixture_open);
            preview.setVisibility(Button.VISIBLE);
            preview.setOnClickListener(view -> open(new Intent(this, FixtureActivity.class)));
        }
        status = findViewById(R.id.home_status);
        action = findViewById(R.id.home_action);
        action.setOnClickListener(view -> chooseOrEnter());
        findViewById(R.id.home_settings).setOnClickListener(view -> openSettings());
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (status == null) return;
        // Re-query even when returning from the system picker without a result.
        if (Build.VERSION.SDK_INT >= 29) {
            RoleManager roles = getSystemService(RoleManager.class);
            if (roles != null && roles.isRoleAvailable(RoleManager.ROLE_HOME)) {
                boolean held = roles.isRoleHeld(RoleManager.ROLE_HOME);
                status.setText(held ? R.string.home_default : R.string.home_inactive);
                action.setText(held ? R.string.home_enter : R.string.home_choose);
                return;
            }
        }
        status.setText(R.string.home_unknown);
        action.setText(R.string.home_enter);
    }

    private void chooseOrEnter() {
        if (Build.VERSION.SDK_INT >= 29) {
            RoleManager roles = getSystemService(RoleManager.class);
            if (roles != null && roles.isRoleAvailable(RoleManager.ROLE_HOME)
                    && !roles.isRoleHeld(RoleManager.ROLE_HOME)) {
                try {
                    startActivityForResult(roles.createRequestRoleIntent(RoleManager.ROLE_HOME), 1);
                } catch (ActivityNotFoundException | SecurityException missing) {
                    openSettings();
                }
                return;
            }
        }
        if (HomeEntry.open(this)) {
            finish();
        } else {
            openSettings();
        }
    }

    private void openSettings() {
        if (!open(new Intent(Settings.ACTION_HOME_SETTINGS))) {
            status.setText(R.string.home_unavailable);
        }
    }

    private boolean open(Intent intent) {
        try {
            startActivity(intent);
            return true;
        } catch (ActivityNotFoundException | SecurityException missing) {
            return false;
        }
    }
}
