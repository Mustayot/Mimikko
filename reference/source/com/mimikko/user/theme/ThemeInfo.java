package com.mimikko.user.theme;

import android.os.Parcel;
import android.os.Parcelable;
import com.mimikko.user.enums.ThemeType;
import def.zt;
import java.util.Objects;

/* loaded from: classes2.dex */
public class ThemeInfo implements Parcelable, Cloneable {
    public static final Parcelable.Creator<ThemeInfo> CREATOR = new Parcelable.Creator<ThemeInfo>() { // from class: com.mimikko.user.theme.ThemeInfo.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: K, reason: merged with bridge method [inline-methods] */
        public ThemeInfo createFromParcel(Parcel parcel) {
            return new ThemeInfo(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: pu, reason: merged with bridge method [inline-methods] */
        public ThemeInfo[] newArray(int i) {
            return new ThemeInfo[i];
        }
    };

    @zt("alpha")
    private int alpha;

    @zt("typeId")
    private int dvh;

    @zt("fuzzy")
    private int dvi;

    @zt("primaryColor")
    private int dvj;

    @zt("imageUrl")
    private String imageUrl;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public ThemeInfo() {
    }

    public ThemeInfo(int i, int i2, int i3, String str, int i4) {
        this.dvh = i;
        this.dvi = i2;
        this.alpha = i3;
        this.imageUrl = str;
        this.dvj = i4;
    }

    public int aCM() {
        return this.dvh;
    }

    public void pr(int i) {
        this.dvh = i;
    }

    public int aCN() {
        return this.dvi;
    }

    public void ps(int i) {
        this.dvi = i;
    }

    public int getAlpha() {
        return this.alpha;
    }

    public void setAlpha(int i) {
        this.alpha = i;
    }

    public String getImageUrl() {
        return this.imageUrl;
    }

    public void setImageUrl(String str) {
        this.imageUrl = str;
    }

    public int getPrimaryColor() {
        return this.dvj;
    }

    public void pt(int i) {
        this.dvj = i;
    }

    public boolean aCO() {
        return this.dvh == ThemeType.CUSTOM.id;
    }

    public boolean aCP() {
        return this.dvh == ThemeType.DEFAULT.id;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ThemeInfo)) {
            return false;
        }
        ThemeInfo themeInfo = (ThemeInfo) obj;
        return aCM() == themeInfo.aCM() && aCN() == themeInfo.aCN() && getAlpha() == themeInfo.getAlpha() && getPrimaryColor() == themeInfo.getPrimaryColor() && Objects.equals(getImageUrl(), themeInfo.getImageUrl());
    }

    public int hashCode() {
        return Objects.hash(Integer.valueOf(aCM()), Integer.valueOf(aCN()), Integer.valueOf(getAlpha()), getImageUrl(), Integer.valueOf(getPrimaryColor()));
    }

    public String toString() {
        return "ThemeInfo{typeId=" + this.dvh + ", fuzzy=" + this.dvi + ", alpha=" + this.alpha + ", imageUrl='" + this.imageUrl + "', primaryColor=" + this.dvj + '}';
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.dvh);
        parcel.writeInt(this.dvi);
        parcel.writeInt(this.alpha);
        parcel.writeString(this.imageUrl);
        parcel.writeInt(this.dvj);
    }

    protected ThemeInfo(Parcel parcel) {
        this.dvh = parcel.readInt();
        this.dvi = parcel.readInt();
        this.alpha = parcel.readInt();
        this.imageUrl = parcel.readString();
        this.dvj = parcel.readInt();
    }
}
