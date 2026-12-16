package com.android.launcher3;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.widget.Toast;

/** M154: the toolbar remains usable without the original remote article list. */
public final class LauncherHelpActivity extends Activity {
    static boolean open(Context context) {
        if (!(context instanceof Activity)) return false;
        Activity owner = (Activity) context;
        if (owner.isFinishing() || owner.isDestroyed() || !owner.hasWindowFocus()) return false;
        try {
            owner.startActivity(new Intent(owner, LauncherHelpActivity.class)
                    .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));
            return true;
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            return false;
        }
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        setContentView(R.layout.launcher_help);
        LauncherSettingsMenu.markHeading(findViewById(R.id.launcher_help_title));
        findViewById(R.id.launcher_help_back).setOnClickListener(view -> finish());
        findViewById(R.id.launcher_help_feedback).setOnClickListener(view -> {
            if (isFinishing() || isDestroyed() || !hasWindowFocus()) return;
            try {
                FeedbackDraftActivity.open(this);
            } catch (ActivityNotFoundException | SecurityException unavailable) {
                Toast.makeText(this, R.string.tool_unavailable, Toast.LENGTH_SHORT).show();
            }
        });
    }
}
