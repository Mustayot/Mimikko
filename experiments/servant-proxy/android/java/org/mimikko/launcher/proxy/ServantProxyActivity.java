package org.mimikko.launcher.proxy;

import android.app.Activity;
import android.os.Bundle;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;
import org.mimikko.launcher.assistant.MyAssistantRoute;
import org.mimikko.launcher.planner.PlannerActivity;

/** Local-only destination of the original-art floating control. Not a Live2D replacement. */
public final class ServantProxyActivity extends Activity {
    private MyAssistantRoute assistant;
    private boolean started;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        int padding = Math.round(20 * getResources().getDisplayMetrics().density);
        content.setPadding(padding, padding, padding, padding);

        TextView heading = new TextView(this);
        heading.setText(R.string.floating_servant_page);
        heading.setTextSize(22);
        content.addView(heading);

        TextView message = new TextView(this);
        message.setText(R.string.floating_servant_missing_renderer);
        content.addView(message, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));

        // /servant/my uses the existing offline settings route, not a second character owner.
        // No substitute for the unavailable /bangumi/main destination.
        assistant = MyAssistantRoute.forLocalProxy(this, content);
        action(content, R.string.service_grid_mine, assistant::open);
        action(content, R.string.floating_servant_bangumi_unavailable, null);
        action(content, R.string.service_grid_schedule, () -> PlannerActivity.openRoster(this));
        action(content, R.string.floating_servant_exit, this::finish);
        setContentView(content);
    }

    @Override protected void onStart() {
        super.onStart();
        started = true;
    }

    @Override protected void onStop() {
        started = false;
        if (assistant != null) assistant.dismiss();
        super.onStop();
    }

    @Override protected void onDestroy() {
        started = false;
        if (assistant != null) assistant.dispose();
        assistant = null;
        super.onDestroy();
    }

    private void action(LinearLayout content, int label, Runnable route) {
        Button button = new Button(this);
        button.setText(label);
        button.setEnabled(route != null);
        if (route != null) button.setOnClickListener(view -> {
            if (started && !isFinishing() && view.isAttachedToWindow() && view.hasWindowFocus()) route.run();
        });
        content.addView(button);
    }
}
