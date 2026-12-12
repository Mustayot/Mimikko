package com.bumptech.glide.request;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.CheckResult;
import android.support.annotation.DrawableRes;
import android.support.annotation.FloatRange;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DecodeFormat;
import com.bumptech.glide.load.j;
import com.bumptech.glide.load.resource.bitmap.DownsampleStrategy;
import com.bumptech.glide.load.resource.bitmap.aa;
import com.bumptech.glide.load.resource.bitmap.k;
import com.bumptech.glide.load.resource.bitmap.l;
import com.bumptech.glide.load.resource.bitmap.n;
import com.bumptech.glide.load.resource.bitmap.p;
import com.bumptech.glide.load.resource.bitmap.q;
import def.op;
import def.pi;
import def.pl;
import def.po;
import def.rl;
import def.rp;
import def.rx;
import def.rz;
import java.util.Map;

/* compiled from: RequestOptions.java */
/* loaded from: classes.dex */
public class g implements Cloneable {
    private static final int UNSET = -1;
    private static final int aHI = 2;
    private static final int aHJ = 4;
    private static final int aHK = 8;
    private static final int aHL = 16;
    private static final int aHM = 32;
    private static final int aHN = 64;
    private static final int aHO = 128;
    private static final int aHP = 256;
    private static final int aHQ = 512;
    private static final int aHR = 1024;
    private static final int aHS = 2048;
    private static final int aHT = 4096;
    private static final int aHU = 8192;
    private static final int aHV = 16384;
    private static final int aHW = 32768;
    private static final int aHX = 65536;
    private static final int aHY = 131072;
    private static final int aHZ = 262144;
    private static final int aIa = 524288;
    private static final int aIb = 1048576;

    @Nullable
    private static g aIc;

    @Nullable
    private static g aId;

    @Nullable
    private static g aIe;

    @Nullable
    private static g aIf;

    @Nullable
    private static g aIg;

    @Nullable
    private static g aIh;

    @Nullable
    private static g aIi;

    @Nullable
    private static g aIj;
    private boolean aAH;
    private boolean aAo;
    private int aIk;

    @Nullable
    private Drawable aIm;
    private int aIn;

    @Nullable
    private Drawable aIo;
    private int aIp;

    @Nullable
    private Drawable aIt;
    private int aIu;

    @Nullable
    private Resources.Theme aIv;
    private boolean aIw;
    private boolean aIx;
    private boolean ayX;
    private boolean azk;
    private float aIl = 1.0f;

    @NonNull
    private com.bumptech.glide.load.engine.h ayW = com.bumptech.glide.load.engine.h.azM;

    @NonNull
    private Priority ayV = Priority.NORMAL;
    private boolean ayB = true;
    private int aIq = -1;
    private int aIr = -1;

    @NonNull
    private com.bumptech.glide.load.d ayM = rl.BB();
    private boolean aIs = true;

    @NonNull
    private com.bumptech.glide.load.g ayO = new com.bumptech.glide.load.g();

    @NonNull
    private Map<Class<?>, j<?>> ayS = new rp();

    @NonNull
    private Class<?> ayQ = Object.class;
    private boolean ayY = true;

    private static boolean at(int i, int i2) {
        return (i & i2) != 0;
    }

    @CheckResult
    @NonNull
    public static g ah(@FloatRange(from = 0.0d, to = 1.0d) float f) {
        return new g().ai(f);
    }

    @CheckResult
    @NonNull
    public static g a(@NonNull com.bumptech.glide.load.engine.h hVar) {
        return new g().b(hVar);
    }

    @CheckResult
    @NonNull
    public static g b(@NonNull Priority priority) {
        return new g().c(priority);
    }

    @CheckResult
    @NonNull
    public static g l(@Nullable Drawable drawable) {
        return new g().n(drawable);
    }

    @CheckResult
    @NonNull
    public static g cN(@DrawableRes int i) {
        return new g().cS(i);
    }

    @CheckResult
    @NonNull
    public static g m(@Nullable Drawable drawable) {
        return new g().p(drawable);
    }

    @CheckResult
    @NonNull
    public static g cO(@DrawableRes int i) {
        return new g().cU(i);
    }

    @CheckResult
    @NonNull
    public static g bj(boolean z) {
        if (z) {
            if (aIc == null) {
                aIc = new g().bn(true).AF();
            }
            return aIc;
        }
        if (aId == null) {
            aId = new g().bn(false).AF();
        }
        return aId;
    }

    @CheckResult
    @NonNull
    public static g as(@IntRange(from = 0) int i, @IntRange(from = 0) int i2) {
        return new g().au(i, i2);
    }

    @CheckResult
    @NonNull
    public static g cP(@IntRange(from = 0) int i) {
        return as(i, i);
    }

    @CheckResult
    @NonNull
    public static g j(@NonNull com.bumptech.glide.load.d dVar) {
        return new g().k(dVar);
    }

    @CheckResult
    @NonNull
    public static g Ak() {
        if (aIe == null) {
            aIe = new g().Ax().AF();
        }
        return aIe;
    }

    @CheckResult
    @NonNull
    public static g Al() {
        if (aIf == null) {
            aIf = new g().Az().AF();
        }
        return aIf;
    }

    @CheckResult
    @NonNull
    public static g Am() {
        if (aIg == null) {
            aIg = new g().Av().AF();
        }
        return aIg;
    }

    @CheckResult
    @NonNull
    public static g An() {
        if (aIh == null) {
            aIh = new g().AB().AF();
        }
        return aIh;
    }

    @CheckResult
    @NonNull
    public static g a(@NonNull j<Bitmap> jVar) {
        return new g().b(jVar);
    }

    @CheckResult
    @NonNull
    public static g Ao() {
        if (aIi == null) {
            aIi = new g().AC().AF();
        }
        return aIi;
    }

    @CheckResult
    @NonNull
    public static <T> g b(@NonNull com.bumptech.glide.load.f<T> fVar, @NonNull T t) {
        return new g().c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<T>>) fVar, (com.bumptech.glide.load.f<T>) t);
    }

    @CheckResult
    @NonNull
    public static g E(@NonNull Class<?> cls) {
        return new g().F(cls);
    }

    @CheckResult
    @NonNull
    public static g a(@NonNull DecodeFormat decodeFormat) {
        return new g().b(decodeFormat);
    }

    @CheckResult
    @NonNull
    public static g Z(@IntRange(from = 0) long j) {
        return new g().aa(j);
    }

    @CheckResult
    @NonNull
    public static g a(@NonNull DownsampleStrategy downsampleStrategy) {
        return new g().b(downsampleStrategy);
    }

    @CheckResult
    @NonNull
    public static g cQ(@IntRange(from = 0) int i) {
        return new g().cX(i);
    }

    @CheckResult
    @NonNull
    public static g cR(@IntRange(from = 0, to = 100) int i) {
        return new g().cW(i);
    }

    @CheckResult
    @NonNull
    public static g a(@NonNull Bitmap.CompressFormat compressFormat) {
        return new g().b(compressFormat);
    }

    @CheckResult
    @NonNull
    public static g Ap() {
        if (aIj == null) {
            aIj = new g().AD().AF();
        }
        return aIj;
    }

    @CheckResult
    @NonNull
    public g ai(@FloatRange(from = 0.0d, to = 1.0d) float f) {
        if (this.aIw) {
            return clone().ai(f);
        }
        if (f < 0.0f || f > 1.0f) {
            throw new IllegalArgumentException("sizeMultiplier must be between 0 and 1");
        }
        this.aIl = f;
        this.aIk |= 2;
        return AG();
    }

    @CheckResult
    @NonNull
    public g bk(boolean z) {
        if (this.aIw) {
            return clone().bk(z);
        }
        this.aIx = z;
        this.aIk |= 262144;
        return AG();
    }

    @CheckResult
    @NonNull
    public g bl(boolean z) {
        if (this.aIw) {
            return clone().bl(z);
        }
        this.aAo = z;
        this.aIk |= 1048576;
        return AG();
    }

    @CheckResult
    @NonNull
    public g bm(boolean z) {
        if (this.aIw) {
            return clone().bm(z);
        }
        this.azk = z;
        this.aIk |= 524288;
        return AG();
    }

    @CheckResult
    @NonNull
    public g b(@NonNull com.bumptech.glide.load.engine.h hVar) {
        if (this.aIw) {
            return clone().b(hVar);
        }
        this.ayW = (com.bumptech.glide.load.engine.h) rx.checkNotNull(hVar);
        this.aIk |= 4;
        return AG();
    }

    @CheckResult
    @NonNull
    public g c(@NonNull Priority priority) {
        if (this.aIw) {
            return clone().c(priority);
        }
        this.ayV = (Priority) rx.checkNotNull(priority);
        this.aIk |= 8;
        return AG();
    }

    @CheckResult
    @NonNull
    public g n(@Nullable Drawable drawable) {
        if (this.aIw) {
            return clone().n(drawable);
        }
        this.aIo = drawable;
        this.aIk |= 64;
        return AG();
    }

    @CheckResult
    @NonNull
    public g cS(@DrawableRes int i) {
        if (this.aIw) {
            return clone().cS(i);
        }
        this.aIp = i;
        this.aIk |= 128;
        return AG();
    }

    @CheckResult
    @NonNull
    public g o(@Nullable Drawable drawable) {
        if (this.aIw) {
            return clone().o(drawable);
        }
        this.aIt = drawable;
        this.aIk |= 8192;
        return AG();
    }

    @CheckResult
    @NonNull
    public g cT(@DrawableRes int i) {
        if (this.aIw) {
            return clone().cT(i);
        }
        this.aIu = i;
        this.aIk |= 16384;
        return AG();
    }

    @CheckResult
    @NonNull
    public g p(@Nullable Drawable drawable) {
        if (this.aIw) {
            return clone().p(drawable);
        }
        this.aIm = drawable;
        this.aIk |= 16;
        return AG();
    }

    @CheckResult
    @NonNull
    public g cU(@DrawableRes int i) {
        if (this.aIw) {
            return clone().cU(i);
        }
        this.aIn = i;
        this.aIk |= 32;
        return AG();
    }

    @CheckResult
    @NonNull
    public g a(@Nullable Resources.Theme theme) {
        if (this.aIw) {
            return clone().a(theme);
        }
        this.aIv = theme;
        this.aIk |= 32768;
        return AG();
    }

    @CheckResult
    @NonNull
    public g bn(boolean z) {
        if (this.aIw) {
            return clone().bn(true);
        }
        this.ayB = !z;
        this.aIk |= 256;
        return AG();
    }

    @CheckResult
    @NonNull
    public g au(int i, int i2) {
        if (this.aIw) {
            return clone().au(i, i2);
        }
        this.aIr = i;
        this.aIq = i2;
        this.aIk |= 512;
        return AG();
    }

    @CheckResult
    @NonNull
    public g cV(int i) {
        return au(i, i);
    }

    @CheckResult
    @NonNull
    public g k(@NonNull com.bumptech.glide.load.d dVar) {
        if (this.aIw) {
            return clone().k(dVar);
        }
        this.ayM = (com.bumptech.glide.load.d) rx.checkNotNull(dVar);
        this.aIk |= 1024;
        return AG();
    }

    @CheckResult
    /* renamed from: Aq, reason: merged with bridge method [inline-methods] */
    public g clone() {
        try {
            g gVar = (g) super.clone();
            gVar.ayO = new com.bumptech.glide.load.g();
            gVar.ayO.a(this.ayO);
            gVar.ayS = new rp();
            gVar.ayS.putAll(this.ayS);
            gVar.aAH = false;
            gVar.aIw = false;
            return gVar;
        } catch (CloneNotSupportedException e) {
            throw new RuntimeException(e);
        }
    }

    @CheckResult
    @NonNull
    public <T> g c(@NonNull com.bumptech.glide.load.f<T> fVar, @NonNull T t) {
        if (this.aIw) {
            return clone().c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<T>>) fVar, (com.bumptech.glide.load.f<T>) t);
        }
        rx.checkNotNull(fVar);
        rx.checkNotNull(t);
        this.ayO.a(fVar, t);
        return AG();
    }

    @CheckResult
    @NonNull
    public g F(@NonNull Class<?> cls) {
        if (this.aIw) {
            return clone().F(cls);
        }
        this.ayQ = (Class) rx.checkNotNull(cls);
        this.aIk |= 4096;
        return AG();
    }

    public final boolean Ar() {
        return this.aIs;
    }

    public final boolean As() {
        return isSet(2048);
    }

    public final boolean isLocked() {
        return this.aAH;
    }

    @CheckResult
    @NonNull
    public g b(@NonNull Bitmap.CompressFormat compressFormat) {
        return c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<Bitmap.CompressFormat>>) com.bumptech.glide.load.resource.bitmap.e.aEt, (com.bumptech.glide.load.f<Bitmap.CompressFormat>) rx.checkNotNull(compressFormat));
    }

    @CheckResult
    @NonNull
    public g cW(@IntRange(from = 0, to = 100) int i) {
        return c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<Integer>>) com.bumptech.glide.load.resource.bitmap.e.aEs, (com.bumptech.glide.load.f<Integer>) Integer.valueOf(i));
    }

    @CheckResult
    @NonNull
    public g aa(@IntRange(from = 0) long j) {
        return c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<Long>>) aa.aFL, (com.bumptech.glide.load.f<Long>) Long.valueOf(j));
    }

    @CheckResult
    @NonNull
    public g b(@NonNull DecodeFormat decodeFormat) {
        rx.checkNotNull(decodeFormat);
        return c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<DecodeFormat>>) n.aFe, (com.bumptech.glide.load.f<DecodeFormat>) decodeFormat).c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<DecodeFormat>>) po.aFe, (com.bumptech.glide.load.f<DecodeFormat>) decodeFormat);
    }

    @CheckResult
    @NonNull
    public g At() {
        return c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<Boolean>>) n.aFh, (com.bumptech.glide.load.f<Boolean>) false);
    }

    @CheckResult
    @NonNull
    public g b(@NonNull DownsampleStrategy downsampleStrategy) {
        return c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<DownsampleStrategy>>) DownsampleStrategy.aFc, (com.bumptech.glide.load.f<DownsampleStrategy>) rx.checkNotNull(downsampleStrategy));
    }

    @CheckResult
    @NonNull
    public g cX(@IntRange(from = 0) int i) {
        return c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<Integer>>) op.aEn, (com.bumptech.glide.load.f<Integer>) Integer.valueOf(i));
    }

    @CheckResult
    @NonNull
    public g Au() {
        return a(DownsampleStrategy.aEW, new com.bumptech.glide.load.resource.bitmap.j());
    }

    @CheckResult
    @NonNull
    public g Av() {
        return b(DownsampleStrategy.aEW, new com.bumptech.glide.load.resource.bitmap.j());
    }

    @CheckResult
    @NonNull
    public g Aw() {
        return d(DownsampleStrategy.aEV, new q());
    }

    @CheckResult
    @NonNull
    public g Ax() {
        return c(DownsampleStrategy.aEV, new q());
    }

    @CheckResult
    @NonNull
    public g Ay() {
        return d(DownsampleStrategy.aEZ, new k());
    }

    @CheckResult
    @NonNull
    public g Az() {
        return c(DownsampleStrategy.aEZ, new k());
    }

    @CheckResult
    @NonNull
    public g AA() {
        return a(DownsampleStrategy.aEW, new l());
    }

    @CheckResult
    @NonNull
    public g AB() {
        return b(DownsampleStrategy.aEZ, new l());
    }

    @NonNull
    final g a(@NonNull DownsampleStrategy downsampleStrategy, @NonNull j<Bitmap> jVar) {
        if (this.aIw) {
            return clone().a(downsampleStrategy, jVar);
        }
        b(downsampleStrategy);
        return a(jVar, false);
    }

    @CheckResult
    @NonNull
    final g b(@NonNull DownsampleStrategy downsampleStrategy, @NonNull j<Bitmap> jVar) {
        if (this.aIw) {
            return clone().b(downsampleStrategy, jVar);
        }
        b(downsampleStrategy);
        return b(jVar);
    }

    @NonNull
    private g c(@NonNull DownsampleStrategy downsampleStrategy, @NonNull j<Bitmap> jVar) {
        return a(downsampleStrategy, jVar, true);
    }

    @NonNull
    private g d(@NonNull DownsampleStrategy downsampleStrategy, @NonNull j<Bitmap> jVar) {
        return a(downsampleStrategy, jVar, false);
    }

    @NonNull
    private g a(@NonNull DownsampleStrategy downsampleStrategy, @NonNull j<Bitmap> jVar, boolean z) {
        g b = z ? b(downsampleStrategy, jVar) : a(downsampleStrategy, jVar);
        b.ayY = true;
        return b;
    }

    @CheckResult
    @NonNull
    public g b(@NonNull j<Bitmap> jVar) {
        return a(jVar, true);
    }

    @CheckResult
    @NonNull
    public g a(@NonNull j<Bitmap>... jVarArr) {
        return a((j<Bitmap>) new com.bumptech.glide.load.e(jVarArr), true);
    }

    @CheckResult
    @NonNull
    public g c(@NonNull j<Bitmap> jVar) {
        return a(jVar, false);
    }

    @NonNull
    private g a(@NonNull j<Bitmap> jVar, boolean z) {
        if (this.aIw) {
            return clone().a(jVar, z);
        }
        p pVar = new p(jVar, z);
        a(Bitmap.class, jVar, z);
        a(Drawable.class, pVar, z);
        a(BitmapDrawable.class, pVar.zk(), z);
        a(pi.class, new pl(jVar), z);
        return AG();
    }

    @CheckResult
    @NonNull
    public <T> g a(@NonNull Class<T> cls, @NonNull j<T> jVar) {
        return a((Class) cls, (j) jVar, false);
    }

    @NonNull
    private <T> g a(@NonNull Class<T> cls, @NonNull j<T> jVar, boolean z) {
        if (this.aIw) {
            return clone().a(cls, jVar, z);
        }
        rx.checkNotNull(cls);
        rx.checkNotNull(jVar);
        this.ayS.put(cls, jVar);
        this.aIk |= 2048;
        this.aIs = true;
        this.aIk |= 65536;
        this.ayY = false;
        if (z) {
            this.aIk |= 131072;
            this.ayX = true;
        }
        return AG();
    }

    @CheckResult
    @NonNull
    public <T> g b(@NonNull Class<T> cls, @NonNull j<T> jVar) {
        return a((Class) cls, (j) jVar, true);
    }

    @CheckResult
    @NonNull
    public g AC() {
        if (this.aIw) {
            return clone().AC();
        }
        this.ayS.clear();
        this.aIk &= -2049;
        this.ayX = false;
        this.aIk &= -131073;
        this.aIs = false;
        this.aIk |= 65536;
        this.ayY = true;
        return AG();
    }

    @CheckResult
    @NonNull
    public g AD() {
        return c((com.bumptech.glide.load.f<com.bumptech.glide.load.f<Boolean>>) po.aGC, (com.bumptech.glide.load.f<Boolean>) true);
    }

    @CheckResult
    @NonNull
    public g g(@NonNull g gVar) {
        if (this.aIw) {
            return clone().g(gVar);
        }
        if (at(gVar.aIk, 2)) {
            this.aIl = gVar.aIl;
        }
        if (at(gVar.aIk, 262144)) {
            this.aIx = gVar.aIx;
        }
        if (at(gVar.aIk, 1048576)) {
            this.aAo = gVar.aAo;
        }
        if (at(gVar.aIk, 4)) {
            this.ayW = gVar.ayW;
        }
        if (at(gVar.aIk, 8)) {
            this.ayV = gVar.ayV;
        }
        if (at(gVar.aIk, 16)) {
            this.aIm = gVar.aIm;
        }
        if (at(gVar.aIk, 32)) {
            this.aIn = gVar.aIn;
        }
        if (at(gVar.aIk, 64)) {
            this.aIo = gVar.aIo;
        }
        if (at(gVar.aIk, 128)) {
            this.aIp = gVar.aIp;
        }
        if (at(gVar.aIk, 256)) {
            this.ayB = gVar.ayB;
        }
        if (at(gVar.aIk, 512)) {
            this.aIr = gVar.aIr;
            this.aIq = gVar.aIq;
        }
        if (at(gVar.aIk, 1024)) {
            this.ayM = gVar.ayM;
        }
        if (at(gVar.aIk, 4096)) {
            this.ayQ = gVar.ayQ;
        }
        if (at(gVar.aIk, 8192)) {
            this.aIt = gVar.aIt;
        }
        if (at(gVar.aIk, 16384)) {
            this.aIu = gVar.aIu;
        }
        if (at(gVar.aIk, 32768)) {
            this.aIv = gVar.aIv;
        }
        if (at(gVar.aIk, 65536)) {
            this.aIs = gVar.aIs;
        }
        if (at(gVar.aIk, 131072)) {
            this.ayX = gVar.ayX;
        }
        if (at(gVar.aIk, 2048)) {
            this.ayS.putAll(gVar.ayS);
            this.ayY = gVar.ayY;
        }
        if (at(gVar.aIk, 524288)) {
            this.azk = gVar.azk;
        }
        if (!this.aIs) {
            this.ayS.clear();
            this.aIk &= -2049;
            this.ayX = false;
            this.aIk &= -131073;
            this.ayY = true;
        }
        this.aIk |= gVar.aIk;
        this.ayO.a(gVar.ayO);
        return AG();
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return Float.compare(gVar.aIl, this.aIl) == 0 && this.aIn == gVar.aIn && rz.f(this.aIm, gVar.aIm) && this.aIp == gVar.aIp && rz.f(this.aIo, gVar.aIo) && this.aIu == gVar.aIu && rz.f(this.aIt, gVar.aIt) && this.ayB == gVar.ayB && this.aIq == gVar.aIq && this.aIr == gVar.aIr && this.ayX == gVar.ayX && this.aIs == gVar.aIs && this.aIx == gVar.aIx && this.azk == gVar.azk && this.ayW.equals(gVar.ayW) && this.ayV == gVar.ayV && this.ayO.equals(gVar.ayO) && this.ayS.equals(gVar.ayS) && this.ayQ.equals(gVar.ayQ) && rz.f(this.ayM, gVar.ayM) && rz.f(this.aIv, gVar.aIv);
    }

    public int hashCode() {
        return rz.c(this.aIv, rz.c(this.ayM, rz.c(this.ayQ, rz.c(this.ayS, rz.c(this.ayO, rz.c(this.ayV, rz.c(this.ayW, rz.f(this.azk, rz.f(this.aIx, rz.f(this.aIs, rz.f(this.ayX, rz.hashCode(this.aIr, rz.hashCode(this.aIq, rz.f(this.ayB, rz.c(this.aIt, rz.hashCode(this.aIu, rz.c(this.aIo, rz.hashCode(this.aIp, rz.c(this.aIm, rz.hashCode(this.aIn, rz.hashCode(this.aIl)))))))))))))))))))));
    }

    @NonNull
    public g AE() {
        this.aAH = true;
        return this;
    }

    @NonNull
    public g AF() {
        if (this.aAH && !this.aIw) {
            throw new IllegalStateException("You cannot auto lock an already locked options object, try clone() first");
        }
        this.aIw = true;
        return AE();
    }

    @NonNull
    private g AG() {
        if (this.aAH) {
            throw new IllegalStateException("You cannot modify locked RequestOptions, consider clone()");
        }
        return this;
    }

    protected boolean AH() {
        return this.aIw;
    }

    public final boolean AI() {
        return isSet(4);
    }

    public final boolean AJ() {
        return isSet(256);
    }

    @NonNull
    public final Map<Class<?>, j<?>> AK() {
        return this.ayS;
    }

    public final boolean AL() {
        return this.ayX;
    }

    @NonNull
    public final com.bumptech.glide.load.g xm() {
        return this.ayO;
    }

    @NonNull
    public final Class<?> xV() {
        return this.ayQ;
    }

    @NonNull
    public final com.bumptech.glide.load.engine.h xk() {
        return this.ayW;
    }

    @Nullable
    public final Drawable AM() {
        return this.aIm;
    }

    public final int AN() {
        return this.aIn;
    }

    public final int AO() {
        return this.aIp;
    }

    @Nullable
    public final Drawable AP() {
        return this.aIo;
    }

    public final int AQ() {
        return this.aIu;
    }

    @Nullable
    public final Drawable AR() {
        return this.aIt;
    }

    @Nullable
    public final Resources.Theme getTheme() {
        return this.aIv;
    }

    public final boolean AS() {
        return this.ayB;
    }

    @NonNull
    public final com.bumptech.glide.load.d xn() {
        return this.ayM;
    }

    public final boolean AT() {
        return isSet(8);
    }

    @NonNull
    public final Priority xl() {
        return this.ayV;
    }

    public final int AU() {
        return this.aIr;
    }

    public final boolean AV() {
        return rz.ay(this.aIr, this.aIq);
    }

    public final int AW() {
        return this.aIq;
    }

    public final float AX() {
        return this.aIl;
    }

    boolean xr() {
        return this.ayY;
    }

    private boolean isSet(int i) {
        return at(this.aIk, i);
    }

    public final boolean AY() {
        return this.aIx;
    }

    public final boolean AZ() {
        return this.aAo;
    }

    public final boolean Ba() {
        return this.azk;
    }
}
