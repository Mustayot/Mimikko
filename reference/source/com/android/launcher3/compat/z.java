package com.android.launcher3.compat;

import android.content.Context;
import android.support.annotation.Nullable;
import com.android.launcher3.bf;

/* compiled from: WallpaperManagerCompat.java */
/* loaded from: classes.dex */
public abstract class z {
    private static final Object Ss = new Object();
    private static z Tc;

    /* compiled from: WallpaperManagerCompat.java */
    public interface a {
        void a(y yVar, int i);
    }

    public abstract void a(a aVar);

    @Nullable
    public abstract y aX(int i);

    public static z aq(Context context) {
        z zVar;
        synchronized (Ss) {
            if (Tc == null) {
                Context applicationContext = context.getApplicationContext();
                if (bf.Jp) {
                    try {
                        Tc = new aa(applicationContext);
                    } catch (Throwable unused) {
                    }
                }
                if (Tc == null) {
                    Tc = new WallpaperManagerCompatVL(applicationContext);
                }
            }
            zVar = Tc;
        }
        return zVar;
    }
}
