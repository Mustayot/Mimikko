package com.mimikko.servant.beans;

import android.os.Parcel;
import android.os.Parcelable;
import def.zt;
import java.util.List;

/* loaded from: classes2.dex */
public class ServantAppearance implements Parcelable {
    public static final Parcelable.Creator<ServantAppearance> CREATOR = new Parcelable.Creator<ServantAppearance>() { // from class: com.mimikko.servant.beans.ServantAppearance.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantAppearance createFromParcel(Parcel parcel) {
            return new ServantAppearance(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantAppearance[] newArray(int i) {
            return new ServantAppearance[i];
        }
    };

    @zt("ColourList")
    private List<ServantColor> colors;

    @zt("CommodityImageUrl")
    private String cover;

    @zt("AppearanceDisplayName")
    private String displayName;

    @zt("CommodityPacksMd5")
    private String hash;

    @zt("ServantAppearanceId")
    private String id;

    @zt("AppearanceName")
    private String name;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public ServantAppearance() {
    }

    protected ServantAppearance(Parcel parcel) {
        this.id = parcel.readString();
        this.colors = parcel.createTypedArrayList(ServantColor.CREATOR);
        this.name = parcel.readString();
        this.displayName = parcel.readString();
        this.cover = parcel.readString();
        this.hash = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.id);
        parcel.writeTypedList(this.colors);
        parcel.writeString(this.name);
        parcel.writeString(this.displayName);
        parcel.writeString(this.cover);
        parcel.writeString(this.hash);
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public List<ServantColor> getColors() {
        return this.colors;
    }

    public void setColors(List<ServantColor> list) {
        this.colors = list;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public String getDisplayName() {
        return this.displayName;
    }

    public void setDisplayName(String str) {
        this.displayName = str;
    }

    public String getCover() {
        return this.cover;
    }

    public void setCover(String str) {
        this.cover = str;
    }

    public String getHash() {
        return this.hash;
    }

    public void setHash(String str) {
        this.hash = str;
    }

    public String toString() {
        return "ServantAppearance{id='" + this.id + "', colors=" + this.colors + ", name='" + this.name + "', displayName='" + this.displayName + "', cover='" + this.cover + "', hash='" + this.hash + "'}";
    }
}
