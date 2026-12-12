package com.android.launcher3.dynamicui;

import android.content.Context;
import android.util.Pair;
import com.android.launcher3.compat.y;
import com.android.launcher3.compat.z;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: WallpaperColorInfo.java */
/* loaded from: classes.dex */
public class d implements z.a {
    private static final Object Ss = new Object();
    private static final int XI = -1;
    private static d XJ;
    private int SZ;
    private final z XK;
    private final com.android.launcher3.dynamicui.a XL;
    private int XM;
    private boolean XN;
    private b XO;
    private boolean mIsDark;
    private final ArrayList<a> mListeners = new ArrayList<>();

    /* compiled from: WallpaperColorInfo.java */
    public interface a {
        void onExtractedColorsChanged(d dVar);
    }

    /* compiled from: WallpaperColorInfo.java */
    public interface b {
        void iS();
    }

    public static d az(Context context) {
        d dVar;
        synchronized (Ss) {
            if (XJ == null) {
                XJ = new d(context.getApplicationContext());
            }
            dVar = XJ;
        }
        return dVar;
    }

    private d(Context context) {
        this.XK = z.aq(context);
        this.XK.a(this);
        this.XL = com.android.launcher3.dynamicui.a.at(context);
        d(this.XK.aX(1));
    }

    public int pO() {
        return this.XM;
    }

    public int pa() {
        return this.SZ;
    }

    public boolean pP() {
        return this.mIsDark;
    }

    public boolean pQ() {
        return this.XN;
    }

    @Override // com.android.launcher3.compat.z.a
    public void a(y yVar, int i) {
        boolean z = true;
        if ((i & 1) != 0) {
            boolean z2 = this.mIsDark;
            boolean z3 = this.XN;
            d(yVar);
            if (z2 == this.mIsDark && z3 == this.XN) {
                z = false;
            }
            notifyChange(z);
        }
    }

    private void d(y yVar) {
        Pair<Integer, Integer> a2 = this.XL.a(yVar);
        if (a2 != null) {
            this.XM = ((Integer) a2.first).intValue();
            this.SZ = ((Integer) a2.second).intValue();
        } else {
            this.XM = -1;
            this.SZ = -1;
        }
        boolean z = false;
        this.XN = yVar != null && (yVar.pc() & 1) > 0;
        if (yVar != null && (yVar.pc() & 2) > 0) {
            z = true;
        }
        this.mIsDark = z;
    }

    public void a(b bVar) {
        this.XO = bVar;
    }

    public void a(a aVar) {
        this.mListeners.add(aVar);
    }

    public void b(a aVar) {
        this.mListeners.remove(aVar);
    }

    public void notifyChange(boolean z) {
        if (z) {
            if (this.XO != null) {
                this.XO.iS();
            }
        } else {
            Iterator<a> it = this.mListeners.iterator();
            while (it.hasNext()) {
                it.next().onExtractedColorsChanged(this);
            }
        }
    }
}
