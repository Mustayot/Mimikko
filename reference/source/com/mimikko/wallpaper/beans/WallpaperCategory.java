package com.mimikko.wallpaper.beans;

import android.os.Parcel;
import android.os.Parcelable;
import def.zt;
import java.util.Date;
import java.util.List;

/* loaded from: classes2.dex */
public class WallpaperCategory implements Parcelable {
    public static final Parcelable.Creator<WallpaperCategory> CREATOR = new Parcelable.Creator<WallpaperCategory>() { // from class: com.mimikko.wallpaper.beans.WallpaperCategory.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public WallpaperCategory createFromParcel(Parcel parcel) {
            return new WallpaperCategory(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public WallpaperCategory[] newArray(int i) {
            return new WallpaperCategory[i];
        }
    };

    @zt("Blocked")
    private boolean blocked;

    @zt("WallpaperCategoryCollectionItems")
    private List<WallpaperCollectionWrapper> collections;

    @zt("CreationTime")
    private Date creationTime;

    @zt("WallpaperCategoryId")
    private String id;

    @zt("Index")
    private int index;

    @zt("Name")
    private String name;

    @zt("IsShownTop")
    private boolean shownTop;

    @zt("IsSpecial")
    private boolean special;

    @zt("Tags")
    private String[] tags;

    @zt("Url")
    private String url;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public WallpaperCategory() {
    }

    protected WallpaperCategory(Parcel parcel) {
        this.id = parcel.readString();
        this.url = parcel.readString();
        this.name = parcel.readString();
        this.index = parcel.readInt();
        this.blocked = parcel.readByte() != 0;
        this.special = parcel.readByte() != 0;
        this.shownTop = parcel.readByte() != 0;
        this.tags = parcel.createStringArray();
        this.collections = parcel.createTypedArrayList(WallpaperCollectionWrapper.CREATOR);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.id);
        parcel.writeString(this.url);
        parcel.writeString(this.name);
        parcel.writeInt(this.index);
        parcel.writeByte(this.blocked ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.special ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.shownTop ? (byte) 1 : (byte) 0);
        parcel.writeStringArray(this.tags);
        parcel.writeTypedList(this.collections);
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
    }

    public String getUrl() {
        return this.url;
    }

    public void setUrl(String str) {
        this.url = str;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public int getIndex() {
        return this.index;
    }

    public void setIndex(int i) {
        this.index = i;
    }

    public boolean isBlocked() {
        return this.blocked;
    }

    public void setBlocked(boolean z) {
        this.blocked = z;
    }

    public boolean isSpecial() {
        return this.special;
    }

    public void setSpecial(boolean z) {
        this.special = z;
    }

    public boolean isShownTop() {
        return this.shownTop;
    }

    public void setShownTop(boolean z) {
        this.shownTop = z;
    }

    public Date getCreationTime() {
        return this.creationTime;
    }

    public void setCreationTime(Date date) {
        this.creationTime = date;
    }

    public String[] getTags() {
        return this.tags;
    }

    public void setTags(String[] strArr) {
        this.tags = strArr;
    }

    public List<WallpaperCollectionWrapper> getCollections() {
        return this.collections;
    }

    public void setCollections(List<WallpaperCollectionWrapper> list) {
        this.collections = list;
    }
}
