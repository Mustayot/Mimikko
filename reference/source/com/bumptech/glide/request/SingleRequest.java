package com.bumptech.glide.request;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.util.Pools;
import android.util.Log;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import com.bumptech.glide.load.engine.i;
import com.bumptech.glide.load.engine.o;
import com.bumptech.glide.load.engine.t;
import def.oy;
import def.qv;
import def.qw;
import def.rf;
import def.rt;
import def.rz;
import def.sb;
import def.sd;

/* loaded from: classes.dex */
public final class SingleRequest<R> implements c, h, qv, sb.c {
    private static final String aIy = "Glide";

    @Nullable
    private f<R> aIB;
    private d aIC;
    private qw<R> aID;
    private rf<? super R> aIE;
    private i.d aIF;
    private Status aIG;
    private Drawable aIH;
    private Drawable aIo;
    private int aIq;
    private int aIr;
    private Drawable aIt;
    private boolean aIz;
    private com.bumptech.glide.load.engine.i aun;
    private com.bumptech.glide.f aur;
    private Class<R> avo;
    private g avp;

    @Nullable
    private Object avr;
    private f<R> avs;
    private t<R> ayC;
    private Priority ayV;
    private final sd azb;
    private Context context;
    private int height;
    private long startTime;

    @Nullable
    private final String tag;
    private int width;
    private static final Pools.Pool<SingleRequest<?>> aAF = sb.a(150, new sb.a<SingleRequest<?>>() { // from class: com.bumptech.glide.request.SingleRequest.1
        @Override // def.sb.a
        /* renamed from: Bk, reason: merged with bridge method [inline-methods] */
        public SingleRequest<?> xL() {
            return new SingleRequest<>();
        }
    });
    private static final String TAG = "Request";
    private static final boolean aIA = Log.isLoggable(TAG, 2);

    private enum Status {
        PENDING,
        RUNNING,
        WAITING_FOR_SIZE,
        COMPLETE,
        FAILED,
        CANCELLED,
        CLEARED,
        PAUSED
    }

    public static <R> SingleRequest<R> a(Context context, com.bumptech.glide.f fVar, Object obj, Class<R> cls, g gVar, int i, int i2, Priority priority, qw<R> qwVar, f<R> fVar2, f<R> fVar3, d dVar, com.bumptech.glide.load.engine.i iVar, rf<? super R> rfVar) {
        SingleRequest<R> singleRequest = (SingleRequest) aAF.acquire();
        if (singleRequest == null) {
            singleRequest = new SingleRequest<>();
        }
        singleRequest.b(context, fVar, obj, cls, gVar, i, i2, priority, qwVar, fVar2, fVar3, dVar, iVar, rfVar);
        return singleRequest;
    }

    SingleRequest() {
        this.tag = aIA ? String.valueOf(super.hashCode()) : null;
        this.azb = sd.BM();
    }

    private void b(Context context, com.bumptech.glide.f fVar, Object obj, Class<R> cls, g gVar, int i, int i2, Priority priority, qw<R> qwVar, f<R> fVar2, f<R> fVar3, d dVar, com.bumptech.glide.load.engine.i iVar, rf<? super R> rfVar) {
        this.context = context;
        this.aur = fVar;
        this.avr = obj;
        this.avo = cls;
        this.avp = gVar;
        this.aIr = i;
        this.aIq = i2;
        this.ayV = priority;
        this.aID = qwVar;
        this.aIB = fVar2;
        this.avs = fVar3;
        this.aIC = dVar;
        this.aun = iVar;
        this.aIE = rfVar;
        this.aIG = Status.PENDING;
    }

    @Override // def.sb.c
    @NonNull
    public sd xE() {
        return this.azb;
    }

    @Override // com.bumptech.glide.request.c
    public void recycle() {
        Bb();
        this.context = null;
        this.aur = null;
        this.avr = null;
        this.avo = null;
        this.avp = null;
        this.aIr = -1;
        this.aIq = -1;
        this.aID = null;
        this.avs = null;
        this.aIB = null;
        this.aIC = null;
        this.aIE = null;
        this.aIF = null;
        this.aIH = null;
        this.aIo = null;
        this.aIt = null;
        this.width = -1;
        this.height = -1;
        aAF.release(this);
    }

    @Override // com.bumptech.glide.request.c
    public void begin() {
        Bb();
        this.azb.BN();
        this.startTime = rt.BE();
        if (this.avr == null) {
            if (rz.ay(this.aIr, this.aIq)) {
                this.width = this.aIr;
                this.height = this.aIq;
            }
            a(new o("Received null model"), AR() == null ? 5 : 3);
            return;
        }
        if (this.aIG == Status.RUNNING) {
            throw new IllegalArgumentException("Cannot restart a running request");
        }
        if (this.aIG == Status.COMPLETE) {
            c(this.ayC, DataSource.MEMORY_CACHE);
            return;
        }
        this.aIG = Status.WAITING_FOR_SIZE;
        if (rz.ay(this.aIr, this.aIq)) {
            av(this.aIr, this.aIq);
        } else {
            this.aID.a(this);
        }
        if ((this.aIG == Status.RUNNING || this.aIG == Status.WAITING_FOR_SIZE) && Bg()) {
            this.aID.j(AP());
        }
        if (aIA) {
            be("finished run method in " + rt.ab(this.startTime));
        }
    }

    void cancel() {
        Bb();
        this.azb.BN();
        this.aID.b(this);
        this.aIG = Status.CANCELLED;
        if (this.aIF != null) {
            this.aIF.cancel();
            this.aIF = null;
        }
    }

    private void Bb() {
        if (this.aIz) {
            throw new IllegalStateException("You can't start or clear loads in RequestListener or Target callbacks. If you're trying to start a fallback request when a load fails, use RequestBuilder#error(RequestBuilder). Otherwise consider posting your into() or clear() calls to the main thread using a Handler instead.");
        }
    }

    @Override // com.bumptech.glide.request.c
    public void clear() {
        rz.BF();
        Bb();
        this.azb.BN();
        if (this.aIG == Status.CLEARED) {
            return;
        }
        cancel();
        if (this.ayC != null) {
            m(this.ayC);
        }
        if (Bf()) {
            this.aID.i(AP());
        }
        this.aIG = Status.CLEARED;
    }

    @Override // com.bumptech.glide.request.c
    public boolean isPaused() {
        return this.aIG == Status.PAUSED;
    }

    @Override // com.bumptech.glide.request.c
    public void pause() {
        clear();
        this.aIG = Status.PAUSED;
    }

    private void m(t<?> tVar) {
        this.aun.d(tVar);
        this.ayC = null;
    }

    @Override // com.bumptech.glide.request.c
    public boolean isRunning() {
        return this.aIG == Status.RUNNING || this.aIG == Status.WAITING_FOR_SIZE;
    }

    @Override // com.bumptech.glide.request.c
    public boolean isComplete() {
        return this.aIG == Status.COMPLETE;
    }

    @Override // com.bumptech.glide.request.c
    public boolean Ac() {
        return isComplete();
    }

    @Override // com.bumptech.glide.request.c
    public boolean isCancelled() {
        return this.aIG == Status.CANCELLED || this.aIG == Status.CLEARED;
    }

    @Override // com.bumptech.glide.request.c
    public boolean isFailed() {
        return this.aIG == Status.FAILED;
    }

    private Drawable Bc() {
        if (this.aIH == null) {
            this.aIH = this.avp.AM();
            if (this.aIH == null && this.avp.AN() > 0) {
                this.aIH = cY(this.avp.AN());
            }
        }
        return this.aIH;
    }

    private Drawable AP() {
        if (this.aIo == null) {
            this.aIo = this.avp.AP();
            if (this.aIo == null && this.avp.AO() > 0) {
                this.aIo = cY(this.avp.AO());
            }
        }
        return this.aIo;
    }

    private Drawable AR() {
        if (this.aIt == null) {
            this.aIt = this.avp.AR();
            if (this.aIt == null && this.avp.AQ() > 0) {
                this.aIt = cY(this.avp.AQ());
            }
        }
        return this.aIt;
    }

    private Drawable cY(@DrawableRes int i) {
        return oy.a(this.aur, i, this.avp.getTheme() != null ? this.avp.getTheme() : this.context.getTheme());
    }

    private void Bd() {
        if (Bg()) {
            Drawable AR = this.avr == null ? AR() : null;
            if (AR == null) {
                AR = Bc();
            }
            if (AR == null) {
                AR = AP();
            }
            this.aID.k(AR);
        }
    }

    @Override // def.qv
    public void av(int i, int i2) {
        this.azb.BN();
        if (aIA) {
            be("Got onSizeReady in " + rt.ab(this.startTime));
        }
        if (this.aIG != Status.WAITING_FOR_SIZE) {
            return;
        }
        this.aIG = Status.RUNNING;
        float AX = this.avp.AX();
        this.width = a(i, AX);
        this.height = a(i2, AX);
        if (aIA) {
            be("finished setup for calling load in " + rt.ab(this.startTime));
        }
        this.aIF = this.aun.a(this.aur, this.avr, this.avp.xn(), this.width, this.height, this.avp.xV(), this.avo, this.ayV, this.avp.xk(), this.avp.AK(), this.avp.AL(), this.avp.xr(), this.avp.xm(), this.avp.AS(), this.avp.AY(), this.avp.AZ(), this.avp.Ba(), this);
        if (this.aIG != Status.RUNNING) {
            this.aIF = null;
        }
        if (aIA) {
            be("finished onSizeReady in " + rt.ab(this.startTime));
        }
    }

    private static int a(int i, float f) {
        return i == Integer.MIN_VALUE ? i : Math.round(f * i);
    }

    private boolean Be() {
        return this.aIC == null || this.aIC.e(this);
    }

    private boolean Bf() {
        return this.aIC == null || this.aIC.g(this);
    }

    private boolean Bg() {
        return this.aIC == null || this.aIC.f(this);
    }

    private boolean Bh() {
        return this.aIC == null || !this.aIC.Ag();
    }

    private void Bi() {
        if (this.aIC != null) {
            this.aIC.i(this);
        }
    }

    private void Bj() {
        if (this.aIC != null) {
            this.aIC.j(this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.bumptech.glide.request.h
    public void c(t<?> tVar, DataSource dataSource) {
        this.azb.BN();
        this.aIF = null;
        if (tVar == null) {
            a(new o("Expected to receive a Resource<R> with an object of " + this.avo + " inside, but instead got null."));
            return;
        }
        Object obj = tVar.get();
        if (obj == null || !this.avo.isAssignableFrom(obj.getClass())) {
            m(tVar);
            StringBuilder sb = new StringBuilder();
            sb.append("Expected to receive an object of ");
            sb.append(this.avo);
            sb.append(" but instead got ");
            sb.append(obj != null ? obj.getClass() : "");
            sb.append("{");
            sb.append(obj);
            sb.append("} inside Resource{");
            sb.append(tVar);
            sb.append("}.");
            sb.append(obj != null ? "" : " To indicate failure return a null Resource object, rather than a Resource object containing null data.");
            a(new o(sb.toString()));
            return;
        }
        if (!Be()) {
            m(tVar);
            this.aIG = Status.COMPLETE;
        } else {
            a(tVar, obj, dataSource);
        }
    }

    private void a(t<R> tVar, R r, DataSource dataSource) {
        boolean Bh = Bh();
        this.aIG = Status.COMPLETE;
        this.ayC = tVar;
        if (this.aur.getLogLevel() <= 3) {
            Log.d(aIy, "Finished loading " + r.getClass().getSimpleName() + " from " + dataSource + " for " + this.avr + " with size [" + this.width + "x" + this.height + "] in " + rt.ab(this.startTime) + " ms");
        }
        this.aIz = true;
        try {
            if ((this.avs == null || !this.avs.a(r, this.avr, this.aID, dataSource, Bh)) && (this.aIB == null || !this.aIB.a(r, this.avr, this.aID, dataSource, Bh))) {
                this.aID.a(r, this.aIE.a(dataSource, Bh));
            }
            this.aIz = false;
            Bi();
        } catch (Throwable th) {
            this.aIz = false;
            throw th;
        }
    }

    @Override // com.bumptech.glide.request.h
    public void a(o oVar) {
        a(oVar, 5);
    }

    private void a(o oVar, int i) {
        this.azb.BN();
        int logLevel = this.aur.getLogLevel();
        if (logLevel <= i) {
            Log.w(aIy, "Load failed for " + this.avr + " with size [" + this.width + "x" + this.height + "]", oVar);
            if (logLevel <= 4) {
                oVar.logRootCauses(aIy);
            }
        }
        this.aIF = null;
        this.aIG = Status.FAILED;
        this.aIz = true;
        try {
            if ((this.avs == null || !this.avs.a(oVar, this.avr, this.aID, Bh())) && (this.aIB == null || !this.aIB.a(oVar, this.avr, this.aID, Bh()))) {
                Bd();
            }
            this.aIz = false;
            Bj();
        } catch (Throwable th) {
            this.aIz = false;
            throw th;
        }
    }

    @Override // com.bumptech.glide.request.c
    public boolean d(c cVar) {
        if (!(cVar instanceof SingleRequest)) {
            return false;
        }
        SingleRequest singleRequest = (SingleRequest) cVar;
        if (this.aIr != singleRequest.aIr || this.aIq != singleRequest.aIq || !rz.g(this.avr, singleRequest.avr) || !this.avo.equals(singleRequest.avo) || !this.avp.equals(singleRequest.avp) || this.ayV != singleRequest.ayV) {
            return false;
        }
        if (this.avs != null) {
            if (singleRequest.avs == null) {
                return false;
            }
        } else if (singleRequest.avs != null) {
            return false;
        }
        return true;
    }

    private void be(String str) {
        Log.v(TAG, str + " this: " + this.tag);
    }
}
