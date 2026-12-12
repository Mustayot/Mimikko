package com.kyleduo.switchbutton;

import android.content.res.ColorStateList;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* compiled from: ColorUtils.java */
/* loaded from: classes.dex */
public class b {
    private static final int bsT = 16842910;
    private static final int bsU = 16842912;
    private static final int bsV = 16842919;

    static ColorStateList hz(int i) {
        int i2 = i - (-1728053248);
        return new ColorStateList(new int[][]{new int[]{-16842910, 16842912}, new int[]{-16842910}, new int[]{16842919, -16842912}, new int[]{16842919, 16842912}, new int[]{16842912}, new int[]{-16842912}}, new int[]{i - (-1442840576), -4539718, i2, i2, i | (-16777216), -1118482});
    }

    static ColorStateList hA(int i) {
        int i2 = i - (-805306368);
        return new ColorStateList(new int[][]{new int[]{-16842910, 16842912}, new int[]{-16842910}, new int[]{16842912, 16842919}, new int[]{-16842912, 16842919}, new int[]{16842912}, new int[]{-16842912}}, new int[]{i - (-520093696), CommonNetImpl.FLAG_AUTH, i2, CommonNetImpl.FLAG_SHARE, i2, CommonNetImpl.FLAG_SHARE});
    }
}
