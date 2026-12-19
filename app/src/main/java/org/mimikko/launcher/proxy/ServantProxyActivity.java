package org.mimikko.launcher.proxy;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.os.Bundle;
import android.view.View;
import android.widget.Toast;

import com.android.launcher3.R;
import org.mimikko.launcher.assistant.MyAssistantWorkspaceEntry;
import org.mimikko.launcher.bangumi.BangumiCenterActivity;
import org.mimikko.launcher.planner.PlannerActivity;

/** Native M266 page. Its local routes do not require a renderer, account or network. */
public final class ServantProxyActivity extends Activity {
    private MyAssistantWorkspaceEntry assistant;
    private boolean resumed;
    private boolean dispatching;

    public static void open(Activity home) {
        home.startActivity(new Intent(home, ServantProxyActivity.class));
    }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        setContentView(R.layout.floating_assistant_page);
        assistant = new MyAssistantWorkspaceEntry(this);
        View surface = findViewById(R.id.floating_assistant_surface);
        action(R.id.floating_assistant_mine, 0xffff8194,
                () -> assistant.open(surface));
        action(R.id.floating_assistant_bangumi, 0xffffb22f, () -> {
            startActivity(new Intent(this, BangumiCenterActivity.class));
            return true;
        });
        action(R.id.floating_assistant_schedule, 0xffa68cf2, () -> {
            PlannerActivity.openRoster(this);
            return true;
        });
        action(R.id.floating_assistant_exit, 0xff7ed321, () -> {
            finish();
            return true;
        });
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        dispatching = false;
    }

    @Override protected void onPause() {
        resumed = false;
        if (assistant != null) assistant.dispose();
        super.onPause();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused && resumed && !isFinishing()) dispatching = false;
    }

    private interface Route { boolean open(); }

    private void action(int id, int tint, Route route) {
        View button = findViewById(id);
        // ServantPageActivity.cb: original fill on idle, darker packed color on press.
        button.setBackgroundTintList(new ColorStateList(
                new int[][]{{android.R.attr.state_pressed}, new int[0]},
                new int[]{tint - 0x141e00, tint}));
        if (route == null) {
            button.setEnabled(false);
            return;
        }
        button.setOnClickListener(view -> {
            if (!resumed || dispatching || isFinishing() || isDestroyed()
                    || !view.isAttachedToWindow() || !view.isShown() || !view.hasWindowFocus()) return;
            dispatching = true;
            try {
                if (route.open()) return;
            } catch (ActivityNotFoundException | SecurityException unavailable) {
                // No substitute destination when the exact route cannot open.
            }
            dispatching = false;
            Toast.makeText(this, R.string.tool_unavailable, Toast.LENGTH_SHORT).show();
        });
    }

    @Override protected void onDestroy() {
        if (assistant != null) assistant.dispose();
        super.onDestroy();
    }
}
