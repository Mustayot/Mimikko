package com.mimikko.mimikkoui.user_library.models;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes2.dex */
public class SignRecordInfo implements Parcelable {
    public static final Parcelable.Creator<SignRecordInfo> CREATOR = new Parcelable.Creator<SignRecordInfo>() { // from class: com.mimikko.mimikkoui.user_library.models.SignRecordInfo.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: F, reason: merged with bridge method [inline-methods] */
        public SignRecordInfo createFromParcel(Parcel parcel) {
            return new SignRecordInfo(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: ok, reason: merged with bridge method [inline-methods] */
        public SignRecordInfo[] newArray(int i) {
            return new SignRecordInfo[i];
        }
    };
    private long cZk;
    private long cZl;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public SignRecordInfo(long j, long j2) {
        this.cZk = j;
        this.cZl = j2;
    }

    public long avy() {
        return this.cZk;
    }

    public void cG(long j) {
        this.cZk = j;
    }

    public long avz() {
        return this.cZl;
    }

    public void cH(long j) {
        this.cZl = j;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeLong(this.cZk);
        parcel.writeLong(this.cZl);
    }

    public SignRecordInfo() {
    }

    protected SignRecordInfo(Parcel parcel) {
        this.cZk = parcel.readLong();
        this.cZl = parcel.readLong();
    }
}
