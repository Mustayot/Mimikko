package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.CheckBox;
import android.widget.FrameLayout;

import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.BuildConfig;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.R;
import com.android.launcher3.Workspace;

/** One underlay for one bound desktop. The service page contains controls, not a second renderer. */
public final class HomeCompanion extends FrameLayout implements ViewTreeObserver.OnPreDrawListener {
    private static final String TEAL = "teal";
    private static final String MUTED = "muted";
    private static final String OMIT = "debug_omit_figure";

    private final Launcher launcher;
    private final Workspace workspace;
    private final SharedPreferences settings;
    private final CheckBox teal;
    private HomeFigure figure;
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
        teal = controls.findViewById(R.id.bird_teal);
        teal.setChecked(settings.getBoolean(TEAL, false));
        teal.setOnCheckedChangeListener((button, checked) -> {
            settings.edit().putBoolean(TEAL, checked).apply();
            if (figure != null) figure.setAlternate(checked);
        });
        CheckBox mute = controls.findViewById(R.id.bird_mute);
        mute.setChecked(settings.getBoolean(MUTED, false));
        mute.setOnCheckedChangeListener((button, checked) -> {
            settings.edit().putBoolean(MUTED, checked).apply();
            if (figure != null) figure.setMuted(checked);
        });
        CheckBox omit = controls.findViewById(R.id.bird_omit);
        omit.setVisibility(BuildConfig.DEBUG ? VISIBLE : GONE);
        omit.setChecked(BuildConfig.DEBUG && settings.getBoolean(OMIT, false));
        omit.setOnCheckedChangeListener((button, checked) -> {
            settings.edit().putBoolean(OMIT, checked).apply();
            bindFigure(!checked);
        });
        controls.findViewById(R.id.bird_return).setOnClickListener(v -> showPage(HomePages.COMPANION));
        launcher.addToCustomContentPage(controls, null, launcher.getString(R.string.bird_settings));
        bindFigure(!omit.isChecked());
    }

    private void bindFigure(boolean available) {
        teal.setEnabled(available);
        if (disposed || available == (figure != null)) return;
        if (!available) {
            stop();
            figure.dispose();
            removeView(figure);
            figure = null;
            return;
        }
        figure = new HomeFigure(getContext(), this);
        figure.setAlternate(teal.isChecked());
        figure.setMuted(settings.getBoolean(MUTED, false));
        figure.setVisibility(INVISIBLE);
        addView(figure, LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
    }

    void setTeal(boolean checked) {
        if (canReact() && teal.isChecked() != checked) {
            teal.setChecked(checked);
            announceForAccessibility(getContext().getString(checked ? R.string.fixture_alternate
                    : R.string.bird_plum));
        }
    }

    void showPage(long id) {
        int index = workspace.getPageIndexForScreenId(id);
        if (!disposed && index >= 0) workspace.snapToPage(index);
    }

    void editPage() {
        CellLayout page = workspace.getScreenWithId(HomePages.COMPANION);
        if (canReact() && page != null) page.performLongClick();
    }

    boolean canReact() {
        return !disposed && resumed && figure != null && isAttachedToWindow()
                && hasWindowFocus() && getWindowVisibility() == VISIBLE && isShown()
                && workspace.isCompanionPageSettled() && !launcher.isWorkspaceLocked()
                && !launcher.getDragController().isDragging()
                && !launcher.getAccessibilityDelegate().isInAccessibleDrag()
                && AbstractFloatingView.getTopOpenView(launcher) == null;
    }

    public void setResumed(boolean value) {
        resumed = value;
        if (!value) stop();
        else invalidate();
    }

    private void stop() {
        if (!active) return;
        active = false;
        figure.setActive(false);
        figure.setVisibility(INVISIBLE);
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
        if (!canReact()) {
            stop();
        } else if (!active) {
            active = true;
            figure.setVisibility(VISIBLE);
            figure.setActive(true);
        }
        return true;
    }

    public void dispose() {
        stop();
        disposed = true;
        if (figure != null) figure.dispose();
        if (isAttachedToWindow()) getViewTreeObserver().removeOnPreDrawListener(this);
    }
}
