package org.slf4j.event;

import def.ckn;
import def.ckz;

/* compiled from: SubstituteLoggingEvent.java */
/* loaded from: classes2.dex */
public class d implements c {
    Object[] efA;
    ckz eft;
    Level efw;
    ckn efx;
    String efy;
    String efz;
    String message;
    Throwable throwable;
    long timeStamp;

    @Override // org.slf4j.event.c
    public Level baA() {
        return this.efw;
    }

    public void a(Level level) {
        this.efw = level;
    }

    @Override // org.slf4j.event.c
    public ckn baB() {
        return this.efx;
    }

    public void a(ckn cknVar) {
        this.efx = cknVar;
    }

    @Override // org.slf4j.event.c
    public String getLoggerName() {
        return this.efy;
    }

    public void setLoggerName(String str) {
        this.efy = str;
    }

    public ckz baE() {
        return this.eft;
    }

    public void a(ckz ckzVar) {
        this.eft = ckzVar;
    }

    @Override // org.slf4j.event.c
    public String getMessage() {
        return this.message;
    }

    public void setMessage(String str) {
        this.message = str;
    }

    @Override // org.slf4j.event.c
    public Object[] baD() {
        return this.efA;
    }

    public void az(Object[] objArr) {
        this.efA = objArr;
    }

    @Override // org.slf4j.event.c
    public long getTimeStamp() {
        return this.timeStamp;
    }

    public void setTimeStamp(long j) {
        this.timeStamp = j;
    }

    @Override // org.slf4j.event.c
    public String baC() {
        return this.efz;
    }

    public void pM(String str) {
        this.efz = str;
    }

    @Override // org.slf4j.event.c
    public Throwable getThrowable() {
        return this.throwable;
    }

    public void T(Throwable th) {
        this.throwable = th;
    }
}
