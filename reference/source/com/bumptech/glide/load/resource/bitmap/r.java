package com.bumptech.glide.load.resource.bitmap;

import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Build;
import android.util.Log;
import com.bumptech.glide.load.DecodeFormat;
import java.io.File;

/* compiled from: HardwareConfigState.java */
/* loaded from: classes.dex */
final class r {
    private static final int aFr = 128;
    private static final File aFs = new File("/proc/self/fd");
    private static final int aFt = 50;
    private static final int aFu = 700;
    private static volatile r aFx;
    private volatile int aFv;
    private volatile boolean aFw = true;

    static r zl() {
        if (aFx == null) {
            synchronized (r.class) {
                if (aFx == null) {
                    aFx = new r();
                }
            }
        }
        return aFx;
    }

    private r() {
    }

    @TargetApi(26)
    boolean a(int i, int i2, BitmapFactory.Options options, DecodeFormat decodeFormat, boolean z, boolean z2) {
        if (!z || Build.VERSION.SDK_INT < 26 || decodeFormat == DecodeFormat.PREFER_ARGB_8888_DISALLOW_HARDWARE || z2) {
            return false;
        }
        boolean z3 = i >= 128 && i2 >= 128 && zm();
        if (z3) {
            options.inPreferredConfig = Bitmap.Config.HARDWARE;
            options.inMutable = false;
        }
        return z3;
    }

    private synchronized boolean zm() {
        int i = this.aFv + 1;
        this.aFv = i;
        if (i >= 50) {
            this.aFv = 0;
            int length = aFs.list().length;
            this.aFw = length < aFu;
            if (!this.aFw && Log.isLoggable("Downsampler", 5)) {
                Log.w("Downsampler", "Excluding HARDWARE bitmap config because we're over the file descriptor limit, file descriptors " + length + ", limit " + aFu);
            }
        }
        return this.aFw;
    }
}
