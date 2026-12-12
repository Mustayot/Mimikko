package com.jungle.mediaplayer.base;

import android.app.Activity;
import android.content.Context;
import android.provider.Settings;
import android.view.OrientationEventListener;
import java.lang.ref.WeakReference;

/* compiled from: ScreenOrientationSwitcher.java */
/* loaded from: classes.dex */
public class f extends OrientationEventListener {
    private static final long bqD = 3000;
    private boolean bqE;
    private int bqF;
    private long bqG;
    private boolean bqH;
    private a bqI;
    private WeakReference<Context> mContextRef;

    /* compiled from: ScreenOrientationSwitcher.java */
    public interface a {
        void hs(int i);
    }

    public f(Context context) {
        super(context);
        this.bqE = false;
        this.bqF = -1;
        this.bqG = 0L;
        this.bqH = true;
        this.mContextRef = new WeakReference<>(context);
    }

    public f(Context context, int i) {
        super(context, i);
        this.bqE = false;
        this.bqF = -1;
        this.bqG = 0L;
        this.bqH = true;
        this.mContextRef = new WeakReference<>(context);
    }

    public void a(a aVar) {
        this.bqI = aVar;
    }

    public int PO() {
        return this.bqF;
    }

    public void setEnableAutoRotation(boolean z) {
        this.bqH = z;
    }

    private boolean PP() {
        int i;
        Context context = this.mContextRef.get();
        if (context == null) {
            return false;
        }
        try {
            i = Settings.System.getInt(context.getContentResolver(), "accelerometer_rotation");
        } catch (Settings.SettingNotFoundException e) {
            e.printStackTrace();
            i = 0;
        }
        return i == 1;
    }

    @Override // android.view.OrientationEventListener
    public void onOrientationChanged(int i) {
        Context context;
        int i2;
        if (this.bqH && (context = this.mContextRef.get()) != null && (context instanceof Activity)) {
            long currentTimeMillis = System.currentTimeMillis();
            if (currentTimeMillis - this.bqG > bqD) {
                this.bqE = PP();
                this.bqG = currentTimeMillis;
            }
            if (this.bqE && i != -1) {
                if (i > 350 || i < 10) {
                    i2 = 1;
                } else if (i > 80 && i < 100) {
                    i2 = 8;
                } else if (i <= 260 || i >= 280) {
                    return;
                } else {
                    i2 = 0;
                }
                if (i2 == this.bqF) {
                    return;
                }
                boolean z = this.bqF != -1;
                this.bqF = i2;
                if (z) {
                    if (this.bqI != null) {
                        this.bqI.hs(i2);
                    } else {
                        ((Activity) context).setRequestedOrientation(i2);
                    }
                }
            }
        }
    }
}
