package com.mimikko.schedule.utils.audiopicker;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes2.dex */
class BaseFile implements Parcelable {
    public static final Parcelable.Creator<BaseFile> CREATOR = new Parcelable.Creator<BaseFile>() { // from class: com.mimikko.schedule.utils.audiopicker.BaseFile.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: oD, reason: merged with bridge method [inline-methods] */
        public BaseFile[] newArray(int i) {
            return new BaseFile[i];
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: H, reason: merged with bridge method [inline-methods] */
        public BaseFile createFromParcel(Parcel parcel) {
            BaseFile baseFile = new BaseFile();
            baseFile.id = parcel.readLong();
            baseFile.name = parcel.readString();
            baseFile.path = parcel.readString();
            baseFile.size = parcel.readLong();
            baseFile.ddV = parcel.readString();
            baseFile.bucketName = parcel.readString();
            baseFile.ddW = parcel.readLong();
            baseFile.cCk = parcel.readByte() != 0;
            return baseFile;
        }
    };
    private String bucketName;
    private boolean cCk;
    private String ddV;
    private long ddW;
    private long id;
    private String name;
    private String path;
    private long size;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    BaseFile() {
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof BaseFile) {
            return this.path.equals(((BaseFile) obj).path);
        }
        return false;
    }

    public int hashCode() {
        return this.path.hashCode();
    }

    public long getId() {
        return this.id;
    }

    public void setId(long j) {
        this.id = j;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public String getPath() {
        return this.path;
    }

    public void setPath(String str) {
        this.path = str;
    }

    public long getSize() {
        return this.size;
    }

    public void setSize(long j) {
        this.size = j;
    }

    public String axj() {
        return this.ddV;
    }

    public void ja(String str) {
        this.ddV = str;
    }

    public String getBucketName() {
        return this.bucketName;
    }

    public void setBucketName(String str) {
        this.bucketName = str;
    }

    public long getDate() {
        return this.ddW;
    }

    public void setDate(long j) {
        this.ddW = j;
    }

    public boolean isSelected() {
        return this.cCk;
    }

    public void setSelected(boolean z) {
        this.cCk = z;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeLong(this.id);
        parcel.writeString(this.name);
        parcel.writeString(this.path);
        parcel.writeLong(this.size);
        parcel.writeString(this.ddV);
        parcel.writeString(this.bucketName);
        parcel.writeLong(this.ddW);
        parcel.writeByte(this.cCk ? (byte) 1 : (byte) 0);
    }
}
