package org.mimikko.launcher.proxy;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Insets;
import android.os.Build;
import android.os.Bundle;
import android.view.DisplayCutout;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.Toast;

import com.android.launcher3.R;
import org.mimikko.launcher.assistant.MyAssistantWorkspaceEntry;
import org.mimikko.launcher.bangumi.BangumiCenterActivity;
import org.mimikko.launcher.companion.ClassicForeground;
import org.mimikko.launcher.planner.PlannerActivity;

import java.util.Objects;

/** Native M266 page. Its local routes do not require a renderer, account or network. */
public final class ServantProxyActivity extends Activity {
    private static final String FOREGROUND = "org.mimikko.launcher.foreground.offer";
    private static final class ReadingReturn {
        final String offer, role;
        final MyAssistantWorkspaceEntry.ReadingPosition position;

        ReadingReturn(String offer, String role, MyAssistantWorkspaceEntry.ReadingPosition position) {
            this.offer = offer;
            this.role = role;
            this.position = position;
        }
    }

    /** Android hands these process-local capabilities to the replacement of the same record. */
    private static final class ConfigurationReturn {
        private final int task;
        private MyAssistantWorkspaceEntry.ReturnPage destination;
        private Object foreground;
        private ReadingReturn reading;

        ConfigurationReturn(int task, MyAssistantWorkspaceEntry.ReturnPage destination, Object foreground,
                ReadingReturn reading) {
            this.task = task;
            this.destination = destination == MyAssistantWorkspaceEntry.ReturnPage.ROSTER
                    || destination == MyAssistantWorkspaceEntry.ReturnPage.VOICE_DRAFT
                    || destination == MyAssistantWorkspaceEntry.ReturnPage.OUTFIT_DRAFT
                    ? MyAssistantWorkspaceEntry.ReturnPage.PROFILE : destination;
            this.foreground = foreground;
            this.reading = reading;
        }

        ReadingReturn takeReading(int currentTask) {
            ReadingReturn result = reading;
            reading = null;
            return task == currentTask ? result : null;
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
    private ReadingReturn readingReturn;
    private boolean readingFromConfiguration;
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
        boolean fullStage = layoutRoleViewport();
        boolean wallpaperBackdrop = showWallpaperBackdrop();
        setContentView(R.layout.floating_assistant_page);
        View surface = findViewById(R.id.floating_assistant_surface);
        if (fullStage) keepTabsClear(surface, findViewById(R.id.floating_assistant_tabs));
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
        if (retained != null) {
            assistantReturn = retained.take(getTaskId());
            readingReturn = retained.takeReading(getTaskId());
            // A definitely foreign scope must not become transferable on another recreation.
            if (!matchesReadingScope(readingReturn, true)) readingReturn = null;
            readingFromConfiguration = readingReturn != null;
        }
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

    private boolean layoutRoleViewport() {
        Window window = getWindow();
        if (window == null) return false;
        // L3 bhm.ac/ad draw behind both bars; they do not hide either bar.
        window.clearFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS
                | WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION);
        window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
        window.setStatusBarColor(Color.TRANSPARENT);
        window.setNavigationBarColor(Color.TRANSPARENT);
        if (Build.VERSION.SDK_INT >= 30) {
            window.setDecorFitsSystemWindows(false);
        } else {
            View decor = window.getDecorView();
            decor.setSystemUiVisibility(decor.getSystemUiVisibility()
                    | View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                    | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
        }
        return true;
    }

    private void keepTabsClear(View surface, View tabs) {
        FrameLayout.LayoutParams original = (FrameLayout.LayoutParams) tabs.getLayoutParams();
        int minimumBottom = original.bottomMargin;
        surface.setOnApplyWindowInsetsListener((view, windowInsets) -> {
            int left, top, right, bottom;
            if (Build.VERSION.SDK_INT >= 30) {
                Insets safe = windowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.systemBars()
                        | WindowInsets.Type.displayCutout() | WindowInsets.Type.mandatorySystemGestures());
                left = safe.left;
                top = safe.top;
                right = safe.right;
                bottom = safe.bottom;
            } else {
                // Legacy DecorView can consume the stable channel while its
                // active system-window insets still describe the visible bars.
                left = Math.max(windowInsets.getStableInsetLeft(), windowInsets.getSystemWindowInsetLeft());
                top = Math.max(windowInsets.getStableInsetTop(), windowInsets.getSystemWindowInsetTop());
                right = Math.max(windowInsets.getStableInsetRight(), windowInsets.getSystemWindowInsetRight());
                bottom = Math.max(windowInsets.getStableInsetBottom(), windowInsets.getSystemWindowInsetBottom());
                if (Build.VERSION.SDK_INT >= 28) {
                    DisplayCutout cutout = windowInsets.getDisplayCutout();
                    if (cutout != null) {
                        left = Math.max(left, cutout.getSafeInsetLeft());
                        top = Math.max(top, cutout.getSafeInsetTop());
                        right = Math.max(right, cutout.getSafeInsetRight());
                        bottom = Math.max(bottom, cutout.getSafeInsetBottom());
                    }
                }
                if (Build.VERSION.SDK_INT >= 29) {
                    Insets gestures = windowInsets.getMandatorySystemGestureInsets();
                    left = Math.max(left, gestures.left);
                    top = Math.max(top, gestures.top);
                    right = Math.max(right, gestures.right);
                    bottom = Math.max(bottom, gestures.bottom);
                }
            }
            // The authored 24 dp anchor still wins when it clears the controls.
            // Only the tabs move; the model and its input retain the full viewport.
            bottom = Math.max(minimumBottom, bottom);
            FrameLayout.LayoutParams current = (FrameLayout.LayoutParams) tabs.getLayoutParams();
            if (left != current.leftMargin || top != current.topMargin
                    || right != current.rightMargin || bottom != current.bottomMargin) {
                current.setMargins(left, top, right, bottom);
                tabs.setLayoutParams(current);
            }
            return windowInsets;
        });
        surface.requestApplyInsets();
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
        if (assistant != null) {
            if (isFinishing() || isDestroyed()) {
                assistantReturn = null;
                readingReturn = null;
                assistant.dispose();
            } else {
                MyAssistantWorkspaceEntry.ReturnPage destination = assistant.pauseForReturn();
                if (destination != null) {
                    assistantReturn = destination;
                    MyAssistantWorkspaceEntry.ReadingPosition position =
                            assistant.configurationReadingPosition(destination);
                    readingReturn = position == null ? null
                            : new ReadingReturn(offer, foreground.configurationReadingRole(), position);
                    readingFromConfiguration = false;
                }
            }
        }
        foreground.pause(); // Snapshot passive M124/M122 reading or checked identity before retiring the chooser.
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

    /**
     * Read-only scope check. A matching offer can still be resolving its committed role
     * at creation, but unresolved or foreign roles cannot forward or apply offsets.
     */
    private boolean matchesReadingScope(ReadingReturn reading, boolean allowUnresolvedRole) {
        if (reading == null || foreground == null || !Objects.equals(reading.offer, offer)) return false;
        String currentRole = foreground.configurationReadingRole();
        if (offer == null) return reading.role == null && currentRole == null;
        if (reading.role == null) return false;
        return currentRole == null ? allowUnresolvedRole : reading.role.equals(currentRole);
    }

    private void restoreAssistant() {
        if (assistantReturn == null || assistant == null || !resumed || dispatching
                || isFinishing() || isDestroyed() || !hasWindowFocus()) return;
        View surface = findViewById(R.id.floating_assistant_surface);
        if (!surface.isAttachedToWindow() || !surface.isShown() || !surface.hasWindowFocus()) return;
        MyAssistantWorkspaceEntry.ReturnPage destination = assistantReturn;
        if ((destination == MyAssistantWorkspaceEntry.ReturnPage.ROSTER
                || destination == MyAssistantWorkspaceEntry.ReturnPage.VOICE_DRAFT
                    || destination == MyAssistantWorkspaceEntry.ReturnPage.OUTFIT_DRAFT)
                && foreground.awaitRosterWindow(this::restoreAssistant)) return;
        assistantReturn = null; // The old dialogs are gone; this bookmark cannot replay.
        ReadingReturn reading = readingReturn;
        readingReturn = null;
        if (readingFromConfiguration && matchesReadingScope(reading, false)) {
            assistant.restoreConfigurationReadingPosition(surface, destination, reading.position);
        }
        readingFromConfiguration = false;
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
                if (route.open()) {
                    if (assistantReturn == MyAssistantWorkspaceEntry.ReturnPage.ROSTER
                            || assistantReturn == MyAssistantWorkspaceEntry.ReturnPage.VOICE_DRAFT
                            || assistantReturn == MyAssistantWorkspaceEntry.ReturnPage.OUTFIT_DRAFT) assistantReturn = null;
                    readingReturn = null;
                    readingFromConfiguration = false;
                    return;
                }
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
        ReadingReturn reading = matchesReadingScope(readingReturn, false) ? readingReturn : null;
        ConfigurationReturn retained = new ConfigurationReturn(task, assistantReturn, role, reading);
        assistantReturn = null;
        readingReturn = null;
        return retained;
    }

    @Override protected void onDestroy() {
        assistantReturn = null;
        readingReturn = null;
        if (foreground != null) foreground.destroy();
        if (assistant != null) assistant.dispose();
        super.onDestroy();
    }
}
