package com.android.launcher3;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.provider.Settings;
import android.view.View;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/** M154: the toolbar remains usable without the original remote article list. */
public final class LauncherHelpActivity extends Activity {
    private static final String TOPIC = "launcher_help_topic";
    private static final int INDEX = 0, USE = 1, DEFAULT = 2;
    private int topic;
    private TextView title, description;
    private View index, feedback, tools, homeSettings;
    private ScrollView details;
    private SettingsThemeSurface skin;
    private boolean resumed, skinVisible;

    static boolean open(Context context) {
        if (!(context instanceof Activity)) return false;
        Activity owner = (Activity) context;
        if (owner.isFinishing() || owner.isDestroyed() || !owner.hasWindowFocus()) return false;
        return open(owner, INDEX);
    }

    /** An explicit click in the owned Home-role dialog leads directly to this topic. */
    public static boolean openDefaultHome(Activity owner) {
        if (owner.isFinishing() || owner.isDestroyed()) return false;
        return open(owner, DEFAULT);
    }

    private static boolean open(Activity owner, int topic) {
        try {
            owner.startActivity(new Intent(owner, LauncherHelpActivity.class)
                    .putExtra(TOPIC, topic)
                    .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));
            return true;
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            return false;
        }
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        setContentView(R.layout.launcher_help);
        skin = SettingsThemeSurface.forPrivateBackground(this, findViewById(R.id.launcher_help_root),
                findViewById(R.id.launcher_help_toolbar));
        title = findViewById(R.id.launcher_help_title);
        description = findViewById(R.id.launcher_help_description);
        index = findViewById(R.id.launcher_help_home);
        details = findViewById(R.id.launcher_help_details);
        feedback = findViewById(R.id.launcher_help_feedback);
        tools = findViewById(R.id.launcher_help_open_tools);
        homeSettings = findViewById(R.id.launcher_help_open_home_settings);
        LauncherSettingsMenu.markHeading(title);
        findViewById(R.id.launcher_help_back).setOnClickListener(v -> {
            if (owns(v)) onBackPressed();
        });
        findViewById(R.id.launcher_help_use).setOnClickListener(v -> enter(v, USE));
        findViewById(R.id.launcher_help_default).setOnClickListener(v -> enter(v, DEFAULT));
        feedback.setOnClickListener(v -> act(v, INDEX, () -> FeedbackDraftActivity.open(this),
                R.string.tool_unavailable));
        tools.setOnClickListener(v -> act(v, USE, () -> DesktopTools.open(this),
                R.string.tool_unavailable));
        homeSettings.setOnClickListener(v -> act(v, DEFAULT,
                () -> startActivity(new Intent(Settings.ACTION_HOME_SETTINGS)), R.string.home_unavailable));
        showTopic(saved == null ? getIntent().getIntExtra(TOPIC, INDEX) : saved.getInt(TOPIC, INDEX));
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        updateSkinVisibility(hasWindowFocus());
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        updateSkinVisibility(focused);
    }

    @Override protected void onPause() {
        resumed = false;
        updateSkinVisibility(false);
        super.onPause();
    }

    @Override protected void onDestroy() {
        if (skin != null) skin.close();
        skin = null;
        super.onDestroy();
    }

    private void updateSkinVisibility(boolean focused) {
        boolean visible = resumed && focused && !isFinishing() && !isDestroyed();
        if (skin == null || skinVisible == visible) return;
        skinVisible = visible;
        if (visible) skin.resume();
        else skin.invalidate();
    }

    @Override protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        out.putInt(TOPIC, topic);
    }

    @Override public void onBackPressed() {
        if (isFinishing() || isDestroyed()) return;
        if (topic != INDEX) showTopic(INDEX);
        else finish();
    }

    private boolean owns(View view) {
        return !isFinishing() && !isDestroyed() && hasWindowFocus()
                && view.isAttachedToWindow() && view.isShown() && view.hasWindowFocus();
    }

    private void enter(View view, int next) {
        if (topic == INDEX && owns(view)) showTopic(next);
    }

    private void act(View view, int expected, Runnable action, int error) {
        if (topic != expected || !owns(view)) return;
        try {
            action.run();
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            Toast.makeText(this, error, Toast.LENGTH_SHORT).show();
        }
    }

    private void showTopic(int next) {
        topic = next == USE || next == DEFAULT ? next : INDEX;
        boolean listing = topic == INDEX;
        title.setText(listing ? R.string.desktop_bottom_help : topic == USE
                ? R.string.discover_guide : R.string.discover_default_home);
        index.setVisibility(listing ? View.VISIBLE : View.GONE);
        feedback.setVisibility(listing ? View.VISIBLE : View.GONE);
        details.setVisibility(listing ? View.GONE : View.VISIBLE);
        if (!listing) {
            description.setText(topic == USE ? R.string.discover_guide_body : R.string.discover_default_body);
            tools.setVisibility(topic == USE ? View.VISIBLE : View.GONE);
            homeSettings.setVisibility(topic == DEFAULT ? View.VISIBLE : View.GONE);
            details.scrollTo(0, 0);
        }
    }
}
