package com.mimikko.mimikkoui.launcher3.customization.model;

import android.os.UserHandle;
import com.android.launcher3.ad;
import com.android.launcher3.compat.r;
import com.android.launcher3.model.m;

/* compiled from: MimikkoAllAppUpdatedTask.java */
/* loaded from: classes2.dex */
public class d extends m {
    private Runnable cqR;
    private Runnable cqS;

    d(int i, UserHandle userHandle, String... strArr) {
        super(i, userHandle, strArr);
    }

    public d(Runnable runnable, Runnable runnable2, String... strArr) {
        this(2, r.oY(), strArr);
        this.cqR = runnable;
        this.cqS = runnable2;
    }

    @Override // com.android.launcher3.model.m, com.android.launcher3.model.b
    public void a(ad adVar, com.android.launcher3.model.c cVar, com.android.launcher3.b bVar) {
        if (this.cqR != null) {
            this.acL.execute(this.cqR);
        }
        super.a(adVar, cVar, bVar);
        if (this.cqS != null) {
            this.acL.execute(this.cqS);
        }
    }

    protected void A(Runnable runnable) {
        this.acL.execute(runnable);
    }
}
