package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.SharedPreferences;
import android.graphics.ImageDecoder;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.graphics.Rect;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.view.animation.PathInterpolator;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;

import org.mimikko.launcher.companion.CompanionVoicePreference;
import org.mimikko.launcher.proxy.ServantProxyActivity;

import java.io.IOException;
import java.time.LocalTime;
import java.util.Arrays;

/** M266 motion inside the existing Home frame, not a system window. */
final class HomeFloatingButton extends FrameLayout {
    private static final String RIGHT = "floating.right";
    private static final String TOP = "floating.top";

    private final FrameLayout frame;
    private final SharedPreferences prefs;
    private final SharedPreferences appearance;
    private final SharedPreferences.OnSharedPreferenceChangeListener onAppearanceChanged =
            (prefs, key) -> {
                if (!isAttachedToWindow()) return;
                if (key == null || FloatingControlAppearance.TINT.equals(key)) applyAppearance();
                if (key == null || FloatingControlAppearance.ASSISTANT_ACTIONS.equals(key)) {
                    if (!proxyActions()) dismissProxyMenu();
                    refreshProxy();
                }
            };
    private final Button label;
    private final ImageView servant;
    private Animatable servantPlayback;
    private Drawable miniatureArt;
    private final SharedPreferences companionVoice;
    private final FloatingMemory memory;
    private FloatingProxyMode proxyMode;
    private AlertDialog proxyMenu;
    private boolean proxyIdlePending;
    private final SharedPreferences.OnSharedPreferenceChangeListener onCompanionVoiceChanged =
            (prefs, key) -> {
                if (CompanionVoicePreference.affectsMaster(key)) refreshProxy();
            };
    private boolean aggregatedVisible;
    private final int size;
    private final int edge;
    private final int slop;
    private final Rect visible = new Rect();
    private final int[] origin = new int[2];

    private FloatingBounds bounds;
    private int left;
    private int top;
    private boolean savedRight;
    private int savedY;
    private int x;
    private int y;
    private int paintedTint;
    private boolean tracking;
    private boolean dragging;
    private float grabX;
    private float grabY;
    private float downX;
    private float downY;
    private ValueAnimator snap;

    private final Runnable fade = this::fadeIdle;
    private final Runnable hold = () -> {
        if (!tracking || dragging) return;
        release();
        performLongClick();
        requestProxyIdle();
    };

    HomeFloatingButton(Launcher home, FrameLayout frame) {
        super(home);
        this.frame = frame;
        prefs = Utilities.getPrefs(home);
        appearance = FloatingControlAppearance.prefs(home);
        float density = getResources().getDisplayMetrics().density;
        size = (int) (69 * density);
        edge = (int) (2 * density);
        int ball = (int) (56 * density);
        slop = ViewConfiguration.get(home).getScaledTouchSlop();
        savedRight = prefs.getBoolean(RIGHT, false);
        savedY = prefs.getInt(TOP, (int) (100 * density));
        setLayoutParams(new LayoutParams(size, size, Gravity.TOP | Gravity.START));
        setContentDescription(home.getString(R.string.desktop_tools));
        setFocusable(true);
        setVisibility(INVISIBLE);
        label = new Button(home);
        label.setText(R.string.floating_tools_short);
        label.setPadding(0, 0, 0, 0);
        label.setAllCaps(false);
        label.setAutoSizeTextTypeUniformWithConfiguration(10, 14, 1, TypedValue.COMPLEX_UNIT_SP);
        label.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        label.setFocusable(false);
        label.setClickable(false);
        applyAppearance();
        addView(label, new LayoutParams(ball, ball, Gravity.TOP | Gravity.START));

        // The ordinary APK uses a label; historical miniature artwork remains strictly opt-in.
        Drawable mini = localServant(home);
        if (mini instanceof Animatable) {
            servant = new ImageView(home);
            servant.setScaleType(ImageView.ScaleType.FIT_CENTER);
            servant.setImageDrawable(mini);
            servant.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            servant.setFocusable(false);
            servant.setClickable(false);
            label.setText("");
            addView(servant, new LayoutParams(ball, ball, Gravity.TOP | Gravity.START));
            servantPlayback = (Animatable) mini;
            miniatureArt = mini;
        } else {
            servant = null;
            servantPlayback = null;
            miniatureArt = null;
        }
        companionVoice = CompanionVoicePreference.open(home);
        memory = new FloatingMemory(() -> !home.isFinishing() && !home.isDestroyed()
                        && home.canOpenHomeMenu() && ownsMemory(),
                () -> FloatingMemory.read(home), this::showMemory, this::postDelayed, this::removeCallbacks);
        proxyMode = readProxyMode(prefs);
        refreshProxy();
        // Keep the tools entry for existing users; enable the assistant actions explicitly.
        setOnClickListener(v -> {
            if (!ownsControl() || snap != null || !hasWindowFocus() || proxyMenu != null) return;
            if (proxyActions()) {
                if (proxyMode == FloatingProxyMode.MEMORY) return; // L3 MemoryInfoProxy.onClick is a no-op.
                if (proxyMode == FloatingProxyMode.MUTE) {
                    CompanionVoicePreference.toggle(companionVoice);
                    return;
                }
                try {
                    ServantProxyActivity.open(home);
                    return;
                } catch (ActivityNotFoundException | SecurityException unavailable) {
                    Log.w("HomeFloatingButton", "Local assistant page unavailable");
                }
            }
            DesktopTools.open(home);
        });
        setOnLongClickListener(v -> {
            if (!ownsControl() || snap != null || tracking || !hasWindowFocus()) return false;
            if (proxyActions()) return showProxyMenu(home);
            settle(!savedRight);
            return true;
        });
    }

    private static FloatingProxyMode readProxyMode(SharedPreferences prefs) {
        try {
            int id = prefs.getInt(FloatingProxyMode.KEY, 0);
            return FloatingProxyMode.saved(id, id == FloatingProxyMode.MEMORY.proxyId
                    && prefs.getBoolean(FloatingProxyMode.MEMORY_SELECTED, false));
        } catch (ClassCastException obsoletePreference) {
            return FloatingProxyMode.SERVANT;
        }
    }

    private boolean ownsControl() {
        return bounds != null && isAttachedToWindow() && isShown()
                && getWindowVisibility() == VISIBLE;
    }

    private boolean proxyActions() {
        return servant != null || FloatingControlAppearance.assistantActions(appearance);
    }

    private boolean showProxyMenu(Launcher home) {
        if (home.isFinishing() || home.isDestroyed() || !home.canOpenHomeMenu() || !ownsControl()
                || !hasWindowFocus() || proxyMenu != null) return false;
        FloatingModeMenu content = new FloatingModeMenu(home, bounds.width, bounds.height,
                paintedTint, proxyMode);
        AlertDialog menu = new AlertDialog.Builder(home).create();
        menu.setView(content, 0, 0, 0, 0);
        menu.setCanceledOnTouchOutside(true);
        proxyMenu = menu;
        menu.setOnDismissListener(source -> {
            if (proxyMenu != source) return;
            proxyMenu = null;
            resumeProxyIdle();
            memory.update();
        });
        content.setOnChoice((tile, selected) -> {
            if (proxyMenu != menu || !menu.isShowing() || !ownsControl() || !proxyActions()
                    || home.isFinishing() || home.isDestroyed() || !home.isHomeWorkspaceReady()
                    || !content.owns(tile, selected)) return;
            if (selected != proxyMode) {
                proxyMode = selected;
                SharedPreferences.Editor write = prefs.edit().putInt(FloatingProxyMode.KEY, selected.proxyId);
                if (selected == FloatingProxyMode.MEMORY) {
                    write.putBoolean(FloatingProxyMode.MEMORY_SELECTED, true);
                } else {
                    write.remove(FloatingProxyMode.MEMORY_SELECTED);
                }
                write.apply();
                if (selected == FloatingProxyMode.SERVANT) renewServantArt(home);
                refreshProxy();
            }
            menu.dismiss();
        });
        memory.stop();
        try {
            menu.show();
            content.fit(menu);
            removeCallbacks(fade);
            requestProxyIdle();
            return true;
        } catch (WindowManager.BadTokenException noWindow) {
            proxyMenu = null;
            requestProxyIdle();
            memory.update();
            return false;
        }
    }

    private boolean ownsMemory() {
        return proxyMode == FloatingProxyMode.MEMORY && proxyActions() && proxyMenu == null
                && aggregatedVisible && ownsControl() && hasWindowFocus();
    }

    private void showMemory(int used) {
        if (used == FloatingMemory.UNAVAILABLE) {
            label.setText("—");
            setContentDescription(getContext().getString(R.string.floating_proxy_memory_unavailable));
        } else {
            String percent = used + "%";
            label.setText(percent);
            setContentDescription(getContext().getString(R.string.floating_proxy_memory_reading, percent));
        }
    }

    private void updateMemory() {
        // Android can deliver visibility changes before construction or binding finishes.
        if (memory != null) memory.update();
    }

    private void refreshProxy() {
        if (proxyMode != FloatingProxyMode.MEMORY || !proxyActions()) memory.stop();
        if (!proxyActions()) {
            label.setText(R.string.floating_tools_short);
            setContentDescription(getContext().getString(R.string.desktop_tools));
            return;
        }
        if (servant != null) {
            boolean display = proxyMode == FloatingProxyMode.MUTE
                    || (proxyMode == FloatingProxyMode.SERVANT && miniatureArt != null);
            servant.setVisibility(display ? VISIBLE : INVISIBLE);
        }
        if (proxyMode == FloatingProxyMode.MEMORY) {
            stopServantPlayback();
            if (!memory.active()) showMemory(FloatingMemory.UNAVAILABLE);
            memory.update();
        } else if (proxyMode == FloatingProxyMode.MUTE) {
            stopServantPlayback();
            boolean muted = CompanionVoicePreference.isMuted(companionVoice);
            if (servant == null) {
                label.setText(muted ? R.string.floating_unmute_short : R.string.floating_mute_short);
            } else {
                label.setText("");
                servant.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                servant.setImageResource(muted ? R.drawable.floating_proxy_voice_off
                        : R.drawable.floating_proxy_voice_on);
            }
            setContentDescription(getContext().getString(muted ? R.string.floating_proxy_unmute
                    : R.string.floating_proxy_mute));
        } else {
            label.setText(miniatureArt == null ? getContext().getString(R.string.floating_proxy_assistant) : "");
            if (servant != null) {
                servant.setScaleType(ImageView.ScaleType.FIT_CENTER);
                if (servant.getDrawable() != miniatureArt) servant.setImageDrawable(miniatureArt);
            }
            setContentDescription(getContext().getString(R.string.floating_servant_page));
            updateServantPlayback();
        }
    }

    private void renewServantArt(Launcher home) {
        // A distinct Assistant mode inflates a new donor miniature. An existing
        // visit keeps its clock-selected clip through ordinary focus changes.
        if (servant == null) return; // No private artwork capability on this control.
        stopServantPlayback();
        Drawable fresh = localServant(home);
        servantPlayback = fresh instanceof Animatable ? (Animatable) fresh : null;
        miniatureArt = servantPlayback == null ? null : fresh;
    }

    private static Drawable localServant(Launcher home) {
        if (Build.VERSION.SDK_INT < 28 || !BuildConfig.DEBUG) return null;
        // ServantBallProxy selects the local time clip when it creates its view.
        int hour = LocalTime.now().getHour();
        String clip = hour < 6 || hour >= 23 ? "sleep.webp" : "idle.webp";
        try {
            String[] names = home.getAssets().list("local-m266");
            if (names == null || !Arrays.asList(names).contains(clip)) return null;
            return ImageDecoder.decodeDrawable(ImageDecoder.createSource(home.getAssets(), "local-m266/" + clip));
        } catch (IOException failure) {
            Log.w("HomeFloatingButton", "Local servant preview unavailable");
            return null;
        }
    }

    private void stopServantPlayback() {
        if (servantPlayback != null && servantPlayback.isRunning()) servantPlayback.stop();
    }

    private void updateServantPlayback() {
        if (servantPlayback == null) return;
        if (proxyMode == FloatingProxyMode.SERVANT && aggregatedVisible && bounds != null
                && isShown() && getWindowVisibility() == VISIBLE
                && isAttachedToWindow() && hasWindowFocus()) {
            if (!servantPlayback.isRunning()) servantPlayback.start();
        } else {
            stopServantPlayback();
        }
    }

    @Override public void onVisibilityAggregated(boolean visible) {
        super.onVisibilityAggregated(visible);
        aggregatedVisible = visible;
        updateServantPlayback();
        resumeProxyIdle();
        updateMemory();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (!focused && memory != null) memory.stop();
        else updateMemory();
        if (focused) {
            updateServantPlayback();
            resumeProxyIdle();
        } else {
            stopServantPlayback();
        }
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        if (visibility != VISIBLE && memory != null) memory.stop();
        else updateMemory();
        if (visibility == VISIBLE) {
            updateServantPlayback();
            resumeProxyIdle();
        } else {
            stopServantPlayback();
        }
    }

    void update(boolean available) {
        if (!available) {
            hide();
            return;
        }
        frame.getLocationOnScreen(origin);
        frame.getWindowVisibleDisplayFrame(visible);
        if (!visible.intersect(origin[0], origin[1], origin[0] + frame.getWidth(),
                origin[1] + frame.getHeight()) || visible.width() < size || visible.height() < size) {
            hide();
            return;
        }
        int newLeft = visible.left - origin[0];
        int newTop = visible.top - origin[1];
        if (bounds != null && left == newLeft && top == newTop
                && bounds.width == visible.width() && bounds.height == visible.height()) {
            updateMemory(); // Focus/re-entry may settle without another size or visibility change.
            return;
        }
        // The chooser is fitted to one settled Home rectangle. Never carry its pressed
        // targets into another viewport; a new hold will use the new bounds.
        dismissProxyMenu();
        stop();
        bounds = new FloatingBounds(visible.width(), visible.height(), size, edge);
        left = newLeft;
        top = newTop;
        align(savedRight);
        move(savedRight ? bounds.right : bounds.left, bounds.y(savedY, 0));
        setVisibility(VISIBLE);
        updateServantPlayback();
        updateMemory();
        idle();
    }

    private void align(boolean right) {
        int start = right ? size - label.getLayoutParams().width : 0;
        label.setX(start);
        if (servant != null) servant.setX(start);
    }

    private void move(int nextX, int nextY) {
        x = nextX;
        y = nextY;
        setX(left + x);
        setY(top + y);
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        return true; // The button label is decorative; the whole hit box owns its stream.
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (bounds == null) return false;
        if (snap != null) return true;
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            stop();
            tracking = true;
            downX = event.getRawX();
            downY = event.getRawY();
            grabX = event.getX();
            grabY = event.getY();
            setPressed(true);
            setAlpha(.4f);
            postDelayed(hold, 300);
        } else if (tracking && action == MotionEvent.ACTION_MOVE && event.getPointerCount() == 1) {
            float rawX = event.getRawX();
            float rawY = event.getRawY();
            if (!dragging && FloatingBounds.drag(rawX - downX, rawY - downY, slop)) {
                dragging = true;
                removeCallbacks(hold);
            }
            if (dragging) {
                move(bounds.x(rawX - visible.left, grabX), bounds.y(rawY - visible.top, grabY));
            }
        } else if (tracking && (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL
                || event.getPointerCount() > 1)) {
            boolean moved = dragging;
            release();
            if (moved) {
                // L3's CANCEL jumps to the same drag-release block as UP.
                settle(bounds.rail(x) != bounds.left);
            } else {
                idle();
                if (action == MotionEvent.ACTION_UP && event.getPointerCount() == 1) performClick();
            }
        }
        return true;
    }

    private void settle(boolean right) {
        removeCallbacks(fade);
        animate().cancel();
        setAlpha(1f);
        align(right);
        int from = x;
        int to = right ? bounds.right : bounds.left;
        snap = ValueAnimator.ofFloat(0f, 1f);
        snap.setDuration(250);
        snap.setInterpolator(new PathInterpolator(.4f, 0, .2f, 1));
        snap.addUpdateListener(a -> {
            if (a == snap) move(FloatingBounds.step(from, to, a.getAnimatedFraction()), y);
        });
        snap.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                if (animation != snap) return;
                snap = null;
                savedRight = right;
                savedY = y;
                prefs.edit().putBoolean(RIGHT, right).putInt(TOP, savedY).apply();
                idle();
            }
        });
        snap.start();
    }

    private void release() {
        removeCallbacks(hold);
        tracking = dragging = false;
        setPressed(false);
        setAlpha(1f);
    }

    private boolean eligibleProxyIdle() {
        return bounds != null && proxyMenu == null && !tracking && snap == null
                && aggregatedVisible && isShown() && getWindowVisibility() == VISIBLE
                && isAttachedToWindow() && hasWindowFocus();
    }

    private void requestProxyIdle() {
        if (!proxyActions()) return;
        proxyIdlePending = true;
        resumeProxyIdle();
    }

    private void resumeProxyIdle() {
        if (!proxyIdlePending || !eligibleProxyIdle()) return;
        proxyIdlePending = false;
        idle();
    }

    private void fadeIdle() {
        if (proxyActions() && !eligibleProxyIdle()) {
            // A valid timer may expire while a dialog, focus loss, or visibility blocks Home.
            if (bounds != null && !tracking && snap == null && isAttachedToWindow()) {
                proxyIdlePending = true;
            }
            return;
        }
        animate().alpha(.6f).setDuration(200).start();
    }

    private void idle() {
        removeCallbacks(fade);
        postDelayed(fade, 2000);
    }

    private void stop() {
        proxyIdlePending = false;
        removeCallbacks(fade);
        animate().cancel();
        release();
        if (snap != null) {
            ValueAnimator old = snap;
            snap = null;
            old.cancel();
        }
    }

    boolean hasProxyMenu() {
        return proxyMenu != null;
    }

    void dismissProxyMenu() {
        AlertDialog menu = proxyMenu;
        proxyMenu = null; // A dismissal queued by an old Home must not restart either mode.
        if (menu != null) menu.dismiss();
    }

    private void hide() {
        if (memory != null) memory.stop();
        proxyIdlePending = false;
        dismissProxyMenu();
        if (bounds == null) return;
        stop();
        bounds = null;
        setVisibility(INVISIBLE);
        updateServantPlayback();
    }

    private void applyAppearance() {
        int tint = FloatingControlAppearance.read(appearance);
        if (tint == paintedTint) return;
        FloatingControlAppearance.paint(label, tint);
        paintedTint = tint;
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        appearance.registerOnSharedPreferenceChangeListener(onAppearanceChanged);
        companionVoice.registerOnSharedPreferenceChangeListener(onCompanionVoiceChanged);
        proxyMode = readProxyMode(prefs);
        refreshProxy();
        applyAppearance();
        updateServantPlayback();
    }

    @Override protected void onDetachedFromWindow() {
        aggregatedVisible = false;
        proxyIdlePending = false;
        stopServantPlayback();
        appearance.unregisterOnSharedPreferenceChangeListener(onAppearanceChanged);
        companionVoice.unregisterOnSharedPreferenceChangeListener(onCompanionVoiceChanged);
        hide();
        super.onDetachedFromWindow();
    }
}
