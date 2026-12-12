package com.android.launcher3;

import android.annotation.TargetApi;
import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewDebug;
import android.view.ViewGroup;

/* loaded from: classes.dex */
public class LauncherRootView extends InsettableFrameLayout {
    private final Paint DA;

    @ViewDebug.ExportedProperty(category = "launcher")
    private boolean DB;

    @ViewDebug.ExportedProperty(category = "launcher")
    private int DC;

    @ViewDebug.ExportedProperty(category = "launcher")
    private int DD;
    private View DE;

    public LauncherRootView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.DA = new Paint(1);
        this.DA.setColor(-16777216);
        this.DA.setStyle(Paint.Style.FILL);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        if (getChildCount() > 0) {
            this.DE = getChildAt(0);
        }
        super.onFinishInflate();
    }

    @Override // android.view.View
    @TargetApi(23)
    protected boolean fitSystemWindows(Rect rect) {
        this.DB = (rect.right > 0 || rect.left > 0) && (!bf.Jt || ((ActivityManager) getContext().getSystemService(ActivityManager.class)).isLowRamDevice());
        if (this.DB) {
            this.DC = rect.left;
            this.DD = rect.right;
            rect = new Rect(0, rect.top, 0, rect.bottom);
        } else {
            this.DD = 0;
            this.DC = 0;
        }
        Launcher.S(getContext()).gX().X(3, this.DB ? 2 : 0);
        boolean z = !this.wg.equals(rect);
        setInsets(rect);
        if (this.DE != null) {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.DE.getLayoutParams();
            if (marginLayoutParams.leftMargin != this.DC || marginLayoutParams.rightMargin != this.DD) {
                marginLayoutParams.leftMargin = this.DC;
                marginLayoutParams.rightMargin = this.DD;
                this.DE.setLayoutParams(marginLayoutParams);
            }
        }
        if (z) {
            Launcher.S(getContext()).f(rect);
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (this.DB) {
            if (this.DD > 0) {
                canvas.drawRect(r0 - this.DD, 0.0f, getWidth(), getHeight(), this.DA);
            }
            if (this.DC > 0) {
                canvas.drawRect(0.0f, 0.0f, this.DC, getHeight(), this.DA);
            }
        }
    }
}
