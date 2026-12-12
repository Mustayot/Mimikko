package com.tencent.bugly.beta.upgrade;

import android.os.Parcel;
import android.os.Parcelable;
import com.tencent.bugly.beta.global.e;
import com.tencent.bugly.crashreport.common.strategy.StrategyBean;
import com.tencent.bugly.proguard.ah;
import com.tencent.bugly.proguard.bg;
import com.tencent.bugly.proguard.m;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class BetaUploadStrategy implements Parcelable, Parcelable.Creator<BetaUploadStrategy> {
    public static final Parcelable.Creator<BetaUploadStrategy> CREATOR = new BetaUploadStrategy();
    public bg a;
    public long b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public BetaUploadStrategy() {
        this.a = new bg();
        this.a.b = true;
        this.a.c = true;
        if (e.E.Q) {
            this.a.d = StrategyBean.b;
            this.a.e = StrategyBean.b;
        } else {
            this.a.d = "http://android.bugly.qq.com/rqd/async";
            this.a.e = "http://android.bugly.qq.com/rqd/async";
        }
        long currentTimeMillis = System.currentTimeMillis();
        this.a.h = currentTimeMillis;
        this.b = currentTimeMillis;
    }

    public BetaUploadStrategy(Parcel parcel) {
        this.a = (bg) ah.a(parcel.createByteArray(), bg.class);
        this.b = parcel.readLong();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeByteArray(ah.a((m) this.a));
        parcel.writeLong(this.b);
    }

    @Override // android.os.Parcelable.Creator
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public BetaUploadStrategy createFromParcel(Parcel parcel) {
        return new BetaUploadStrategy(parcel);
    }

    @Override // android.os.Parcelable.Creator
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public BetaUploadStrategy[] newArray(int i) {
        return new BetaUploadStrategy[i];
    }
}
