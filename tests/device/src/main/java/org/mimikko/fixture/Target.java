package org.mimikko.fixture;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Stable, offline foreground target. No Home role or access to launcher state. */
public final class Target extends Activity {
    private TextView status;
    private Button toggle;

    static boolean armed(Context context) {
        return context.getPackageManager().getComponentEnabledSetting(new ComponentName(context, Postcard.class))
                == PackageManager.COMPONENT_ENABLED_STATE_ENABLED;
    }

    static void arm(Context context, boolean enabled) {
        context.getPackageManager().setComponentEnabledSetting(new ComponentName(context, Postcard.class),
                enabled ? PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                        : PackageManager.COMPONENT_ENABLED_STATE_DEFAULT,
                PackageManager.DONT_KILL_APP);
    }

    static LinearLayout panel(Activity activity) {
        LinearLayout layout = new LinearLayout(activity);
        layout.setOrientation(LinearLayout.VERTICAL);
        layout.setGravity(Gravity.CENTER);
        layout.setFitsSystemWindows(true);
        activity.setContentView(layout);
        return layout;
    }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        LinearLayout layout = panel(this);
        status = new TextView(this);
        layout.addView(status);
        toggle = new Button(this);
        toggle.setOnClickListener(view -> {
            arm(this, !armed(this));
            refresh();
        });
        layout.addView(toggle);
    }

    @Override protected void onResume() {
        super.onResume();
        refresh();
    }

    private void refresh() {
        int count = AppWidgetManager.getInstance(this).getAppWidgetIds(new ComponentName(this, Tile.class)).length;
        status.setText("Offline fixture\nBound tiles: " + count);
        toggle.setText(armed(this) ? "Disarm postcard check" : "Arm one local postcard check");
    }
}
