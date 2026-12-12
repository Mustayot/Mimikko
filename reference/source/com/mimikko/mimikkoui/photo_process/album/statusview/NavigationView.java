package com.mimikko.mimikkoui.photo_process.album.statusview;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Point;
import android.os.Build;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.View;
import android.view.WindowManager;
import def.bbg;

/* loaded from: classes2.dex */
public class NavigationView extends View {
    private static boolean cEL = false;
    private static int cEM;
    private static int clB;

    private static void bO(View view) {
        if (cEL) {
            return;
        }
        cEL = true;
        Context context = view.getContext();
        clB = context.getResources().getDisplayMetrics().widthPixels;
        Display defaultDisplay = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        try {
            defaultDisplay.getClass().getMethod("getRealMetrics", DisplayMetrics.class).invoke(defaultDisplay, displayMetrics);
            cEM = displayMetrics.heightPixels - b(defaultDisplay);
        } catch (Exception unused) {
        }
    }

    private static int b(Display display) {
        if (Build.VERSION.SDK_INT >= 13) {
            Point point = new Point();
            display.getSize(point);
            return point.y;
        }
        return display.getHeight();
    }

    private static View bP(View view) {
        Object parent = view.getParent();
        return parent != null ? bP((View) parent) : view;
    }

    public NavigationView(Context context) {
        this(context, null, 0);
    }

    public NavigationView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public NavigationView(Context context, AttributeSet attributeSet, int i) {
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
            setMeasuredDimension(clB, cEM);
        } else {
            setMeasuredDimension(0, 0);
            setVisibility(8);
        }
    }
}
