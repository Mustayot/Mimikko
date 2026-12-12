package com.android.launcher3.dynamicui;

import android.content.Context;
import android.support.annotation.Nullable;
import android.support.v4.graphics.ColorUtils;
import android.support.v7.graphics.Palette;
import android.util.Log;
import com.android.launcher3.bf;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;

/* compiled from: ExtractedColors.java */
/* loaded from: classes.dex */
public class b {
    private static final String TAG = "ExtractedColors";
    public static final int XA = 4;
    public static final int XB = 5;
    private static final int XC = 3;
    private static final int[] XD = {XC, 1090519039, -16777216, -3355444, -16777216, -16777216};
    private static final String XE = ",";
    public static final int Xu = -1;
    public static final int Xv = -16777216;
    public static final int Xw = 0;
    public static final int Xx = 1;
    public static final int Xy = 2;
    public static final int Xz = 3;
    private final ArrayList<a> mListeners = new ArrayList<>();
    private final int[] mColors = Arrays.copyOf(XD, XD.length);

    /* compiled from: ExtractedColors.java */
    public interface a {
        void iT();
    }

    public void H(int i, int i2) {
        if (i > 0 && i < this.mColors.length) {
            this.mColors[i] = i2;
            return;
        }
        Log.e(TAG, "Attempted to set a color at an invalid index " + i);
    }

    String pM() {
        StringBuilder sb = new StringBuilder();
        for (int i : this.mColors) {
            sb.append(i);
            sb.append(XE);
        }
        return sb.toString();
    }

    public void au(Context context) {
        String[] split = bf.getPrefs(context).getString(c.XF, XC + "").split(XE);
        if (split.length == XD.length) {
            if (Integer.parseInt(split[0]) == XC) {
                for (int i = 0; i < this.mColors.length; i++) {
                    this.mColors[i] = Integer.parseInt(split[i]);
                }
                return;
            }
        }
        c.aw(context);
    }

    public int getColor(int i) {
        return this.mColors[i];
    }

    public void a(Palette palette) {
        int i;
        if (palette != null && c.d(palette)) {
            i = ColorUtils.setAlphaComponent(-16777216, 30);
        } else if (palette != null && c.e(palette)) {
            i = ColorUtils.setAlphaComponent(-1, 45);
        } else {
            i = XD[1];
        }
        H(1, i);
    }

    public void b(Palette palette) {
        H(2, c.d(palette) ? -1 : -16777216);
    }

    public void c(@Nullable Palette palette) {
        int i = XD[3];
        if (palette != null) {
            i = palette.getVibrantColor(i);
        }
        H(3, i);
    }

    public void a(a aVar) {
        this.mListeners.add(aVar);
    }

    public void pN() {
        Iterator<a> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().iT();
        }
    }
}
