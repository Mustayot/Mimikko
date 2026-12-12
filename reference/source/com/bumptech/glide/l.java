package com.bumptech.glide;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.support.annotation.CheckResult;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RawRes;
import android.view.View;
import com.bumptech.glide.manager.c;
import com.bumptech.glide.manager.o;
import def.pi;
import def.qw;
import def.qy;
import def.re;
import def.rz;
import java.io.File;
import java.net.URL;
import java.util.Iterator;

/* compiled from: RequestManager.java */
/* loaded from: classes.dex */
public class l implements h<k<Drawable>>, com.bumptech.glide.manager.i {
    private static final com.bumptech.glide.request.g avC = com.bumptech.glide.request.g.E(Bitmap.class).AE();
    private static final com.bumptech.glide.request.g avD = com.bumptech.glide.request.g.E(pi.class).AE();
    private static final com.bumptech.glide.request.g avn = com.bumptech.glide.request.g.a(com.bumptech.glide.load.engine.h.azK).c(Priority.LOW).bn(true);
    protected final d aul;
    final com.bumptech.glide.manager.h avE;
    private final com.bumptech.glide.manager.m avF;
    private final com.bumptech.glide.manager.l avG;
    private final o avH;
    private final Runnable avI;
    private final com.bumptech.glide.manager.c avJ;
    private com.bumptech.glide.request.g avp;
    protected final Context context;
    private final Handler mainHandler;

    public l(@NonNull d dVar, @NonNull com.bumptech.glide.manager.h hVar, @NonNull com.bumptech.glide.manager.l lVar, @NonNull Context context) {
        this(dVar, hVar, lVar, new com.bumptech.glide.manager.m(), dVar.vJ(), context);
    }

    l(d dVar, com.bumptech.glide.manager.h hVar, com.bumptech.glide.manager.l lVar, com.bumptech.glide.manager.m mVar, com.bumptech.glide.manager.d dVar2, Context context) {
        this.avH = new o();
        this.avI = new Runnable() { // from class: com.bumptech.glide.l.1
            @Override // java.lang.Runnable
            public void run() {
                l.this.avE.a(l.this);
            }
        };
        this.mainHandler = new Handler(Looper.getMainLooper());
        this.aul = dVar;
        this.avE = hVar;
        this.avG = lVar;
        this.avF = mVar;
        this.context = context;
        this.avJ = dVar2.a(context.getApplicationContext(), new b(mVar));
        if (rz.BI()) {
            this.mainHandler.post(this.avI);
        } else {
            hVar.a(this);
        }
        hVar.a(this.avJ);
        c(dVar.vK().vP());
        dVar.a(this);
    }

    protected void c(@NonNull com.bumptech.glide.request.g gVar) {
        this.avp = gVar.clone().AF();
    }

    private void d(@NonNull com.bumptech.glide.request.g gVar) {
        this.avp = this.avp.g(gVar);
    }

    @NonNull
    public l e(@NonNull com.bumptech.glide.request.g gVar) {
        d(gVar);
        return this;
    }

    @NonNull
    public l f(@NonNull com.bumptech.glide.request.g gVar) {
        c(gVar);
        return this;
    }

    public boolean isPaused() {
        rz.BF();
        return this.avF.isPaused();
    }

    public void vY() {
        rz.BF();
        this.avF.vY();
    }

    public void vZ() {
        rz.BF();
        this.avF.vZ();
    }

    public void wa() {
        rz.BF();
        vY();
        Iterator<l> it = this.avG.zP().iterator();
        while (it.hasNext()) {
            it.next().vY();
        }
    }

    public void wb() {
        rz.BF();
        this.avF.wb();
    }

    public void wc() {
        rz.BF();
        wb();
        Iterator<l> it = this.avG.zP().iterator();
        while (it.hasNext()) {
            it.next().wb();
        }
    }

    @Override // com.bumptech.glide.manager.i
    public void onStart() {
        wb();
        this.avH.onStart();
    }

    @Override // com.bumptech.glide.manager.i
    public void onStop() {
        vY();
        this.avH.onStop();
    }

    @Override // com.bumptech.glide.manager.i
    public void onDestroy() {
        this.avH.onDestroy();
        Iterator<qw<?>> it = this.avH.getAll().iterator();
        while (it.hasNext()) {
            d(it.next());
        }
        this.avH.clear();
        this.avF.zW();
        this.avE.b(this);
        this.avE.b(this.avJ);
        this.mainHandler.removeCallbacks(this.avI);
        this.aul.b(this);
    }

    @CheckResult
    @NonNull
    public k<Bitmap> wd() {
        return r(Bitmap.class).b(avC);
    }

    @CheckResult
    @NonNull
    public k<pi> we() {
        return r(pi.class).b(avD);
    }

    @CheckResult
    @NonNull
    public k<Drawable> wf() {
        return r(Drawable.class);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: l, reason: merged with bridge method [inline-methods] */
    public k<Drawable> k(@Nullable Bitmap bitmap) {
        return wf().k(bitmap);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public k<Drawable> f(@Nullable Drawable drawable) {
        return wf().f(drawable);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: aP, reason: merged with bridge method [inline-methods] */
    public k<Drawable> aO(@Nullable String str) {
        return wf().aO(str);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public k<Drawable> f(@Nullable Uri uri) {
        return wf().f(uri);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: h, reason: merged with bridge method [inline-methods] */
    public k<Drawable> g(@Nullable File file) {
        return wf().g(file);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public k<Drawable> b(@RawRes @DrawableRes @Nullable Integer num) {
        return wf().b(num);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @Deprecated
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public k<Drawable> a(@Nullable URL url) {
        return wf().a(url);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public k<Drawable> o(@Nullable byte[] bArr) {
        return wf().o(bArr);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: C, reason: merged with bridge method [inline-methods] */
    public k<Drawable> y(@Nullable Object obj) {
        return wf().y(obj);
    }

    @CheckResult
    @NonNull
    public k<File> wg() {
        return r(File.class).b(avn);
    }

    @CheckResult
    @NonNull
    public k<File> E(@Nullable Object obj) {
        return wg().y(obj);
    }

    @CheckResult
    @NonNull
    public k<File> wh() {
        return r(File.class).b(com.bumptech.glide.request.g.bj(true));
    }

    @CheckResult
    @NonNull
    public <ResourceType> k<ResourceType> r(@NonNull Class<ResourceType> cls) {
        return new k<>(this.aul, this, cls, this.context);
    }

    public void X(@NonNull View view) {
        d(new a(view));
    }

    public void d(@Nullable final qw<?> qwVar) {
        if (qwVar == null) {
            return;
        }
        if (rz.BH()) {
            e(qwVar);
        } else {
            this.mainHandler.post(new Runnable() { // from class: com.bumptech.glide.l.2
                @Override // java.lang.Runnable
                public void run() {
                    l.this.d(qwVar);
                }
            });
        }
    }

    private void e(@NonNull qw<?> qwVar) {
        if (f(qwVar) || this.aul.a(qwVar) || qwVar.Ai() == null) {
            return;
        }
        com.bumptech.glide.request.c Ai = qwVar.Ai();
        qwVar.k((com.bumptech.glide.request.c) null);
        Ai.clear();
    }

    boolean f(@NonNull qw<?> qwVar) {
        com.bumptech.glide.request.c Ai = qwVar.Ai();
        if (Ai == null) {
            return true;
        }
        if (!this.avF.c(Ai)) {
            return false;
        }
        this.avH.h(qwVar);
        qwVar.k((com.bumptech.glide.request.c) null);
        return true;
    }

    void a(@NonNull qw<?> qwVar, @NonNull com.bumptech.glide.request.c cVar) {
        this.avH.g(qwVar);
        this.avF.a(cVar);
    }

    com.bumptech.glide.request.g vP() {
        return this.avp;
    }

    @NonNull
    <T> m<?, T> q(Class<T> cls) {
        return this.aul.vK().q(cls);
    }

    public String toString() {
        return super.toString() + "{tracker=" + this.avF + ", treeNode=" + this.avG + com.alipay.sdk.util.i.d;
    }

    /* compiled from: RequestManager.java */
    private static class b implements c.a {
        private final com.bumptech.glide.manager.m avF;

        b(@NonNull com.bumptech.glide.manager.m mVar) {
            this.avF = mVar;
        }

        @Override // com.bumptech.glide.manager.c.a
        public void bd(boolean z) {
            if (z) {
                this.avF.zX();
            }
        }
    }

    /* compiled from: RequestManager.java */
    private static class a extends qy<View, Object> {
        @Override // def.qw
        public void a(@NonNull Object obj, @Nullable re<? super Object> reVar) {
        }

        a(@NonNull View view) {
            super(view);
        }
    }
}
