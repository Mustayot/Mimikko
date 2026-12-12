package com.bumptech.glide.load.engine;

import android.support.annotation.NonNull;
import android.support.v4.util.Pools;
import com.bumptech.glide.load.engine.g;
import def.ls;
import def.rx;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* compiled from: LoadPath.java */
/* loaded from: classes.dex */
public class r<Data, ResourceType, Transcode> {
    private final List<? extends g<Data, ResourceType, Transcode>> aAE;
    private final Pools.Pool<List<Throwable>> azG;
    private final String azH;
    private final Class<Data> dataClass;

    public r(Class<Data> cls, Class<ResourceType> cls2, Class<Transcode> cls3, List<g<Data, ResourceType, Transcode>> list, Pools.Pool<List<Throwable>> pool) {
        this.dataClass = cls;
        this.azG = pool;
        this.aAE = (List) rx.c(list);
        this.azH = "Failed LoadPath{" + cls.getSimpleName() + "->" + cls2.getSimpleName() + "->" + cls3.getSimpleName() + com.alipay.sdk.util.i.d;
    }

    public t<Transcode> a(ls<Data> lsVar, @NonNull com.bumptech.glide.load.g gVar, int i, int i2, g.a<ResourceType> aVar) throws o {
        List<Throwable> list = (List) rx.checkNotNull(this.azG.acquire());
        try {
            return a(lsVar, gVar, i, i2, aVar, list);
        } finally {
            this.azG.release(list);
        }
    }

    private t<Transcode> a(ls<Data> lsVar, @NonNull com.bumptech.glide.load.g gVar, int i, int i2, g.a<ResourceType> aVar, List<Throwable> list) throws o {
        int size = this.aAE.size();
        t<Transcode> tVar = null;
        for (int i3 = 0; i3 < size; i3++) {
            try {
                tVar = this.aAE.get(i3).a(lsVar, i, i2, gVar, aVar);
            } catch (o e) {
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

    public Class<Data> wW() {
        return this.dataClass;
    }

    public String toString() {
        return "LoadPath{decodePaths=" + Arrays.toString(this.aAE.toArray()) + '}';
    }
}
