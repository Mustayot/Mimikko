package com.bumptech.glide;

import android.content.Context;
import android.content.ContextWrapper;
import android.os.Handler;
import android.os.Looper;
import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.widget.ImageView;
import def.mi;
import def.qr;
import def.qy;
import java.util.Map;

/* compiled from: GlideContext.java */
/* loaded from: classes.dex */
public class f extends ContextWrapper {

    @VisibleForTesting
    static final m<?, ?> auI = new c();
    private final int auD;
    private final com.bumptech.glide.request.g auE;
    private final qr auJ;
    private final com.bumptech.glide.load.engine.i aun;
    private final j aus;
    private final mi aut;
    private final Map<Class<?>, m<?, ?>> auy;
    private final Handler mainHandler;

    public f(@NonNull Context context, @NonNull mi miVar, @NonNull j jVar, @NonNull qr qrVar, @NonNull com.bumptech.glide.request.g gVar, @NonNull Map<Class<?>, m<?, ?>> map, @NonNull com.bumptech.glide.load.engine.i iVar, int i) {
        super(context.getApplicationContext());
        this.aut = miVar;
        this.aus = jVar;
        this.auJ = qrVar;
        this.auE = gVar;
        this.auy = map;
        this.aun = iVar;
        this.auD = i;
        this.mainHandler = new Handler(Looper.getMainLooper());
    }

    public com.bumptech.glide.request.g vP() {
        return this.auE;
    }

    @NonNull
    public <T> m<?, T> q(@NonNull Class<T> cls) {
        m<?, T> mVar = (m) this.auy.get(cls);
        if (mVar == null) {
            for (Map.Entry<Class<?>, m<?, ?>> entry : this.auy.entrySet()) {
                if (entry.getKey().isAssignableFrom(cls)) {
                    mVar = (m) entry.getValue();
                }
            }
        }
        return mVar == null ? (m<?, T>) auI : mVar;
    }

    @NonNull
    public <X> qy<ImageView, X> a(@NonNull ImageView imageView, @NonNull Class<X> cls) {
        return this.auJ.b(imageView, cls);
    }

    @NonNull
    public Handler vQ() {
        return this.mainHandler;
    }

    @NonNull
    public com.bumptech.glide.load.engine.i vR() {
        return this.aun;
    }

    @NonNull
    public j vO() {
        return this.aus;
    }

    public int getLogLevel() {
        return this.auD;
    }

    @NonNull
    public mi vI() {
        return this.aut;
    }
}
