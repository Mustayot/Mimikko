package com.mimikko.mimikkoui.photo_process.album.statusview;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;
import def.bbg;

/* loaded from: classes2.dex */
public class StatusView extends View {
    private static boolean cEL = false;
    private static int cEO;
    private static int clB;

    private static void bO(View view) {
        if (cEL) {
            return;
        }
        cEL = true;
        Context context = view.getContext();
        clB = context.getResources().getDisplayMetrics().widthPixels;
        try {
            Class<?> cls = Class.forName("com.android.internal.R$dimen");
            cEO = context.getResources().getDimensionPixelSize(Integer.parseInt(cls.getField("status_bar_height").get(cls.newInstance()).toString()));
        } catch (Throwable unused) {
            Rect rect = new Rect();
            bP(view).getWindowVisibleDisplayFrame(rect);
            cEO = rect.top;
        }
    }

    private static View bP(View view) {
        Object parent = view.getParent();
        return parent != null ? bP((View) parent) : view;
    }

    public StatusView(Context context) {
        this(context, null, 0);
    }

    public StatusView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public StatusView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        View findViewById;
        bO(this);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, bbg.p.StatusView);
        int i2 = obtainStyledAttributes.getInt(bbg.p.StatusView_fitsView, -1);
        obtainStyledAttributes.recycle();
        if (i2 == -1 || (findViewById = bP(this).findViewById(i2)) == null || Build.VERSION.SDK_INT >= 21 || Build.VERSION.SDK_INT <= 14) {
            return;
        }
        findViewById.setFitsSystemWindows(true);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        if (Build.VERSION.SDK_INT >= 21) {
            setMeasuredDimension(clB, cEO);
        } else {
            setMeasuredDimension(0, 0);
            setVisibility(8);
        }
    }
}
