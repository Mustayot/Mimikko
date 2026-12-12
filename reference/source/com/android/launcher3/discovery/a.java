package com.android.launcher3.discovery;

import android.content.ComponentName;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.android.launcher3.bb;
import com.android.launcher3.e;

/* compiled from: AppDiscoveryAppInfo.java */
/* loaded from: classes.dex */
public class a extends e {
    public final boolean TN;
    public final boolean TP;
    public final boolean TQ;
    public final float TR;
    public final long TT;

    @NonNull
    public final String TU;

    @NonNull
    public final Intent TV;

    @Nullable
    public final String TW;

    @NonNull
    public final Intent yr;

    public a(b bVar) {
        this.intent = bVar.TP ? bVar.yr : bVar.TV;
        this.title = bVar.title;
        this.zi = bVar.fC;
        this.pt = 0;
        this.zj = false;
        this.TP = bVar.TP;
        this.TQ = bVar.TQ;
        this.TR = bVar.TX;
        this.TN = true;
        this.TU = bVar.TU != null ? bVar.TU : "";
        this.TW = bVar.TY;
        this.componentName = new ComponentName(bVar.packageName, "");
        this.TV = bVar.TV;
        this.yr = bVar.yr;
        this.TT = bVar.TT;
        this.ze = 1;
    }

    @Override // com.android.launcher3.e, com.mimikko.mimikkoui.launcher3.customization.apphider.b
    public bb gI() {
        if (!pe()) {
            throw new RuntimeException("DnD is currently not supported for discovered store apps");
        }
        return super.gI();
    }

    public boolean pe() {
        return this.TP;
    }
}
