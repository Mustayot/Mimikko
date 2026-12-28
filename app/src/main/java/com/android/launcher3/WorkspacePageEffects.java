package com.android.launcher3;

import android.os.Build;
import android.util.DisplayMetrics;
import android.view.View;

import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.Map;

/** Own only the transient transforms applied on eligible Home pages. Never write layout state. */
final class WorkspacePageEffects {
    private final Map<View, WorkspaceMotion.Pose> owners = new IdentityHashMap<>();
    private final WorkspaceMotion.Pose sample = new WorkspaceMotion.Pose();
    private WorkspaceMotion.Effect effect = WorkspaceMotion.Effect.CLASSIC;
    private boolean companion;

    void refresh(Workspace workspace) {
        WorkspaceScrollSettings settings = WorkspaceScrollSettings.read(workspace.getContext());
        if (effect != settings.effect || companion != settings.companion) {
            reset();
            effect = settings.effect;
            companion = settings.companion;
            workspace.invalidate();
        }
    }

    WorkspaceMotion.Effect snapEffect(Workspace workspace, int from, int to) {
        if (effect.tension == 0 || !visiblePagesAllowed(workspace)) return WorkspaceMotion.Effect.CLASSIC;
        int first = Math.min(from, to);
        int last = Math.max(from, to);
        if (first < 0 || last >= workspace.getChildCount()) return WorkspaceMotion.Effect.CLASSIC;
        for (int i = first; i <= last; i++) {
            if (!pageAllowed(workspace, workspace.getChildAt(i))) return WorkspaceMotion.Effect.CLASSIC;
        }
        return effect;
    }

    void draw(Workspace workspace, boolean eligible) {
        if (!eligible || effect == WorkspaceMotion.Effect.CLASSIC
                || effect == WorkspaceMotion.Effect.BOUNCE || !visiblePagesAllowed(workspace)) {
            reset();
            return;
        }
        Iterator<Map.Entry<View, WorkspaceMotion.Pose>> iter = owners.entrySet().iterator();
        while (iter.hasNext()) {
            Map.Entry<View, WorkspaceMotion.Pose> entry = iter.next();
            View view = entry.getKey();
            if (view.getParent() != workspace || !intersects(workspace, view)) {
                restore(view, entry.getValue());
                iter.remove();
            }
        }
        DisplayMetrics screen = workspace.getResources().getDisplayMetrics();
        for (int i = 0; i < workspace.getChildCount(); i++) {
            View view = workspace.getChildAt(i);
            if (!intersects(workspace, view) || view.getVisibility() != View.VISIBLE) {
                restore(view);
                continue;
            }
            WorkspaceMotion.Pose base = owners.get(view);
            if (base == null) base = capture(view);
            float progress = WorkspaceMotion.progress(workspace.getScrollX(), workspace.getMeasuredWidth(),
                    view.getLeft(), view.getMeasuredWidth());
            if (WorkspaceMotion.sample(effect, progress, view.getMeasuredWidth(), view.getMeasuredHeight(),
                    screen.density, screen.widthPixels, base, sample)) {
                owners.put(view, base);
                apply(view, sample);
            } else {
                restore(view);
            }
        }
    }

    void reset() {
        if (owners.isEmpty()) return;
        for (Map.Entry<View, WorkspaceMotion.Pose> e : owners.entrySet()) {
            restore(e.getKey(), e.getValue());
        }
        owners.clear();
    }

    private void restore(View view) {
        WorkspaceMotion.Pose original = owners.remove(view);
        if (original != null) restore(view, original);
    }

    private boolean visiblePagesAllowed(Workspace workspace) {
        for (int i = 0; i < workspace.getChildCount(); i++) {
            View child = workspace.getChildAt(i);
            if (intersects(workspace, child) && !pageAllowed(workspace, child)) return false;
        }
        return workspace.getViewportWidth() > 0;
    }

    private boolean pageAllowed(Workspace workspace, View view) {
        return view instanceof CellLayout
                && WorkspaceMotion.pageAllowed(workspace.getIdForScreen((CellLayout) view),
                        workspace.mLauncher.companionScreenId(), companion);
    }

    private static boolean intersects(Workspace workspace, View view) {
        // PagedView is enlarged to allow overview scaling. Only its viewport is on-screen.
        return WorkspaceMotion.intersects(workspace.getScrollX(), workspace.getViewportOffsetX(),
                workspace.getViewportWidth(), view.getLeft(), view.getRight());
    }

    private static WorkspaceMotion.Pose capture(View view) {
        WorkspaceMotion.Pose p = new WorkspaceMotion.Pose();
        p.alpha = view.getAlpha();
        p.x = view.getTranslationX();
        p.y = view.getTranslationY();
        p.scaleX = view.getScaleX();
        p.scaleY = view.getScaleY();
        p.pivotX = view.getPivotX();
        p.pivotY = view.getPivotY();
        p.rotation = view.getRotation();
        p.rotationX = view.getRotationX();
        p.rotationY = view.getRotationY();
        p.camera = view.getCameraDistance();
        p.explicitPivot = Build.VERSION.SDK_INT < 28 || view.isPivotSet();
        return p;
    }

    private static void restore(View view, WorkspaceMotion.Pose original) {
        apply(view, original);
        if (Build.VERSION.SDK_INT >= 28 && !original.explicitPivot && view.isPivotSet()) view.resetPivot();
    }

    private static void apply(View view, WorkspaceMotion.Pose p) {
        view.setAlpha(p.alpha);
        view.setTranslationX(p.x);
        view.setTranslationY(p.y);
        view.setScaleX(p.scaleX);
        view.setScaleY(p.scaleY);
        if (view.getPivotX() != p.pivotX || view.getPivotY() != p.pivotY) {
            view.setPivotX(p.pivotX);
            view.setPivotY(p.pivotY);
        }
        view.setRotation(p.rotation);
        view.setRotationX(p.rotationX);
        view.setRotationY(p.rotationY);
        // Camera defaults and API scaling remain the View's when the effect resets.
        if (view.getCameraDistance() != p.camera && p.camera > 0) view.setCameraDistance(p.camera);
    }
}
