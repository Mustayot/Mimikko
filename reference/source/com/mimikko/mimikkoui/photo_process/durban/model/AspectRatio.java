package com.mimikko.mimikkoui.photo_process.durban.model;

import android.os.Parcel;
import android.os.Parcelable;
import android.support.annotation.Nullable;

/* loaded from: classes2.dex */
public class AspectRatio implements Parcelable {
    public static final Parcelable.Creator<AspectRatio> CREATOR = new Parcelable.Creator<AspectRatio>() { // from class: com.mimikko.mimikkoui.photo_process.durban.model.AspectRatio.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: D, reason: merged with bridge method [inline-methods] */
        public AspectRatio createFromParcel(Parcel parcel) {
            return new AspectRatio(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: nl, reason: merged with bridge method [inline-methods] */
        public AspectRatio[] newArray(int i) {
            return new AspectRatio[i];
        }
    };

    @Nullable
    private final String cIO;
    private final float cIP;
    private final float cIQ;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public AspectRatio(@Nullable String str, float f, float f2) {
        this.cIO = str;
        this.cIP = f;
        this.cIQ = f2;
    }

    protected AspectRatio(Parcel parcel) {
        this.cIO = parcel.readString();
        this.cIP = parcel.readFloat();
        this.cIQ = parcel.readFloat();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.cIO);
        parcel.writeFloat(this.cIP);
        parcel.writeFloat(this.cIQ);
    }

    @Nullable
    public String arH() {
        return this.cIO;
    }

    public float arI() {
        return this.cIP;
    }

    public float arJ() {
        return this.cIQ;
    }
}
