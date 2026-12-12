package com.bumptech.glide.load.engine;

import android.support.annotation.NonNull;
import android.support.v4.util.Pools;
import android.util.Log;
import def.ls;
import def.pu;
import def.rx;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/* compiled from: DecodePath.java */
/* loaded from: classes.dex */
public class g<DataType, ResourceType, Transcode> {
    private static final String TAG = "DecodePath";
    private final List<? extends com.bumptech.glide.load.h<DataType, ResourceType>> azE;
    private final pu<ResourceType, Transcode> azF;
    private final Pools.Pool<List<Throwable>> azG;
    private final String azH;
    private final Class<DataType> dataClass;

    /* compiled from: DecodePath.java */
    interface a<ResourceType> {
        @NonNull
        t<ResourceType> c(@NonNull t<ResourceType> tVar);
    }

    public g(Class<DataType> cls, Class<ResourceType> cls2, Class<Transcode> cls3, List<? extends com.bumptech.glide.load.h<DataType, ResourceType>> list, pu<ResourceType, Transcode> puVar, Pools.Pool<List<Throwable>> pool) {
        this.dataClass = cls;
        this.azE = list;
        this.azF = puVar;
        this.azG = pool;
        this.azH = "Failed DecodePath{" + cls.getSimpleName() + "->" + cls2.getSimpleName() + "->" + cls3.getSimpleName() + com.alipay.sdk.util.i.d;
    }

    public t<Transcode> a(ls<DataType> lsVar, int i, int i2, @NonNull com.bumptech.glide.load.g gVar, a<ResourceType> aVar) throws o {
        return this.azF.a(aVar.c(a(lsVar, i, i2, gVar)), gVar);
    }

    @NonNull
    private t<ResourceType> a(ls<DataType> lsVar, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) throws o {
        List<Throwable> list = (List) rx.checkNotNull(this.azG.acquire());
        try {
            return a(lsVar, i, i2, gVar, list);
        } finally {
            this.azG.release(list);
        }
    }

    @NonNull
    private t<ResourceType> a(ls<DataType> lsVar, int i, int i2, @NonNull com.bumptech.glide.load.g gVar, List<Throwable> list) throws o {
        int size = this.azE.size();
        t<ResourceType> tVar = null;
        for (int i3 = 0; i3 < size; i3++) {
            com.bumptech.glide.load.h<DataType, ResourceType> hVar = this.azE.get(i3);
            try {
                if (hVar.a(lsVar.wZ(), gVar)) {
                    tVar = hVar.a(lsVar.wZ(), i, i2, gVar);
                }
            } catch (IOException | OutOfMemoryError | RuntimeException e) {
                if (Log.isLoggable(TAG, 2)) {
                    Log.v(TAG, "Failed to decode data for " + hVar, e);
                }
                list.add(e);
            }
            if (tVar != null) {
                break;
            }
        }
        if (tVar != null) {
            return tVar;
        }
        throw new o(this.azH, new ArrayList(list));
    }

    public String toString() {
        return "DecodePath{ dataClass=" + this.dataClass + ", decoders=" + this.azE + ", transcoder=" + this.azF + '}';
    }
}
