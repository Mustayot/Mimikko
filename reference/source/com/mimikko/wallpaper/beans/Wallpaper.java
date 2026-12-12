package com.mimikko.wallpaper.beans;

import android.os.Parcel;
import android.os.Parcelable;
import def.zt;
import java.util.Date;

/* loaded from: classes2.dex */
public class Wallpaper implements Parcelable {
    public static final Parcelable.Creator<Wallpaper> CREATOR = new Parcelable.Creator<Wallpaper>() { // from class: com.mimikko.wallpaper.beans.Wallpaper.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Wallpaper createFromParcel(Parcel parcel) {
            return new Wallpaper(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public Wallpaper[] newArray(int i) {
            return new Wallpaper[i];
        }
    };

    @zt("Blocked")
    private boolean blocked;

    @zt("CreationTime")
    private Date creationTime;

    @zt("Description")
    private String description;

    @zt("Favourites")
    private long favourites;

    @zt("WallpaperId")
    private String id;

    @zt("Index")
    private int index;

    @zt("Tags")
    private String[] tags;

    @zt("Title")
    private String title;

    @zt("Url")
    private String url;

    @zt("Usages")
    private long usages;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    protected Wallpaper(Parcel parcel) {
        this.id = parcel.readString();
        this.title = parcel.readString();
        this.description = parcel.readString();
        this.url = parcel.readString();
        this.index = parcel.readInt();
        this.usages = parcel.readLong();
        this.favourites = parcel.readLong();
        this.blocked = parcel.readByte() != 0;
        this.tags = parcel.createStringArray();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.id);
        parcel.writeString(this.title);
        parcel.writeString(this.description);
        parcel.writeString(this.url);
        parcel.writeInt(this.index);
        parcel.writeLong(this.usages);
        parcel.writeLong(this.favourites);
        parcel.writeByte(this.blocked ? (byte) 1 : (byte) 0);
        parcel.writeStringArray(this.tags);
    }

    public String getId() {
        return this.id;
    }

    public void setId(String str) {
        this.id = str;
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

    public String getUrl() {
        return this.url;
    }

    public void setUrl(String str) {
        this.url = str;
    }

    public int getIndex() {
        return this.index;
    }

    public void setIndex(int i) {
        this.index = i;
    }

    public long getUsages() {
        return this.usages;
    }

    public void setUsages(long j) {
        this.usages = j;
    }

    public long getFavourites() {
        return this.favourites;
    }

    public void setFavourites(long j) {
        this.favourites = j;
    }

    public boolean isBlocked() {
        return this.blocked;
    }

    public void setBlocked(boolean z) {
        this.blocked = z;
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
}
