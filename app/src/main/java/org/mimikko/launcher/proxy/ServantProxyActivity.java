package org.mimikko.launcher.proxy;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.Toast;

import com.android.launcher3.R;
import org.mimikko.launcher.assistant.MyAssistantWorkspaceEntry;
import org.mimikko.launcher.bangumi.BangumiCenterActivity;
import org.mimikko.launcher.companion.ClassicForeground;
import org.mimikko.launcher.planner.PlannerActivity;

/** Native M266 page. Its local routes do not require a renderer, account or network. */
public final class ServantProxyActivity extends Activity {
    private static final String FOREGROUND = "org.mimikko.launcher.foreground.offer";
    /** Android hands these process-local capabilities to the replacement of the same record. */
    private static final class ConfigurationReturn {
        private final int task;
        private MyAssistantWorkspaceEntry.ReturnPage destination;
        private Object foreground;

        ConfigurationReturn(int task, MyAssistantWorkspaceEntry.ReturnPage destination, Object foreground) {
            this.task = task;
            this.destination = destination;
            this.foreground = foreground;
        }

        Object takeForeground(int currentTask) {
            Object source = foreground;
            foreground = null;
            return task == currentTask ? source : null;
        }

        MyAssistantWorkspaceEntry.ReturnPage take(int currentTask) {
            MyAssistantWorkspaceEntry.ReturnPage page = destination;
            destination = null;
            return task == currentTask ? page : null;
        }
    }

    private MyAssistantWorkspaceEntry assistant;
    private MyAssistantWorkspaceEntry.ReturnPage assistantReturn;
    private ClassicForeground foreground;
    private String offer;
    private boolean resumed;
    private boolean dispatching;

    public static void open(Activity home) {
        String offer = ClassicForeground.offer(home);
        try {
            home.startActivity(new Intent(home, ServantProxyActivity.class).putExtra(FOREGROUND, offer));
        } catch (RuntimeException unavailable) {
            ClassicForeground.revoke(offer);
            throw unavailable;
        }
    }

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (Build.VERSION.SDK_INT >= 34) {
            overrideActivityTransition(OVERRIDE_TRANSITION_OPEN, R.anim.servant_page_open_enter,
                    R.anim.servant_page_open_exit);
            overrideActivityTransition(OVERRIDE_TRANSITION_CLOSE, R.anim.servant_page_close_enter,
                    R.anim.servant_page_close_exit);
        } else {
            overridePendingTransition(R.anim.servant_page_open_enter, R.anim.servant_page_open_exit);
        }
        boolean wallpaperBackdrop = showWallpaperBackdrop();
        setContentView(R.layout.floating_assistant_page);
        offer = getIntent().getStringExtra(FOREGROUND);
        FrameLayout stage = findViewById(R.id.floating_assistant_character);
        View unavailable = findViewById(R.id.floating_assistant_unavailable);
        if (wallpaperBackdrop) unavailable.setBackgroundResource(R.drawable.assistant_wallpaper_notice);
        Object remembered = getLastNonConfigurationInstance();
        ConfigurationReturn retained = remembered instanceof ConfigurationReturn && !isFinishing()
                ? (ConfigurationReturn) remembered : null;
        foreground = new ClassicForeground(this, stage, unavailable, offer,
                retained == null ? null : retained.takeForeground(getTaskId()));
        assistant = new MyAssistantWorkspaceEntry(this);
        if (retained != null) assistantReturn = retained.take(getTaskId());
        View surface = findViewById(R.id.floating_assistant_surface);
        action(R.id.floating_assistant_mine, 0xffff8194,
                () -> assistant.openForeground(surface, foreground.profileEntry(), foreground.positionResetAction()));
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

    private boolean showWallpaperBackdrop() {
        // Before API 34 a wallpaper window can duplicate touch to another app's live wallpaper.
        if (Build.VERSION.SDK_INT < 34) return false;
        Window window = getWindow();
        if (window == null) return false;
        WindowManager.LayoutParams attributes = new WindowManager.LayoutParams();
        attributes.copyFrom(window.getAttributes());
        attributes.setWallpaperTouchEventsEnabled(false);
        if (attributes.areWallpaperTouchEventsEnabled()) return false;
        // Publish the flag and disabled wallpaper input together, before installing the decor.
        attributes.flags |= WindowManager.LayoutParams.FLAG_SHOW_WALLPAPER;
        window.setAttributes(attributes);
        window.setBackgroundDrawableResource(android.R.color.transparent);
        return true;
    }

    @Override protected void onStart() {
        super.onStart();
        foreground.start();
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        dispatching = false;
        foreground.resume();
        restoreAssistant();
    }

    @Override protected void onPause() {
        resumed = false;
        foreground.pause();
        if (assistant != null) {
            if (isFinishing() || isDestroyed()) {
                assistantReturn = null;
                assistant.dispose();
            } else {
                MyAssistantWorkspaceEntry.ReturnPage destination = assistant.pauseForReturn();
                if (destination != null) assistantReturn = destination;
            }
        }
        super.onPause();
    }

    @Override protected void onStop() {
        foreground.stop();
        super.onStop();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (foreground != null) foreground.focus(focused);
        if (focused && resumed && !isFinishing()) {
            dispatching = false;
            restoreAssistant();
        }
    }

    private void restoreAssistant() {
        if (assistantReturn == null || assistant == null || !resumed || dispatching
                || isFinishing() || isDestroyed() || !hasWindowFocus()) return;
        View surface = findViewById(R.id.floating_assistant_surface);
        if (!surface.isAttachedToWindow() || !surface.isShown() || !surface.hasWindowFocus()) return;
        MyAssistantWorkspaceEntry.ReturnPage destination = assistantReturn;
        assistantReturn = null; // The old dialogs are gone; this bookmark cannot replay.
        dispatching = true;
        if (!assistant.reopenForeground(surface, foreground.profileEntry(), foreground.positionResetAction(),
                destination)) dispatching = false;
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

    @Override public void finish() {
        super.finish();
        if (Build.VERSION.SDK_INT < 34) {
            overridePendingTransition(R.anim.servant_page_close_enter, R.anim.servant_page_close_exit);
        }
    }

    @Override public Object onRetainNonConfigurationInstance() {
        if (!isChangingConfigurations() || isFinishing() || isDestroyed()) {
            return null;
        }
        int task = getTaskId();
        if (task < 0) return null;
        Object role = foreground == null ? null : foreground.retainForConfiguration();
        if (assistantReturn == null && role == null) return null;
        ConfigurationReturn retained = new ConfigurationReturn(task, assistantReturn, role);
        assistantReturn = null;
        return retained;
    }

    @Override protected void onDestroy() {
        assistantReturn = null;
        if (foreground != null) foreground.destroy();
        if (assistant != null) assistant.dispose();
        super.onDestroy();
    }
}
