package com.android.launcher3;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewDebug;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.AccelerateInterpolator;
import android.widget.LinearLayout;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.m;

/* loaded from: classes.dex */
public class DropTargetBar extends LinearLayout implements b.a {
    protected static final int wt = 175;
    protected static final TimeInterpolator wu = new AccelerateInterpolator();
    private final Runnable wv;

    @ViewDebug.ExportedProperty(category = "launcher")
    protected boolean ww;

    @ViewDebug.ExportedProperty(category = "launcher")
    protected boolean wx;
    private ViewPropertyAnimator wy;

    public DropTargetBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.wv = new Runnable() { // from class: com.android.launcher3.DropTargetBar.1
            @Override // java.lang.Runnable
            public void run() {
                c.a(DropTargetBar.this, ((AccessibilityManager) DropTargetBar.this.getContext().getSystemService("accessibility")).isEnabled());
            }
        };
        this.wx = false;
    }

    public DropTargetBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.wv = new Runnable() { // from class: com.android.launcher3.DropTargetBar.1
            @Override // java.lang.Runnable
            public void run() {
                c.a(DropTargetBar.this, ((AccessibilityManager) DropTargetBar.this.getContext().getSystemService("accessibility")).isEnabled());
            }
        };
        this.wx = false;
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        setAlpha(0.0f);
    }

    public void setup(com.android.launcher3.dragndrop.b bVar) {
        bVar.a(this);
        a(this, bVar);
    }

    @Override // android.widget.LinearLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (c(true, c(false, false))) {
            super.onMeasure(i, i2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v4, types: [com.android.launcher3.ButtonDropTarget] */
    /* JADX WARN: Type inference failed for: r5v5 */
    /* JADX WARN: Type inference failed for: r5v6 */
    private boolean c(boolean z, boolean z2) {
        View childAt;
        ?? r5;
        boolean z3 = false;
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            if (getChildAt(childCount) instanceof ButtonDropTarget) {
                childAt = (ButtonDropTarget) getChildAt(childCount);
                r5 = childAt;
            } else if (getChildAt(childCount) instanceof ViewGroup) {
                childAt = getChildAt(childCount);
                r5 = (ButtonDropTarget) ((ViewGroup) childAt).getChildAt(0);
            } else {
                continue;
            }
            if (childAt.getVisibility() != 0) {
                continue;
            } else if (z) {
                z3 |= r5.T(z2);
            } else if (r5.hm()) {
                return true;
            }
        }
        return z3;
    }

    private void a(View view, com.android.launcher3.dragndrop.b bVar) {
        if (view instanceof ButtonDropTarget) {
            ButtonDropTarget buttonDropTarget = (ButtonDropTarget) view;
            buttonDropTarget.setDropTargetBar(this);
            bVar.a((b.a) buttonDropTarget);
            bVar.b((m) buttonDropTarget);
            return;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
                a(viewGroup.getChildAt(childCount), bVar);
            }
        }
    }

    private void W(boolean z) {
        if (this.wx != z) {
            this.wx = z;
            if (this.wy != null) {
                this.wy.cancel();
                this.wy = null;
            }
            float f = this.wx ? 1.0f : 0.0f;
            if (Float.compare(getAlpha(), f) != 0) {
                setVisibility(0);
                this.wy = animate().alpha(f).setInterpolator(wu).setDuration(175L).withEndAction(this.wv);
            }
        }
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void a(m.a aVar, com.android.launcher3.dragndrop.d dVar) {
        W(true);
    }

    protected void ir() {
        this.ww = true;
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void hk() {
        if (!this.ww) {
            W(false);
        } else {
            this.ww = false;
        }
    }
}
