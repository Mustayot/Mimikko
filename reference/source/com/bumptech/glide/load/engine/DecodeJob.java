package com.bumptech.glide.load.engine;

import android.os.Build;
import android.support.annotation.NonNull;
import android.support.v4.util.Pools;
import android.util.Log;
import com.bumptech.glide.Priority;
import com.bumptech.glide.j;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.EncodeStrategy;
import com.bumptech.glide.load.engine.e;
import com.bumptech.glide.load.engine.g;
import def.lr;
import def.ls;
import def.mx;
import def.rt;
import def.sb;
import def.sc;
import def.sd;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
class DecodeJob<R> implements e.a, sb.c, Comparable<DecodeJob<?>>, Runnable {
    private static final String TAG = "DecodeJob";
    private com.bumptech.glide.f aur;
    private Object avr;
    private com.bumptech.glide.load.d ayM;
    private com.bumptech.glide.load.g ayO;
    private final d ayR;
    private Priority ayV;
    private h ayW;
    private final Pools.Pool<DecodeJob<?>> azc;
    private l azf;
    private a<R> azg;
    private Stage azh;
    private RunReason azi;
    private long azj;
    private boolean azk;
    private Thread azl;
    private com.bumptech.glide.load.d azm;
    private com.bumptech.glide.load.d azn;
    private Object azo;
    private DataSource azp;
    private lr<?> azq;
    private volatile com.bumptech.glide.load.engine.e azr;
    private volatile boolean azs;
    private int height;
    private volatile boolean isCancelled;
    private int order;
    private int width;
    private final f<R> ayZ = new f<>();
    private final List<Throwable> aza = new ArrayList();
    private final sd azb = sd.BM();
    private final c<?> azd = new c<>();
    private final e aze = new e();

    private enum RunReason {
        INITIALIZE,
        SWITCH_TO_SOURCE_SERVICE,
        DECODE_DATA
    }

    private enum Stage {
        INITIALIZE,
        RESOURCE_CACHE,
        DATA_CACHE,
        SOURCE,
        ENCODE,
        FINISHED
    }

    interface a<R> {
        void a(o oVar);

        void b(DecodeJob<?> decodeJob);

        void c(t<R> tVar, DataSource dataSource);
    }

    interface d {
        mx xj();
    }

    DecodeJob(d dVar, Pools.Pool<DecodeJob<?>> pool) {
        this.ayR = dVar;
        this.azc = pool;
    }

    DecodeJob<R> a(com.bumptech.glide.f fVar, Object obj, l lVar, com.bumptech.glide.load.d dVar, int i, int i2, Class<?> cls, Class<R> cls2, Priority priority, h hVar, Map<Class<?>, com.bumptech.glide.load.j<?>> map, boolean z, boolean z2, boolean z3, com.bumptech.glide.load.g gVar, a<R> aVar, int i3) {
        this.ayZ.a(fVar, obj, dVar, i, i2, hVar, cls, cls2, priority, gVar, map, z, z2, this.ayR);
        this.aur = fVar;
        this.ayM = dVar;
        this.ayV = priority;
        this.azf = lVar;
        this.width = i;
        this.height = i2;
        this.ayW = hVar;
        this.azk = z3;
        this.ayO = gVar;
        this.azg = aVar;
        this.order = i3;
        this.azi = RunReason.INITIALIZE;
        this.avr = obj;
        return this;
    }

    boolean xu() {
        Stage a2 = a(Stage.INITIALIZE);
        return a2 == Stage.RESOURCE_CACHE || a2 == Stage.DATA_CACHE;
    }

    void be(boolean z) {
        if (this.aze.bf(z)) {
            xx();
        }
    }

    private void xv() {
        if (this.aze.xG()) {
            xx();
        }
    }

    private void xw() {
        if (this.aze.xH()) {
            xx();
        }
    }

    private void xx() {
        this.aze.reset();
        this.azd.clear();
        this.ayZ.clear();
        this.azs = false;
        this.aur = null;
        this.ayM = null;
        this.ayO = null;
        this.ayV = null;
        this.azf = null;
        this.azg = null;
        this.azh = null;
        this.azr = null;
        this.azl = null;
        this.azm = null;
        this.azo = null;
        this.azp = null;
        this.azq = null;
        this.azj = 0L;
        this.isCancelled = false;
        this.avr = null;
        this.aza.clear();
        this.azc.release(this);
    }

    @Override // java.lang.Comparable
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(@NonNull DecodeJob<?> decodeJob) {
        int priority = getPriority() - decodeJob.getPriority();
        return priority == 0 ? this.order - decodeJob.order : priority;
    }

    private int getPriority() {
        return this.ayV.ordinal();
    }

    public void cancel() {
        this.isCancelled = true;
        com.bumptech.glide.load.engine.e eVar = this.azr;
        if (eVar != null) {
            eVar.cancel();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:12:0x001c, code lost:
    
        if (r0 != null) goto L12;
     */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void run() {
        sc.f("DecodeJob#run(model=%s)", this.avr);
        lr<?> lrVar = this.azq;
        try {
            try {
                if (this.isCancelled) {
                    xB();
                    return;
                }
                xy();
            } catch (Throwable th) {
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "DecodeJob threw unexpectedly, isCancelled: " + this.isCancelled + ", stage: " + this.azh, th);
                }
                if (this.azh != Stage.ENCODE) {
                    this.aza.add(th);
                    xB();
                }
                if (!this.isCancelled) {
                    throw th;
                }
                if (lrVar != null) {
                    lrVar.cleanup();
                }
                sc.endSection();
            }
        } finally {
            if (lrVar != null) {
                lrVar.cleanup();
            }
            sc.endSection();
        }
    }

    private void xy() {
        switch (this.azi) {
            case INITIALIZE:
                this.azh = a(Stage.INITIALIZE);
                this.azr = xz();
                xA();
                return;
            case SWITCH_TO_SOURCE_SERVICE:
                xA();
                return;
            case DECODE_DATA:
                xD();
                return;
            default:
                throw new IllegalStateException("Unrecognized run reason: " + this.azi);
        }
    }

    private com.bumptech.glide.load.engine.e xz() {
        switch (this.azh) {
            case RESOURCE_CACHE:
                return new u(this.ayZ, this);
            case DATA_CACHE:
                return new com.bumptech.glide.load.engine.b(this.ayZ, this);
            case SOURCE:
                return new x(this.ayZ, this);
            case FINISHED:
                return null;
            default:
                throw new IllegalStateException("Unrecognized stage: " + this.azh);
        }
    }

    private void xA() {
        this.azl = Thread.currentThread();
        this.azj = rt.BE();
        boolean z = false;
        while (!this.isCancelled && this.azr != null && !(z = this.azr.xf())) {
            this.azh = a(this.azh);
            this.azr = xz();
            if (this.azh == Stage.SOURCE) {
                xi();
                return;
            }
        }
        if ((this.azh == Stage.FINISHED || this.isCancelled) && !z) {
            xB();
        }
    }

    private void xB() {
        xC();
        this.azg.a(new o("Failed to load resource", new ArrayList(this.aza)));
        xw();
    }

    private void a(t<R> tVar, DataSource dataSource) {
        xC();
        this.azg.c(tVar, dataSource);
    }

    private void xC() {
        this.azb.BN();
        if (this.azs) {
            throw new IllegalStateException("Already notified");
        }
        this.azs = true;
    }

    private Stage a(Stage stage) {
        switch (stage) {
            case RESOURCE_CACHE:
                return this.ayW.xJ() ? Stage.DATA_CACHE : a(Stage.DATA_CACHE);
            case DATA_CACHE:
                return this.azk ? Stage.FINISHED : Stage.SOURCE;
            case SOURCE:
            case FINISHED:
                return Stage.FINISHED;
            case INITIALIZE:
                return this.ayW.xI() ? Stage.RESOURCE_CACHE : a(Stage.RESOURCE_CACHE);
            default:
                throw new IllegalArgumentException("Unrecognized stage: " + stage);
        }
    }

    @Override // com.bumptech.glide.load.engine.e.a
    public void xi() {
        this.azi = RunReason.SWITCH_TO_SOURCE_SERVICE;
        this.azg.b(this);
    }

    @Override // com.bumptech.glide.load.engine.e.a
    public void a(com.bumptech.glide.load.d dVar, Object obj, lr<?> lrVar, DataSource dataSource, com.bumptech.glide.load.d dVar2) {
        this.azm = dVar;
        this.azo = obj;
        this.azq = lrVar;
        this.azp = dataSource;
        this.azn = dVar2;
        if (Thread.currentThread() != this.azl) {
            this.azi = RunReason.DECODE_DATA;
            this.azg.b(this);
        } else {
            sc.beginSection("DecodeJob.decodeFromRetrievedData");
            try {
                xD();
            } finally {
                sc.endSection();
            }
        }
    }

    @Override // com.bumptech.glide.load.engine.e.a
    public void a(com.bumptech.glide.load.d dVar, Exception exc, lr<?> lrVar, DataSource dataSource) {
        lrVar.cleanup();
        o oVar = new o("Fetching data failed", exc);
        oVar.setLoggingDetails(dVar, dataSource, lrVar.wW());
        this.aza.add(oVar);
        if (Thread.currentThread() != this.azl) {
            this.azi = RunReason.SWITCH_TO_SOURCE_SERVICE;
            this.azg.b(this);
        } else {
            xA();
        }
    }

    private void xD() {
        if (Log.isLoggable(TAG, 2)) {
            b("Retrieved data", this.azj, "data: " + this.azo + ", cache key: " + this.azm + ", fetcher: " + this.azq);
        }
        t<R> tVar = null;
        try {
            tVar = a(this.azq, (lr<?>) this.azo, this.azp);
        } catch (o e2) {
            e2.setLoggingDetails(this.azn, this.azp);
            this.aza.add(e2);
        }
        if (tVar != null) {
            b(tVar, this.azp);
        } else {
            xA();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void b(t<R> tVar, DataSource dataSource) {
        if (tVar instanceof p) {
            ((p) tVar).initialize();
        }
        s sVar = 0;
        if (this.azd.xF()) {
            tVar = s.f(tVar);
            sVar = tVar;
        }
        a((t) tVar, dataSource);
        this.azh = Stage.ENCODE;
        try {
            if (this.azd.xF()) {
                this.azd.a(this.ayR, this.ayO);
            }
            xv();
        } finally {
            if (sVar != 0) {
                sVar.unlock();
            }
        }
    }

    private <Data> t<R> a(lr<?> lrVar, Data data, DataSource dataSource) throws o {
        if (data != null) {
            try {
                long BE = rt.BE();
                t<R> a2 = a((DecodeJob<R>) data, dataSource);
                if (Log.isLoggable(TAG, 2)) {
                    c("Decoded result " + a2, BE);
                }
                return a2;
            } finally {
                lrVar.cleanup();
            }
        }
        return null;
    }

    private <Data> t<R> a(Data data, DataSource dataSource) throws o {
        return a((DecodeJob<R>) data, dataSource, (r<DecodeJob<R>, ResourceType, R>) this.ayZ.t(data.getClass()));
    }

    @NonNull
    private com.bumptech.glide.load.g a(DataSource dataSource) {
        com.bumptech.glide.load.g gVar = this.ayO;
        if (Build.VERSION.SDK_INT < 26 || gVar.a(com.bumptech.glide.load.resource.bitmap.n.aFh) != null) {
            return gVar;
        }
        if (dataSource != DataSource.RESOURCE_DISK_CACHE && !this.ayZ.xr()) {
            return gVar;
        }
        com.bumptech.glide.load.g gVar2 = new com.bumptech.glide.load.g();
        gVar2.a(this.ayO);
        gVar2.a(com.bumptech.glide.load.resource.bitmap.n.aFh, true);
        return gVar2;
    }

    private <Data, ResourceType> t<R> a(Data data, DataSource dataSource, r<Data, ResourceType, R> rVar) throws o {
        com.bumptech.glide.load.g a2 = a(dataSource);
        ls<Data> A = this.aur.vO().A(data);
        try {
            return rVar.a(A, a2, this.width, this.height, new b(dataSource));
        } finally {
            A.cleanup();
        }
    }

    private void c(String str, long j) {
        b(str, j, null);
    }

    private void b(String str, long j, String str2) {
        String str3;
        StringBuilder sb = new StringBuilder();
        sb.append(str);
        sb.append(" in ");
        sb.append(rt.ab(j));
        sb.append(", load key: ");
        sb.append(this.azf);
        if (str2 != null) {
            str3 = ", " + str2;
        } else {
            str3 = "";
        }
        sb.append(str3);
        sb.append(", thread: ");
        sb.append(Thread.currentThread().getName());
        Log.v(TAG, sb.toString());
    }

    @Override // def.sb.c
    @NonNull
    public sd xE() {
        return this.azb;
    }

    @NonNull
    <Z> t<Z> a(DataSource dataSource, @NonNull t<Z> tVar) {
        t<Z> tVar2;
        com.bumptech.glide.load.j<Z> jVar;
        EncodeStrategy encodeStrategy;
        com.bumptech.glide.load.d cVar;
        Class<?> cls = tVar.get().getClass();
        com.bumptech.glide.load.i<Z> iVar = null;
        if (dataSource != DataSource.RESOURCE_DISK_CACHE) {
            com.bumptech.glide.load.j<Z> u = this.ayZ.u(cls);
            jVar = u;
            tVar2 = u.a(this.aur, tVar, this.width, this.height);
        } else {
            tVar2 = tVar;
            jVar = null;
        }
        if (!tVar.equals(tVar2)) {
            tVar.recycle();
        }
        if (this.ayZ.a(tVar2)) {
            iVar = this.ayZ.b(tVar2);
            encodeStrategy = iVar.b(this.ayO);
        } else {
            encodeStrategy = EncodeStrategy.NONE;
        }
        com.bumptech.glide.load.i iVar2 = iVar;
        if (!this.ayW.a(!this.ayZ.c(this.azm), dataSource, encodeStrategy)) {
            return tVar2;
        }
        if (iVar2 == null) {
            throw new j.d(tVar2.get().getClass());
        }
        switch (encodeStrategy) {
            case SOURCE:
                cVar = new com.bumptech.glide.load.engine.c(this.azm, this.ayM);
                break;
            case TRANSFORMED:
                cVar = new v(this.ayZ.vI(), this.azm, this.ayM, this.width, this.height, jVar, cls, this.ayO);
                break;
            default:
                throw new IllegalArgumentException("Unknown strategy: " + encodeStrategy);
        }
        s f = s.f(tVar2);
        this.azd.a(cVar, iVar2, f);
        return f;
    }

    private final class b<Z> implements g.a<Z> {
        private final DataSource dataSource;

        b(DataSource dataSource) {
            this.dataSource = dataSource;
        }

        @Override // com.bumptech.glide.load.engine.g.a
        @NonNull
        public t<Z> c(@NonNull t<Z> tVar) {
            return DecodeJob.this.a(this.dataSource, tVar);
        }
    }

    private static class e {
        private boolean azA;
        private boolean azB;
        private boolean azz;

        e() {
        }

        synchronized boolean bf(boolean z) {
            this.azz = true;
            return bg(z);
        }

        synchronized boolean xG() {
            this.azA = true;
            return bg(false);
        }

        synchronized boolean xH() {
            this.azB = true;
            return bg(false);
        }

        synchronized void reset() {
            this.azA = false;
            this.azz = false;
            this.azB = false;
        }

        private boolean bg(boolean z) {
            return (this.azB || z || this.azA) && this.azz;
        }
    }

    private static class c<Z> {
        private com.bumptech.glide.load.i<Z> azx;
        private s<Z> azy;
        private com.bumptech.glide.load.d key;

        c() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        <X> void a(com.bumptech.glide.load.d dVar, com.bumptech.glide.load.i<X> iVar, s<X> sVar) {
            this.key = dVar;
            this.azx = iVar;
            this.azy = sVar;
        }

        void a(d dVar, com.bumptech.glide.load.g gVar) {
            sc.beginSection("DecodeJob.encode");
            try {
                dVar.xj().a(this.key, new com.bumptech.glide.load.engine.d(this.azx, this.azy, gVar));
            } finally {
                this.azy.unlock();
                sc.endSection();
            }
        }

        boolean xF() {
            return this.azy != null;
        }

        void clear() {
            this.key = null;
            this.azx = null;
            this.azy = null;
        }
    }
}
