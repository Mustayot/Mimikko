package com.mimikko.mimikkoui.launcher_info_assistant.bangumi.model;

import android.os.Parcel;
import android.os.Parcelable;
import def.bfx;

/* loaded from: classes2.dex */
public class BanTabModel extends bfx.b implements Parcelable {
    public static final Parcelable.Creator<BanTabModel> CREATOR = new Parcelable.Creator<BanTabModel>() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.model.BanTabModel.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: x, reason: merged with bridge method [inline-methods] */
        public BanTabModel createFromParcel(Parcel parcel) {
            return new BanTabModel(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: lV, reason: merged with bridge method [inline-methods] */
        public BanTabModel[] newArray(int i) {
            return new BanTabModel[i];
        }
    };
    public int weekDay;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public BanTabModel() {
    }

    protected BanTabModel(Parcel parcel) {
        this.weekDay = parcel.readInt();
        this.title = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.weekDay);
        parcel.writeString(this.title);
    }
}
