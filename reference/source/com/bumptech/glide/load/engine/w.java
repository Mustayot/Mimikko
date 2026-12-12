package com.bumptech.glide.load.engine;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import def.rz;

/* compiled from: ResourceRecycler.java */
/* loaded from: classes.dex */
class w {
    private boolean aAN;
    private final Handler handler = new Handler(Looper.getMainLooper(), new a());

    w() {
    }

    void h(t<?> tVar) {
        rz.BF();
        if (this.aAN) {
            this.handler.obtainMessage(1, tVar).sendToTarget();
            return;
        }
        this.aAN = true;
        tVar.recycle();
        this.aAN = false;
    }

    /* compiled from: ResourceRecycler.java */
    private static final class a implements Handler.Callback {
        static final int aAO = 1;

        a() {
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what != 1) {
                return false;
            }
            ((t) message.obj).recycle();
            return true;
        }
    }
}
