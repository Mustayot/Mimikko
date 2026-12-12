package com.android.launcher3.discovery;

import android.content.Intent;
import android.graphics.Bitmap;

/* compiled from: AppDiscoveryItem.java */
/* loaded from: classes.dex */
public class b {
    public final boolean TP;
    public final boolean TQ;
    public final long TT;
    public final String TU;
    public final Intent TV;
    public final float TX;
    public final String TY;
    public final Bitmap fC;
    public final String packageName;
    public final CharSequence title;
    public final Intent yr;

    public b(String str, boolean z, boolean z2, float f, long j, CharSequence charSequence, String str2, Bitmap bitmap, String str3, Intent intent, Intent intent2) {
        this.packageName = str;
        this.TP = z;
        this.TQ = z2;
        this.TX = f;
        this.TT = j;
        this.yr = intent;
        this.TV = intent2;
        this.title = charSequence;
        this.TU = str2;
        this.TY = str3;
        this.fC = bitmap;
    }
}
