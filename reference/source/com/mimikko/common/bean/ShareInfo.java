package com.mimikko.common.bean;

import android.os.Parcel;
import android.os.Parcelable;
import def.zt;

/* loaded from: classes.dex */
public class ShareInfo implements Parcelable {
    public static final Parcelable.Creator<ShareInfo> CREATOR = new Parcelable.Creator<ShareInfo>() { // from class: com.mimikko.common.bean.ShareInfo.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: t, reason: merged with bridge method [inline-methods] */
        public ShareInfo createFromParcel(Parcel parcel) {
            return new ShareInfo(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: jh, reason: merged with bridge method [inline-methods] */
        public ShareInfo[] newArray(int i) {
            return new ShareInfo[i];
        }
    };

    @zt("PictureUrl")
    private String bHU;

    @zt("Url")
    private String bHV;

    @zt("Description")
    private String description;

    @zt("Title")
    private String title;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public ShareInfo() {
    }

    protected ShareInfo(Parcel parcel) {
        this.title = parcel.readString();
        this.description = parcel.readString();
        this.bHU = parcel.readString();
        this.bHV = parcel.readString();
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public String getDescription() {
        return this.description;
    }

    public void setDescription(String str) {
        this.description = str;
    }

    public String XD() {
        return this.bHU;
    }

    public void ev(String str) {
        this.bHU = str;
    }

    public String XE() {
        return this.bHV;
    }

    public void ew(String str) {
        this.bHV = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.title);
        parcel.writeString(this.description);
        parcel.writeString(this.bHU);
        parcel.writeString(this.bHV);
    }

    public String toString() {
        return "ShareInfo{title='" + this.title + "', description='" + this.description + "', pic='" + this.bHU + "', link='" + this.bHV + "'}";
    }
}
