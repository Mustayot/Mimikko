package com.mimikko.mimikkoui.launcher3.customization.shadowlayer;

import android.util.Log;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: ShadowLayerManager.java */
/* loaded from: classes2.dex */
public class b {
    private static final String TAG = b.class.getCanonicalName();
    private static b crQ = new b();
    private List<c> crR = new ArrayList(2);

    private b() {
    }

    public static b alT() {
        return crQ;
    }

    public void a(c cVar) {
        if (cVar == null) {
            Log.e(TAG, "in register shadowLayerPresenter is null.");
        } else {
            this.crR.remove(cVar);
            this.crR.add(cVar);
        }
    }

    public void b(c cVar) {
        if (cVar == null) {
            Log.e(TAG, "in unregister shadowLayerPresenter is null.");
        } else {
            this.crR.remove(cVar);
        }
    }

    public void bc(float f) {
        Iterator<c> it = this.crR.iterator();
        while (it.hasNext()) {
            it.next().setAlpha(f);
        }
    }

    public void clear() {
        this.crR.clear();
    }
}
