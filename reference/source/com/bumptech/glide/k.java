package com.bumptech.glide;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.support.annotation.CheckResult;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RawRes;
import android.widget.ImageView;
import com.bumptech.glide.request.SingleRequest;
import def.qt;
import def.qw;
import def.qy;
import def.rk;
import def.rx;
import def.rz;
import java.io.File;
import java.net.URL;

/* compiled from: RequestBuilder.java */
/* loaded from: classes.dex */
public class k<TranscodeType> implements h<k<TranscodeType>>, Cloneable {
    protected static final com.bumptech.glide.request.g avn = new com.bumptech.glide.request.g().b(com.bumptech.glide.load.engine.h.azK).c(Priority.LOW).bn(true);
    private final com.bumptech.glide.request.g auE;
    private final l auM;
    private final d aul;
    private final f aur;
    private final Class<TranscodeType> avo;

    @NonNull
    protected com.bumptech.glide.request.g avp;

    @NonNull
    private m<?, ? super TranscodeType> avq;

    @Nullable
    private Object avr;

    @Nullable
    private com.bumptech.glide.request.f<TranscodeType> avs;

    @Nullable
    private k<TranscodeType> avt;

    @Nullable
    private k<TranscodeType> avu;

    @Nullable
    private Float avv;
    private boolean avw;
    private boolean avx;
    private boolean avy;
    private final Context context;

    protected k(d dVar, l lVar, Class<TranscodeType> cls, Context context) {
        this.avw = true;
        this.aul = dVar;
        this.auM = lVar;
        this.avo = cls;
        this.auE = lVar.vP();
        this.context = context;
        this.avq = lVar.q(cls);
        this.avp = this.auE;
        this.aur = dVar.vK();
    }

    protected k(Class<TranscodeType> cls, k<?> kVar) {
        this(kVar.aul, kVar.auM, cls, kVar.context);
        this.avr = kVar.avr;
        this.avx = kVar.avx;
        this.avp = kVar.avp;
    }

    @CheckResult
    @NonNull
    public k<TranscodeType> b(@NonNull com.bumptech.glide.request.g gVar) {
        rx.checkNotNull(gVar);
        this.avp = vT().g(gVar);
        return this;
    }

    @NonNull
    protected com.bumptech.glide.request.g vT() {
        return this.auE == this.avp ? this.avp.clone() : this.avp;
    }

    @CheckResult
    @NonNull
    public k<TranscodeType> a(@NonNull m<?, ? super TranscodeType> mVar) {
        this.avq = (m) rx.checkNotNull(mVar);
        this.avw = false;
        return this;
    }

    @CheckResult
    @NonNull
    public k<TranscodeType> a(@Nullable com.bumptech.glide.request.f<TranscodeType> fVar) {
        this.avs = fVar;
        return this;
    }

    @NonNull
    public k<TranscodeType> a(@Nullable k<TranscodeType> kVar) {
        this.avu = kVar;
        return this;
    }

    @CheckResult
    @NonNull
    public k<TranscodeType> b(@Nullable k<TranscodeType> kVar) {
        this.avt = kVar;
        return this;
    }

    @CheckResult
    @NonNull
    public k<TranscodeType> a(@Nullable k<TranscodeType>... kVarArr) {
        k<TranscodeType> kVar = null;
        if (kVarArr == null || kVarArr.length == 0) {
            return b((k) null);
        }
        for (int length = kVarArr.length - 1; length >= 0; length--) {
            k<TranscodeType> kVar2 = kVarArr[length];
            if (kVar2 != null) {
                kVar = kVar == null ? kVar2 : kVar2.b(kVar);
            }
        }
        return b(kVar);
    }

    @CheckResult
    @NonNull
    public k<TranscodeType> ab(float f) {
        if (f < 0.0f || f > 1.0f) {
            throw new IllegalArgumentException("sizeMultiplier must be between 0 and 1");
        }
        this.avv = Float.valueOf(f);
        return this;
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: C, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> y(@Nullable Object obj) {
        return D(obj);
    }

    @NonNull
    private k<TranscodeType> D(@Nullable Object obj) {
        this.avr = obj;
        this.avx = true;
        return this;
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: l, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> k(@Nullable Bitmap bitmap) {
        return D(bitmap).b(com.bumptech.glide.request.g.a(com.bumptech.glide.load.engine.h.azJ));
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> f(@Nullable Drawable drawable) {
        return D(drawable).b(com.bumptech.glide.request.g.a(com.bumptech.glide.load.engine.h.azJ));
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: aP, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> aO(@Nullable String str) {
        return D(str);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> f(@Nullable Uri uri) {
        return D(uri);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: h, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> g(@Nullable File file) {
        return D(file);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> b(@RawRes @DrawableRes @Nullable Integer num) {
        return D(num).b(com.bumptech.glide.request.g.j(rk.bl(this.context)));
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @Deprecated
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> a(@Nullable URL url) {
        return D(url);
    }

    @Override // com.bumptech.glide.h
    @CheckResult
    @NonNull
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> o(@Nullable byte[] bArr) {
        k<TranscodeType> D = D(bArr);
        if (!D.avp.AI()) {
            D = D.b(com.bumptech.glide.request.g.a(com.bumptech.glide.load.engine.h.azJ));
        }
        return !D.avp.AJ() ? D.b(com.bumptech.glide.request.g.bj(true)) : D;
    }

    @CheckResult
    /* renamed from: vU, reason: merged with bridge method [inline-methods] */
    public k<TranscodeType> clone() {
        try {
            k<TranscodeType> kVar = (k) super.clone();
            kVar.avp = kVar.avp.clone();
            kVar.avq = (m<?, ? super TranscodeType>) kVar.avq.clone();
            return kVar;
        } catch (CloneNotSupportedException e) {
            throw new RuntimeException(e);
        }
    }

    @NonNull
    public <Y extends qw<TranscodeType>> Y b(@NonNull Y y) {
        return (Y) a((k<TranscodeType>) y, (com.bumptech.glide.request.f) null);
    }

    @NonNull
    <Y extends qw<TranscodeType>> Y a(@NonNull Y y, @Nullable com.bumptech.glide.request.f<TranscodeType> fVar) {
        return (Y) a(y, fVar, vT());
    }

    private <Y extends qw<TranscodeType>> Y a(@NonNull Y y, @Nullable com.bumptech.glide.request.f<TranscodeType> fVar, @NonNull com.bumptech.glide.request.g gVar) {
        rz.BF();
        rx.checkNotNull(y);
        if (!this.avx) {
            throw new IllegalArgumentException("You must call #load() before calling #into()");
        }
        com.bumptech.glide.request.g AF = gVar.AF();
        com.bumptech.glide.request.c b = b(y, fVar, AF);
        com.bumptech.glide.request.c Ai = y.Ai();
        if (b.d(Ai) && !a(AF, Ai)) {
            b.recycle();
            if (!((com.bumptech.glide.request.c) rx.checkNotNull(Ai)).isRunning()) {
                Ai.begin();
            }
            return y;
        }
        this.auM.d((qw<?>) y);
        y.k(b);
        this.auM.a(y, b);
        return y;
    }

    private boolean a(com.bumptech.glide.request.g gVar, com.bumptech.glide.request.c cVar) {
        return !gVar.AS() && cVar.isComplete();
    }

    @NonNull
    public qy<ImageView, TranscodeType> a(@NonNull ImageView imageView) {
        rz.BF();
        rx.checkNotNull(imageView);
        com.bumptech.glide.request.g gVar = this.avp;
        if (!gVar.As() && gVar.Ar() && imageView.getScaleType() != null) {
            switch (AnonymousClass2.$SwitchMap$android$widget$ImageView$ScaleType[imageView.getScaleType().ordinal()]) {
                case 1:
                    gVar = gVar.clone().Au();
                    break;
                case 2:
                    gVar = gVar.clone().Ay();
                    break;
                case 3:
                case 4:
                case 5:
                    gVar = gVar.clone().Aw();
                    break;
                case 6:
                    gVar = gVar.clone().Ay();
                    break;
            }
        }
        return (qy) a(this.aur.a(imageView, this.avo), null, gVar);
    }

    @Deprecated
    public com.bumptech.glide.request.b<TranscodeType> al(int i, int i2) {
        return am(i, i2);
    }

    @NonNull
    public com.bumptech.glide.request.b<TranscodeType> vV() {
        return am(Integer.MIN_VALUE, Integer.MIN_VALUE);
    }

    @NonNull
    public com.bumptech.glide.request.b<TranscodeType> am(int i, int i2) {
        final com.bumptech.glide.request.e eVar = new com.bumptech.glide.request.e(this.aur.vQ(), i, i2);
        if (rz.BI()) {
            this.aur.vQ().post(new Runnable() { // from class: com.bumptech.glide.k.1
                @Override // java.lang.Runnable
                public void run() {
                    if (eVar.isCancelled()) {
                        return;
                    }
                    k.this.a((k) eVar, (com.bumptech.glide.request.f) eVar);
                }
            });
        } else {
            a((k<TranscodeType>) eVar, eVar);
        }
        return eVar;
    }

    @NonNull
    public qw<TranscodeType> an(int i, int i2) {
        return b((k<TranscodeType>) qt.b(this.auM, i, i2));
    }

    @NonNull
    public qw<TranscodeType> vW() {
        return an(Integer.MIN_VALUE, Integer.MIN_VALUE);
    }

    @CheckResult
    @Deprecated
    public <Y extends qw<File>> Y c(@NonNull Y y) {
        return (Y) vX().b((k<File>) y);
    }

    @CheckResult
    @Deprecated
    public com.bumptech.glide.request.b<File> ao(int i, int i2) {
        return vX().am(i, i2);
    }

    @CheckResult
    @NonNull
    protected k<File> vX() {
        return new k(File.class, this).b(avn);
    }

    /* compiled from: RequestBuilder.java */
    /* renamed from: com.bumptech.glide.k$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] $SwitchMap$android$widget$ImageView$ScaleType;

        static {
            try {
                avB[Priority.LOW.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                avB[Priority.NORMAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                avB[Priority.HIGH.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                avB[Priority.IMMEDIATE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $SwitchMap$android$widget$ImageView$ScaleType = new int[ImageView.ScaleType.values().length];
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.CENTER_CROP.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.CENTER_INSIDE.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_CENTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_START.ordinal()] = 4;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_END.ordinal()] = 5;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_XY.ordinal()] = 6;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.CENTER.ordinal()] = 7;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.MATRIX.ordinal()] = 8;
            } catch (NoSuchFieldError unused12) {
            }
        }
    }

    @NonNull
    private Priority a(@NonNull Priority priority) {
        switch (priority) {
            case LOW:
                return Priority.NORMAL;
            case NORMAL:
                return Priority.HIGH;
            case HIGH:
            case IMMEDIATE:
                return Priority.IMMEDIATE;
            default:
                throw new IllegalArgumentException("unknown priority: " + this.avp.xl());
        }
    }

    private com.bumptech.glide.request.c b(qw<TranscodeType> qwVar, @Nullable com.bumptech.glide.request.f<TranscodeType> fVar, com.bumptech.glide.request.g gVar) {
        return a(qwVar, fVar, (com.bumptech.glide.request.d) null, this.avq, gVar.xl(), gVar.AU(), gVar.AW(), gVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private com.bumptech.glide.request.c a(qw<TranscodeType> qwVar, @Nullable com.bumptech.glide.request.f<TranscodeType> fVar, @Nullable com.bumptech.glide.request.d dVar, m<?, ? super TranscodeType> mVar, Priority priority, int i, int i2, com.bumptech.glide.request.g gVar) {
        com.bumptech.glide.request.d dVar2;
        com.bumptech.glide.request.d dVar3;
        if (this.avu != null) {
            dVar3 = new com.bumptech.glide.request.a(dVar);
            dVar2 = dVar3;
        } else {
            dVar2 = null;
            dVar3 = dVar;
        }
        com.bumptech.glide.request.c b = b(qwVar, fVar, dVar3, mVar, priority, i, i2, gVar);
        if (dVar2 == null) {
            return b;
        }
        int AU = this.avu.avp.AU();
        int AW = this.avu.avp.AW();
        if (rz.ay(i, i2) && !this.avu.avp.AV()) {
            AU = gVar.AU();
            AW = gVar.AW();
        }
        com.bumptech.glide.request.a aVar = dVar2;
        aVar.a(b, this.avu.a(qwVar, fVar, dVar2, this.avu.avq, this.avu.avp.xl(), AU, AW, this.avu.avp));
        return aVar;
    }

    private com.bumptech.glide.request.c b(qw<TranscodeType> qwVar, com.bumptech.glide.request.f<TranscodeType> fVar, @Nullable com.bumptech.glide.request.d dVar, m<?, ? super TranscodeType> mVar, Priority priority, int i, int i2, com.bumptech.glide.request.g gVar) {
        if (this.avt != null) {
            if (this.avy) {
                throw new IllegalStateException("You cannot use a request as both the main request and a thumbnail, consider using clone() on the request(s) passed to thumbnail()");
            }
            m<?, ? super TranscodeType> mVar2 = this.avt.avw ? mVar : this.avt.avq;
            Priority xl = this.avt.avp.AT() ? this.avt.avp.xl() : a(priority);
            int AU = this.avt.avp.AU();
            int AW = this.avt.avp.AW();
            if (rz.ay(i, i2) && !this.avt.avp.AV()) {
                AU = gVar.AU();
                AW = gVar.AW();
            }
            com.bumptech.glide.request.i iVar = new com.bumptech.glide.request.i(dVar);
            com.bumptech.glide.request.c a = a(qwVar, fVar, gVar, iVar, mVar, priority, i, i2);
            this.avy = true;
            com.bumptech.glide.request.c a2 = this.avt.a(qwVar, fVar, iVar, mVar2, xl, AU, AW, this.avt.avp);
            this.avy = false;
            iVar.a(a, a2);
            return iVar;
        }
        if (this.avv != null) {
            com.bumptech.glide.request.i iVar2 = new com.bumptech.glide.request.i(dVar);
            iVar2.a(a(qwVar, fVar, gVar, iVar2, mVar, priority, i, i2), a(qwVar, fVar, gVar.clone().ai(this.avv.floatValue()), iVar2, mVar, a(priority), i, i2));
            return iVar2;
        }
        return a(qwVar, fVar, gVar, dVar, mVar, priority, i, i2);
    }

    private com.bumptech.glide.request.c a(qw<TranscodeType> qwVar, com.bumptech.glide.request.f<TranscodeType> fVar, com.bumptech.glide.request.g gVar, com.bumptech.glide.request.d dVar, m<?, ? super TranscodeType> mVar, Priority priority, int i, int i2) {
        return SingleRequest.a(this.context, this.aur, this.avr, this.avo, gVar, i, i2, priority, qwVar, fVar, this.avs, dVar, this.aur.vR(), mVar.wk());
    }
}
