package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.CheckBox;
import android.widget.FrameLayout;

import org.mimikko.launcher.assistant.ServiceCards;

import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.BuildConfig;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.R;
import com.android.launcher3.Workspace;

/** One underlay for one bound desktop. The service page contains controls, not a second renderer. */
public final class HomeCompanion extends FrameLayout implements ViewTreeObserver.OnPreDrawListener {
    private static final String MUTED = "muted";
    private static final String TOUCH_VOICE = "touch_voice";
    private static final String SHOW_CHARACTER = "key_servant_enable";
    private static final String TOUCH_CHARACTER = "key_servant_touchable";
    private static final String OMIT = "debug_omit_figure";

    private final Launcher launcher;
    private final Workspace workspace;
    private final ServiceCards cards;
    private final SharedPreferences settings;
    private final CompanionPanel panel;
    private BirdSelection.Look bound;
    private HomeFigure figure;
    private View classicSurface;
    private ClassicSession classic;
    private boolean resumed;
    private boolean active;
    private boolean disposed;

    public HomeCompanion(Context context) {
        super(context);
        launcher = Launcher.getLauncher(context);
        workspace = launcher.getWorkspace();
        settings = launcher.getSharedPreferences("home_bird", Context.MODE_PRIVATE);
        View controls = launcher.getLayoutInflater().inflate(R.layout.home_services, this, false);
        controls.setSaveFromParentEnabled(false); // Preferences, not stale hierarchy snapshots.
        panel = new CompanionPanel(this, controls);
        controls.findViewById(R.id.bird_missing_clip).setVisibility(BuildConfig.DEBUG ? VISIBLE : GONE);
        CheckBox voice = controls.findViewById(R.id.bird_mute);
        CheckBox touchVoice = controls.findViewById(R.id.bird_touch_voice);
        voice.setChecked(!isMuted());
        touchVoice.setChecked(settings.getBoolean(TOUCH_VOICE, true));
        touchVoice.setEnabled(voice.isChecked());
        voice.setOnCheckedChangeListener((button, checked) -> {
            // M123's master is checked when the persisted mute bit is false.
            settings.edit().putBoolean(MUTED, !checked).apply();
            touchVoice.setEnabled(checked);
            if (figure != null) figure.setMuted(!checked);
        });
        touchVoice.setOnCheckedChangeListener((button, checked) -> {
            settings.edit().putBoolean(TOUCH_VOICE, checked).apply();
            if (figure != null) figure.setTouchVoiceEnabled(checked);
        });
        CheckBox show = controls.findViewById(R.id.companion_show_character);
        CheckBox touch = controls.findViewById(R.id.companion_touch_character);
        show.setChecked(showCharacter());
        touch.setChecked(touchCharacter());
        show.setOnCheckedChangeListener((button, checked) -> {
            settings.edit().putBoolean(SHOW_CHARACTER, checked).apply();
            if (!checked) stop();
            invalidate();
        });
        touch.setOnCheckedChangeListener((button, checked) -> {
            settings.edit().putBoolean(TOUCH_CHARACTER, checked).apply();
            if (figure != null) figure.setTouchEnabled(checked);
        });
        CheckBox omit = controls.findViewById(R.id.bird_omit);
        omit.setVisibility(BuildConfig.DEBUG ? VISIBLE : GONE);
        omit.setChecked(BuildConfig.DEBUG && settings.getBoolean(OMIT, false));
        omit.setOnCheckedChangeListener((button, checked) -> {
            settings.edit().putBoolean(OMIT, checked).apply();
            bindFigure(!checked);
        });
        cards = new ServiceCards(launcher, controls);
        controls.findViewById(R.id.bird_return).setOnClickListener(v -> showPage(HomePages.COMPANION));
        launcher.addToCustomContentPage(controls, null, launcher.getString(R.string.service_title));
        bindFigure(!omit.isChecked());
        panel.start();
    }

    boolean isMuted() { return settings.getBoolean(MUTED, false); }

    private boolean showCharacter() { return settings.getBoolean(SHOW_CHARACTER, true); }

    private boolean touchCharacter() { return settings.getBoolean(TOUCH_CHARACTER, true); }

    boolean hasFigure() { return figure != null; }

    void bindState(BirdSelection.Look look, CompanionState.Progress progress, String detail) {
        if (figure == null || disposed) return;
        if (bound != look) {
            boolean announceColor = bound != null && canReact() && bound.teal != look.teal;
            figure.applyLook(look);
            bound = look;
            if (announceColor) {
                announceForAccessibility(getContext().getString(look.teal
                        ? R.string.fixture_alternate : R.string.bird_plum));
            }
        }
        figure.setProgress(progress);
        figure.setContentDescription(detail);
        invalidate();
    }

    boolean canTap() { return canReact() && panel.idle(); }

    void reacted(ReactionController.Motion motion) { panel.reacted(motion); }

    private void bindFigure(boolean available) {
        if (disposed || available == (figure != null)) return;
        if (!available) {
            if (classic == null) stop();
            figure.dispose();
            removeView(figure);
            figure = null;
            bound = null;
        } else {
            figure = new HomeFigure(getContext(), this);
            figure.setMuted(isMuted());
            figure.setTouchEnabled(touchCharacter());
            figure.setTouchVoiceEnabled(settings.getBoolean(TOUCH_VOICE, true));
            figure.setVisibility(INVISIBLE);
            addView(figure, LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
        }
        panel.render();
    }

    void setTeal(boolean checked) {
        if (canReact()) panel.setTeal(checked);
    }

    void showPage(long id) {
        int index = workspace.getPageIndexForScreenId(id);
        if (!disposed && index >= 0) workspace.snapToPage(index);
    }

    void editPage() {
        CellLayout page = workspace.getScreenWithId(HomePages.COMPANION);
        if (canReact() && page != null) page.performLongClick();
    }

    /** Only for a separately qualified, already prepared surface. No production provider yet. */
    ClassicSession attachClassic(View surface, ClassicSession.Backend backend) {
        if (disposed || classic != null || backend == null || surface == null
                || surface.getParent() != null || surface == this) return null;
        stop();
        surface.setVisibility(INVISIBLE);
        addView(surface, LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
        classicSurface = surface;
        classic = new ClassicSession(backend, new ClassicSession.Timer() {
            @Override public long now() { return SystemClock.elapsedRealtime(); }
            @Override public boolean schedule(Runnable callback, long delay) {
                return postDelayed(callback, delay);
            }
            @Override public void cancel(Runnable callback) { removeCallbacks(callback); }
        }, () -> {
            if (classicSurface != surface) return;
            surface.setVisibility(INVISIBLE);
            // A failed resume may occur during pre-draw. Remove outside dispatch.
            post(() -> {
                if (classicSurface == surface && classic.closed()) detachClassic();
            });
        });
        return classic;
    }

    private void detachClassic() {
        if (classic == null) return;
        ClassicSession previous = classic;
        View surface = classicSurface;
        classic = null;
        classicSurface = null;
        active = false;
        previous.release();
        removeView(surface);
    }

    boolean canReact() { return touchCharacter() && canPresentFixture(); }

    boolean canUseClassicTouch() {
        return touchCharacter() && active && classic != null && !classic.closed()
                && canPresentCharacter();
    }

    boolean canPresentFixture() {
        return classic == null && bound != null && figure != null && canPresentCharacter()
                && !com.android.launcher3.DesktopStore.hideBird(launcher);
    }

    private boolean canPresentCharacter() { return showCharacter() && canPresent(); }

    private boolean canPresent() {
        return !disposed && resumed && isAttachedToWindow()
                && hasWindowFocus() && getWindowVisibility() == VISIBLE && isShown()
                && workspace.isCompanionPageSettled() && !launcher.isWorkspaceLocked()
                && !launcher.getDragController().isDragging()
                && !launcher.getAccessibilityDelegate().isInAccessibleDrag()
                && AbstractFloatingView.getTopOpenView(launcher) == null;
    }

    public boolean openCheckIn() {
        if (!resumed || disposed || !panel.idle()) return false;
        panel.openJournal(null);
        return true;
    }

    public void setResumed(boolean value) {
        resumed = value;
        if (value) cards.refreshWeather();
        if (!value) stop();
        else invalidate();
    }

    private void stop() {
        if (!active) return;
        active = false;
        if (classic != null) {
            classicSurface.setVisibility(INVISIBLE);
            classic.pause();
        } else {
            figure.setActive(false);
            figure.setVisibility(INVISIBLE);
        }
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        getViewTreeObserver().addOnPreDrawListener(this);
    }

    @Override
    protected void onDetachedFromWindow() {
        getViewTreeObserver().removeOnPreDrawListener(this);
        stop();
        detachClassic();
        super.onDetachedFromWindow();
    }

    @Override
    public void onVisibilityAggregated(boolean visible) {
        super.onVisibilityAggregated(visible);
        if (!visible) stop();
        else invalidate();
    }

    @Override
    public void onWindowFocusChanged(boolean focus) {
        super.onWindowFocusChanged(focus);
        if (!focus) stop();
        else invalidate();
    }

    @Override
    public boolean onPreDraw() {
        // Re-evaluate before presentation, including scrolling, overview, drawer and drag.
        // Never schedule a frame here: idle Home has no playback loop.
        if (classic != null) {
            if (!canPresentCharacter() || classic.closed()) {
                stop();
            } else if (!active) {
                active = true;
                classicSurface.setVisibility(VISIBLE);
                classic.resume();
            }
        } else if (!canPresentFixture()) {
            stop();
        } else if (!active) {
            active = true;
            figure.setVisibility(VISIBLE);
            figure.setActive(true);
        }
        return true;
    }

    public void dispose() {
        panel.dispose();
        stop();
        disposed = true;
        detachClassic();
        cards.dispose();
        if (figure != null) figure.dispose();
        if (isAttachedToWindow()) getViewTreeObserver().removeOnPreDrawListener(this);
    }
}
