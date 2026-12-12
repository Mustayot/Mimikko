package com.jungle.mediaplayer.recorder;

import android.content.Context;

/* compiled from: BaseAudioRecorder.java */
/* loaded from: classes.dex */
public abstract class a {
    protected String brr;
    protected RecorderListener brs;
    protected b brt;

    public abstract boolean Qr();

    public abstract boolean Qs();

    public abstract boolean bv(Context context);

    public abstract void destroy();

    public a(RecorderListener recorderListener, b bVar) {
        this.brs = recorderListener;
        this.brt = bVar;
    }

    public void a(RecorderListener recorderListener) {
        this.brs = recorderListener;
    }

    public void setOutputFile(String str) {
        this.brr = str;
    }

    public String Qq() {
        return this.brr;
    }
}
