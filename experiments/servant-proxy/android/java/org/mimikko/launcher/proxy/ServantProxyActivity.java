package org.mimikko.launcher.proxy;

import android.app.Activity;
import android.content.res.ColorStateList;
import android.os.Build;
import android.os.Bundle;
import android.widget.TextView;

import com.android.launcher3.R;
import org.mimikko.launcher.planner.PlannerActivity;

/** Local-only destination of the original-art floating control. Not a Live2D replacement. */
public final class ServantProxyActivity extends Activity {
    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (Build.VERSION.SDK_INT >= 34) {
            overrideActivityTransition(OVERRIDE_TRANSITION_OPEN,
                    R.anim.m266_rail_open_enter, R.anim.m266_rail_open_exit);
            overrideActivityTransition(OVERRIDE_TRANSITION_CLOSE,
                    R.anim.m266_rail_close_enter, R.anim.m266_rail_close_exit);
        } else {
            legacyTransition(R.anim.m266_rail_open_enter, R.anim.m266_rail_open_exit);
        }
        setContentView(R.layout.m266_action_rail);

        // /servant/my and /bangumi/main are not offline product destinations yet.
        action(R.id.m266_rail_mine, R.color.m266_rail_mine,
                R.string.floating_servant_my_unavailable, null);
        action(R.id.m266_rail_bangumi, R.color.m266_rail_bangumi,
                R.string.floating_servant_bangumi_unavailable, null);
        action(R.id.m266_rail_schedule, R.color.m266_rail_schedule,
                R.string.service_grid_schedule, () -> PlannerActivity.openRoster(this));
        action(R.id.m266_rail_exit, R.color.m266_rail_exit,
                R.string.floating_servant_exit, this::finish);
    }

    private void action(int id, int color, int description, Runnable route) {
        TextView item = findViewById(id);
        int normal = getColor(color);
        // Original bgr.nV: darken the packed ARGB value by 0x141e00 on press.
        item.setBackgroundTintList(new ColorStateList(
                new int[][]{new int[]{android.R.attr.state_pressed}, new int[0]},
                new int[]{normal - 0x141e00, normal}));
        item.setContentDescription(getString(description));
        item.setEnabled(route != null);
        item.setFocusable(route != null);
        if (route != null) item.setOnClickListener(view -> route.run());
        else item.setAlpha(0.62f); // Explicit availability feedback for the unresolved destinations.
    }

    @Override public void finish() {
        super.finish();
        if (Build.VERSION.SDK_INT < 34) {
            legacyTransition(R.anim.m266_rail_close_enter, R.anim.m266_rail_close_exit);
        }
    }

    @SuppressWarnings("deprecation")
    private void legacyTransition(int enter, int exit) {
        overridePendingTransition(enter, exit);
    }
}
