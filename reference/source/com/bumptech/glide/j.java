package com.bumptech.glide;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.util.Pools;
import com.bumptech.glide.load.ImageHeaderParser;
import com.bumptech.glide.load.engine.r;
import com.bumptech.glide.load.engine.t;
import def.ls;
import def.lt;
import def.od;
import def.oe;
import def.of;
import def.pu;
import def.pv;
import def.qd;
import def.qe;
import def.qf;
import def.qg;
import def.qh;
import def.qi;
import def.sb;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* compiled from: Registry.java */
/* loaded from: classes.dex */
public class j {
    public static final String auY = "Gif";
    public static final String auZ = "Bitmap";
    public static final String ava = "BitmapDrawable";
    private static final String avb = "legacy_prepend_all";
    private static final String avc = "legacy_append";
    private final qg avk = new qg();
    private final qf avl = new qf();
    private final Pools.Pool<List<Throwable>> avm = sb.BJ();
    private final of avd = new of(this.avm);
    private final qd ave = new qd();
    private final qh avf = new qh();
    private final qi avg = new qi();
    private final lt avh = new lt();
    private final pv avi = new pv();
    private final qe avj = new qe();

    public j() {
        y(Arrays.asList(auY, auZ, ava));
    }

    @NonNull
    @Deprecated
    public <Data> j a(@NonNull Class<Data> cls, @NonNull com.bumptech.glide.load.a<Data> aVar) {
        return b(cls, aVar);
    }

    @NonNull
    public <Data> j b(@NonNull Class<Data> cls, @NonNull com.bumptech.glide.load.a<Data> aVar) {
        this.ave.d(cls, aVar);
        return this;
    }

    @NonNull
    public <Data> j c(@NonNull Class<Data> cls, @NonNull com.bumptech.glide.load.a<Data> aVar) {
        this.ave.e(cls, aVar);
        return this;
    }

    @NonNull
    public <Data, TResource> j a(@NonNull Class<Data> cls, @NonNull Class<TResource> cls2, @NonNull com.bumptech.glide.load.h<Data, TResource> hVar) {
        a(avc, cls, cls2, hVar);
        return this;
    }

    @NonNull
    public <Data, TResource> j a(@NonNull String str, @NonNull Class<Data> cls, @NonNull Class<TResource> cls2, @NonNull com.bumptech.glide.load.h<Data, TResource> hVar) {
        this.avf.a(str, hVar, cls, cls2);
        return this;
    }

    @NonNull
    public <Data, TResource> j b(@NonNull Class<Data> cls, @NonNull Class<TResource> cls2, @NonNull com.bumptech.glide.load.h<Data, TResource> hVar) {
        b(avb, cls, cls2, hVar);
        return this;
    }

    @NonNull
    public <Data, TResource> j b(@NonNull String str, @NonNull Class<Data> cls, @NonNull Class<TResource> cls2, @NonNull com.bumptech.glide.load.h<Data, TResource> hVar) {
        this.avf.b(str, hVar, cls, cls2);
        return this;
    }

    @NonNull
    public final j y(@NonNull List<String> list) {
        ArrayList arrayList = new ArrayList(list);
        arrayList.add(0, avb);
        arrayList.add(avc);
        this.avf.B(arrayList);
        return this;
    }

    @NonNull
    @Deprecated
    public <TResource> j a(@NonNull Class<TResource> cls, @NonNull com.bumptech.glide.load.i<TResource> iVar) {
        return b((Class) cls, (com.bumptech.glide.load.i) iVar);
    }

    @NonNull
    public <TResource> j b(@NonNull Class<TResource> cls, @NonNull com.bumptech.glide.load.i<TResource> iVar) {
        this.avg.d(cls, iVar);
        return this;
    }

    @NonNull
    public <TResource> j c(@NonNull Class<TResource> cls, @NonNull com.bumptech.glide.load.i<TResource> iVar) {
        this.avg.e(cls, iVar);
        return this;
    }

    @NonNull
    public j a(@NonNull ls.a<?> aVar) {
        this.avh.b(aVar);
        return this;
    }

    @NonNull
    public <TResource, Transcode> j a(@NonNull Class<TResource> cls, @NonNull Class<Transcode> cls2, @NonNull pu<TResource, Transcode> puVar) {
        this.avi.b(cls, cls2, puVar);
        return this;
    }

    @NonNull
    public j a(@NonNull ImageHeaderParser imageHeaderParser) {
        this.avj.b(imageHeaderParser);
        return this;
    }

    @NonNull
    public <Model, Data> j a(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<Model, Data> oeVar) {
        this.avd.d(cls, cls2, oeVar);
        return this;
    }

    @NonNull
    public <Model, Data> j b(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<Model, Data> oeVar) {
        this.avd.e(cls, cls2, oeVar);
        return this;
    }

    @NonNull
    public <Model, Data> j c(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar) {
        this.avd.f(cls, cls2, oeVar);
        return this;
    }

    @Nullable
    public <Data, TResource, Transcode> r<Data, TResource, Transcode> a(@NonNull Class<Data> cls, @NonNull Class<TResource> cls2, @NonNull Class<Transcode> cls3) {
        r<Data, TResource, Transcode> d2 = this.avl.d(cls, cls2, cls3);
        if (this.avl.a(d2)) {
            return null;
        }
        if (d2 == null) {
            List<com.bumptech.glide.load.engine.g<Data, TResource, Transcode>> b2 = b(cls, cls2, cls3);
            d2 = b2.isEmpty() ? null : new r<>(cls, cls2, cls3, b2, this.avm);
            this.avl.a(cls, cls2, cls3, d2);
        }
        return d2;
    }

    @NonNull
    private <Data, TResource, Transcode> List<com.bumptech.glide.load.engine.g<Data, TResource, Transcode>> b(@NonNull Class<Data> cls, @NonNull Class<TResource> cls2, @NonNull Class<Transcode> cls3) {
        ArrayList arrayList = new ArrayList();
        for (Class cls4 : this.avf.i(cls, cls2)) {
            for (Class cls5 : this.avi.f(cls4, cls3)) {
                arrayList.add(new com.bumptech.glide.load.engine.g(cls, cls4, cls5, this.avf.h(cls, cls4), this.avi.e(cls4, cls5), this.avm));
            }
        }
        return arrayList;
    }

    @NonNull
    public <Model, TResource, Transcode> List<Class<?>> c(@NonNull Class<Model> cls, @NonNull Class<TResource> cls2, @NonNull Class<Transcode> cls3) {
        List<Class<?>> g = this.avk.g(cls, cls2);
        if (g == null) {
            g = new ArrayList<>();
            Iterator<Class<?>> it = this.avd.x(cls).iterator();
            while (it.hasNext()) {
                for (Class<?> cls4 : this.avf.i(it.next(), cls2)) {
                    if (!this.avi.f(cls4, cls3).isEmpty() && !g.contains(cls4)) {
                        g.add(cls4);
                    }
                }
            }
            this.avk.a(cls, cls2, Collections.unmodifiableList(g));
        }
        return g;
    }

    public boolean a(@NonNull t<?> tVar) {
        return this.avg.D(tVar.xV()) != null;
    }

    @NonNull
    public <X> com.bumptech.glide.load.i<X> b(@NonNull t<X> tVar) throws d {
        com.bumptech.glide.load.i<X> D = this.avg.D(tVar.xV());
        if (D != null) {
            return D;
        }
        throw new d(tVar.xV());
    }

    @NonNull
    public <X> com.bumptech.glide.load.a<X> z(@NonNull X x) throws e {
        com.bumptech.glide.load.a<X> C = this.ave.C(x.getClass());
        if (C != null) {
            return C;
        }
        throw new e(x.getClass());
    }

    @NonNull
    public <X> ls<X> A(@NonNull X x) {
        return this.avh.H(x);
    }

    @NonNull
    public <Model> List<od<Model, ?>> B(@NonNull Model model) {
        List<od<Model, ?>> B = this.avd.B(model);
        if (B.isEmpty()) {
            throw new c(model);
        }
        return B;
    }

    @NonNull
    public List<ImageHeaderParser> vS() {
        List<ImageHeaderParser> Ab = this.avj.Ab();
        if (Ab.isEmpty()) {
            throw new b();
        }
        return Ab;
    }

    /* compiled from: Registry.java */
    public static class c extends a {
        public c(@NonNull Object obj) {
            super("Failed to find any ModelLoaders for model: " + obj);
        }

        public c(@NonNull Class<?> cls, @NonNull Class<?> cls2) {
            super("Failed to find any ModelLoaders for model: " + cls + " and data: " + cls2);
        }
    }

    /* compiled from: Registry.java */
    public static class d extends a {
        public d(@NonNull Class<?> cls) {
            super("Failed to find result encoder for resource class: " + cls + ", you may need to consider registering a new Encoder for the requested type or DiskCacheStrategy.DATA/DiskCacheStrategy.NONE if caching your transformed resource is unnecessary.");
        }
    }

    /* compiled from: Registry.java */
    public static class e extends a {
        public e(@NonNull Class<?> cls) {
            super("Failed to find source encoder for data class: " + cls);
        }
    }

    /* compiled from: Registry.java */
    public static class a extends RuntimeException {
        public a(@NonNull String str) {
            super(str);
        }
    }

    /* compiled from: Registry.java */
    public static final class b extends a {
        public b() {
            super("Failed to find image header parser.");
        }
    }
}
