package com.android.launcher3.pageindicators;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.util.AttributeSet;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;

/* loaded from: classes.dex */
public class PageIndicatorCaretLandscape extends PageIndicator {
    public PageIndicatorCaretLandscape(Context context) {
        this(context, null);
    }

    public PageIndicatorCaretLandscape(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public PageIndicatorCaretLandscape(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(ba.g.all_apps_caret_size);
        a aVar = new a(context);
        aVar.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
        setCaretDrawable(aVar);
        Launcher S = Launcher.S(context);
        setOnClickListener(S);
        setOnFocusChangeListener(S.AF);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Rect bounds = getCaretDrawable().getBounds();
        int save = canvas.save();
        canvas.translate((getWidth() - bounds.width()) / 2, getHeight() - bounds.height());
        canvas.restoreToCount(save);
    }
}
