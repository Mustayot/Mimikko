package com.bumptech.glide.load.engine;

import android.support.annotation.NonNull;
import def.rx;
import java.security.MessageDigest;
import java.util.Map;

/* compiled from: EngineKey.java */
/* loaded from: classes.dex */
class l implements com.bumptech.glide.load.d {
    private final Class<?> avo;
    private final Object avr;
    private final com.bumptech.glide.load.d ayM;
    private final com.bumptech.glide.load.g ayO;
    private final Class<?> ayQ;
    private final Map<Class<?>, com.bumptech.glide.load.j<?>> ayS;
    private int hashCode;
    private final int height;
    private final int width;

    l(Object obj, com.bumptech.glide.load.d dVar, int i, int i2, Map<Class<?>, com.bumptech.glide.load.j<?>> map, Class<?> cls, Class<?> cls2, com.bumptech.glide.load.g gVar) {
        this.avr = rx.checkNotNull(obj);
        this.ayM = (com.bumptech.glide.load.d) rx.checkNotNull(dVar, "Signature must not be null");
        this.width = i;
        this.height = i2;
        this.ayS = (Map) rx.checkNotNull(map);
        this.ayQ = (Class) rx.checkNotNull(cls, "Resource class must not be null");
        this.avo = (Class) rx.checkNotNull(cls2, "Transcode class must not be null");
        this.ayO = (com.bumptech.glide.load.g) rx.checkNotNull(gVar);
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        if (!(obj instanceof l)) {
            return false;
        }
        l lVar = (l) obj;
        return this.avr.equals(lVar.avr) && this.ayM.equals(lVar.ayM) && this.height == lVar.height && this.width == lVar.width && this.ayS.equals(lVar.ayS) && this.ayQ.equals(lVar.ayQ) && this.avo.equals(lVar.avo) && this.ayO.equals(lVar.ayO);
    }

    @Override // com.bumptech.glide.load.d
    public int hashCode() {
        if (this.hashCode == 0) {
            this.hashCode = this.avr.hashCode();
            this.hashCode = (this.hashCode * 31) + this.ayM.hashCode();
            this.hashCode = (this.hashCode * 31) + this.width;
            this.hashCode = (this.hashCode * 31) + this.height;
            this.hashCode = (this.hashCode * 31) + this.ayS.hashCode();
            this.hashCode = (this.hashCode * 31) + this.ayQ.hashCode();
            this.hashCode = (this.hashCode * 31) + this.avo.hashCode();
            this.hashCode = (this.hashCode * 31) + this.ayO.hashCode();
        }
        return this.hashCode;
    }

    public String toString() {
        return "EngineKey{model=" + this.avr + ", width=" + this.width + ", height=" + this.height + ", resourceClass=" + this.ayQ + ", transcodeClass=" + this.avo + ", signature=" + this.ayM + ", hashCode=" + this.hashCode + ", transformations=" + this.ayS + ", options=" + this.ayO + '}';
    }

    @Override // com.bumptech.glide.load.d
    public void a(@NonNull MessageDigest messageDigest) {
        throw new UnsupportedOperationException();
    }
}
