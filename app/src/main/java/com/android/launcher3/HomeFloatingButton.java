package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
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

import java.io.IOException;
import java.util.Arrays;
import java.util.Calendar;

/** M266 motion inside the existing Home frame, not a system window. */
final class HomeFloatingButton extends FrameLayout {
    private static final String RIGHT = "floating.right";
    private static final String TOP = "floating.top";

    private final FrameLayout frame;
    private final SharedPreferences prefs;
    private final SharedPreferences appearance;
    private final SharedPreferences.OnSharedPreferenceChangeListener onAppearanceChanged =
            (prefs, key) -> {
                if (isAttachedToWindow() && (key == null || FloatingControlAppearance.TINT.equals(key))) {
                    applyAppearance();
                }
            };
    private final Button label;
    private final ImageView servant;
    private final FloatingServantPlayback<Drawable> servantPlayback;
    private final SharedPreferences companionVoice;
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

        // The ordinary Home never includes this asset or the local-only Activity.
        Drawable mini = localServant(home, "idle.webp");
        if (mini instanceof Animatable) {
            servant = new ImageView(home);
            servant.setScaleType(ImageView.ScaleType.FIT_CENTER);
            servant.setImageDrawable(mini);
            servant.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            servant.setFocusable(false);
            servant.setClickable(false);
            label.setText("");
            addView(servant, new LayoutParams(ball, ball, Gravity.TOP | Gravity.START));
            Drawable sleep = localServant(home, "sleep.webp");
            servantPlayback = new FloatingServantPlayback<>(mini,
                    sleep instanceof Animatable ? sleep : null,
                    () -> Calendar.getInstance().get(Calendar.HOUR_OF_DAY),
                    new FloatingServantPlayback.Port<Drawable>() {
                        @Override public void install(Drawable clip) {
                            if (servant.getDrawable() != clip) servant.setImageDrawable(clip);
                        }
                        @Override public boolean running(Drawable clip) {
                            return ((Animatable) clip).isRunning();
                        }
                        @Override public void start(Drawable clip) { ((Animatable) clip).start(); }
                        @Override public void stop(Drawable clip) { ((Animatable) clip).stop(); }
                    });
            companionVoice = CompanionVoicePreference.open(home);
            proxyMode = readProxyMode(prefs);
            refreshProxy();
        } else {
            servant = null;
            servantPlayback = null;
            companionVoice = null;
        }
        // Keep the installed default tools entry, and route the original-art mode separately.
        setOnClickListener(v -> {
            if (bounds == null || snap != null) return;
            if (servant != null) {
                if (proxyMode == FloatingProxyMode.MUTE) {
                    CompanionVoicePreference.toggle(companionVoice);
                    return;
                }
                try {
                    home.startActivity(new Intent().setClassName(home,
                            "org.mimikko.launcher.proxy.ServantProxyActivity"));
                    return;
                } catch (ActivityNotFoundException | SecurityException unavailable) {
                    Log.w("HomeFloatingButton", "Local servant preview route unavailable");
                }
            }
            DesktopTools.open(home);
        });
        setOnLongClickListener(v -> {
            if (bounds == null || snap != null || tracking) return false;
            if (servant != null) return showProxyMenu(home);
            settle(!savedRight);
            return true;
        });
    }

    private static FloatingProxyMode readProxyMode(SharedPreferences prefs) {
        try {
            return FloatingProxyMode.saved(prefs.getInt(FloatingProxyMode.KEY, 0));
        } catch (ClassCastException obsoletePreference) {
            return FloatingProxyMode.SERVANT;
        }
    }

    private boolean showProxyMenu(Launcher home) {
        if (!isAttachedToWindow() || !hasWindowFocus() || proxyMenu != null) return false;
        final FloatingProxyMode[] available = {FloatingProxyMode.SERVANT, FloatingProxyMode.MUTE};
        // Only list the original proxy actions backed by an implemented Home behavior.
        CharSequence[] choices = {home.getString(R.string.floating_proxy_assistant),
                home.getString(R.string.floating_proxy_mute)};
        AlertDialog menu = new AlertDialog.Builder(home)
                .setSingleChoiceItems(choices, proxyMode == FloatingProxyMode.MUTE ? 1 : 0,
                        (source, row) -> {
                            if (proxyMenu != source || !isAttachedToWindow()) return;
                            FloatingProxyMode chosen = available[row];
                            if (chosen != proxyMode) {
                                proxyMode = chosen;
                                prefs.edit().putInt(FloatingProxyMode.KEY, proxyMode.proxyId).apply();
                                refreshProxy();
                            }
                            source.dismiss();
                        })
                .create();
        proxyMenu = menu;
        menu.setOnDismissListener(source -> {
            if (proxyMenu != source) return;
            proxyMenu = null;
            updateServantPlayback();
            resumeProxyIdle();
        });
        try {
            menu.show();
            updateServantPlayback();
            removeCallbacks(fade);
            requestProxyIdle();
            return true;
        } catch (WindowManager.BadTokenException noWindow) {
            proxyMenu = null;
            requestProxyIdle();
            return false;
        }
    }

    private void refreshProxy() {
        if (servant == null) return;
        if (proxyMode == FloatingProxyMode.MUTE) {
            stopServantPlayback();
            boolean muted = CompanionVoicePreference.isMuted(companionVoice);
            servant.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            servant.setImageResource(muted ? R.drawable.floating_proxy_voice_off
                    : R.drawable.floating_proxy_voice_on);
            setContentDescription(getContext().getString(muted ? R.string.floating_proxy_unmute
                    : R.string.floating_proxy_mute));
        } else {
            servant.setScaleType(ImageView.ScaleType.FIT_CENTER);
            setContentDescription(getContext().getString(R.string.floating_servant_page));
            updateServantPlayback();
        }
    }

    private static Drawable localServant(Launcher home, String clip) {
        if (Build.VERSION.SDK_INT < 28 || !BuildConfig.DEBUG) return null;
        final String asset = "local-m266/" + clip;
        try {
            String[] names = home.getAssets().list("local-m266");
            if (names == null || !Arrays.asList(names).contains(clip)) {
                return null;
            }
            return ImageDecoder.decodeDrawable(ImageDecoder.createSource(home.getAssets(), asset));
        } catch (IOException failure) {
            Log.w("HomeFloatingButton", "Local servant preview unavailable");
            return null;
        }
    }

    private void stopServantPlayback() {
        if (servantPlayback != null) servantPlayback.present(false);
    }

    private void updateServantPlayback() {
        if (servantPlayback != null) servantPlayback.present(
                proxyMode == FloatingProxyMode.SERVANT && proxyMenu == null
                        && aggregatedVisible && bounds != null && isShown()
                        && getWindowVisibility() == VISIBLE && isAttachedToWindow() && hasWindowFocus());
    }

    @Override public void onVisibilityAggregated(boolean visible) {
        super.onVisibilityAggregated(visible);
        aggregatedVisible = visible;
        updateServantPlayback();
        resumeProxyIdle();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) {
            updateServantPlayback();
            resumeProxyIdle();
        } else {
            stopServantPlayback();
        }
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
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
                && bounds.width == visible.width() && bounds.height == visible.height()) return;
        stop();
        bounds = new FloatingBounds(visible.width(), visible.height(), size, edge);
        left = newLeft;
        top = newTop;
        align(savedRight);
        move(savedRight ? bounds.right : bounds.left, bounds.y(savedY, 0));
        setVisibility(VISIBLE);
        updateServantPlayback();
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
        if (servant == null) return;
        proxyIdlePending = true;
        resumeProxyIdle();
    }

    private void resumeProxyIdle() {
        if (!proxyIdlePending || !eligibleProxyIdle()) return;
        proxyIdlePending = false;
        idle();
    }

    private void fadeIdle() {
        if (servant != null && !eligibleProxyIdle()) {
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

    private void hide() {
        proxyIdlePending = false;
        AlertDialog menu = proxyMenu;
        proxyMenu = null; // A dismissal queued by an old Home must not restart either mode.
        if (menu != null) menu.dismiss();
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
        if (companionVoice != null) {
            companionVoice.registerOnSharedPreferenceChangeListener(onCompanionVoiceChanged);
            refreshProxy();
        }
        applyAppearance();
        updateServantPlayback();
    }

    @Override protected void onDetachedFromWindow() {
        aggregatedVisible = false;
        proxyIdlePending = false;
        stopServantPlayback();
        appearance.unregisterOnSharedPreferenceChangeListener(onAppearanceChanged);
        if (companionVoice != null) {
            companionVoice.unregisterOnSharedPreferenceChangeListener(onCompanionVoiceChanged);
        }
        hide();
        super.onDetachedFromWindow();
    }
}
