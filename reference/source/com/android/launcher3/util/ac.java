package com.android.launcher3.util;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import com.android.launcher3.ba;
import com.android.launcher3.bf;

/* compiled from: Themes.java */
/* loaded from: classes.dex */
public class ac {
    public static int aT(@NonNull Context context) {
        if (bf.Jv) {
            return h(context, R.attr.colorAccent);
        }
        return h(context, ba.d.colorAccent);
    }

    public static int aU(@NonNull Context context) {
        if (bf.Jv) {
            return h(context, R.attr.colorPrimary);
        }
        return h(context, ba.d.colorPrimary);
    }

    public static int aV(@NonNull Context context) {
        if (bf.Jv) {
            return h(context, R.attr.colorPrimaryDark);
        }
        return h(context, ba.d.colorPrimaryDark);
    }

    public static int aW(@NonNull Context context) {
        if (bf.Jv) {
            return h(context, R.attr.colorControlHighlight);
        }
        return h(context, ba.d.colorControlHighlight);
    }

    public static int h(Context context, int i) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(new int[]{i});
        int color = obtainStyledAttributes.getColor(0, 0);
        obtainStyledAttributes.recycle();
        return color;
    }

    public static boolean i(Context context, int i) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(new int[]{i});
        boolean z = obtainStyledAttributes.getBoolean(0, false);
        obtainStyledAttributes.recycle();
        return z;
    }

    public static Drawable j(Context context, int i) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(new int[]{i});
        Drawable drawable = obtainStyledAttributes.getDrawable(0);
        obtainStyledAttributes.recycle();
        return drawable;
    }

    public static int k(Context context, int i) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(new int[]{i});
        float f = obtainStyledAttributes.getFloat(0, 0.0f);
        obtainStyledAttributes.recycle();
        return (int) ((f * 255.0f) + 0.5f);
    }

    public static void a(int i, ColorMatrix colorMatrix) {
        colorMatrix.setScale(Color.red(i) / 255.0f, Color.green(i) / 255.0f, Color.blue(i) / 255.0f, Color.alpha(i) / 255.0f);
    }
}
