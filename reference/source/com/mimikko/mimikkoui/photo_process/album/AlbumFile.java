package com.mimikko.mimikkoui.photo_process.album;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* loaded from: classes2.dex */
public class AlbumFile implements Parcelable, Comparable<AlbumFile> {
    public static final Parcelable.Creator<AlbumFile> CREATOR = new Parcelable.Creator<AlbumFile>() { // from class: com.mimikko.mimikkoui.photo_process.album.AlbumFile.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: y, reason: merged with bridge method [inline-methods] */
        public AlbumFile createFromParcel(Parcel parcel) {
            return new AlbumFile(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: mv, reason: merged with bridge method [inline-methods] */
        public AlbumFile[] newArray(int i) {
            return new AlbumFile[i];
        }
    };
    public static final int TYPE_IMAGE = 1;
    public static final int TYPE_VIDEO = 2;
    public static final int cDI = 0;
    private String cDJ;
    private int cDK;
    private String cDL;
    private long cDM;
    private long cDN;
    private float cDO;
    private float cDP;
    private long cDQ;
    private String cDR;
    private int cDS;
    private boolean cDT;
    private boolean cDU;
    private String mBucketName;
    private long mDuration;
    private int mHeight;
    private String mName;
    private String mPath;
    private int mWidth;

    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface a {
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public AlbumFile() {
        this.cDU = true;
    }

    @Override // java.lang.Comparable
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(AlbumFile albumFile) {
        long apX = albumFile.apX() - apX();
        if (apX > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        if (apX < -2147483647L) {
            return -2147483647;
        }
        return (int) apX;
    }

    public boolean equals(Object obj) {
        if (obj != null) {
            AlbumFile albumFile = (AlbumFile) obj;
            if (!TextUtils.isEmpty(this.mPath) && !TextUtils.isEmpty(albumFile.getPath())) {
                return this.mPath.equals(albumFile.getPath());
            }
        }
        return super.equals(obj);
    }

    public int hashCode() {
        return (this.cDK + this.mPath).hashCode();
    }

    public String getPath() {
        return this.mPath;
    }

    public void setPath(String str) {
        this.mPath = str;
    }

    public String getName() {
        return this.mName;
    }

    public void setName(String str) {
        this.mName = str;
    }

    public String getTitle() {
        return this.cDJ;
    }

    public void setTitle(String str) {
        this.cDJ = str;
    }

    public int apW() {
        return this.cDK;
    }

    public void mt(int i) {
        this.cDK = i;
    }

    public String getBucketName() {
        return this.mBucketName;
    }

    public void setBucketName(String str) {
        this.mBucketName = str;
    }

    public String getMimeType() {
        return this.cDL;
    }

    public void setMimeType(String str) {
        this.cDL = str;
    }

    public long apX() {
        return this.cDM;
    }

    public void cq(long j) {
        this.cDM = j;
    }

    public long apY() {
        return this.cDN;
    }

    public void cr(long j) {
        this.cDN = j;
    }

    public float apZ() {
        return this.cDO;
    }

    public void bf(float f) {
        this.cDO = f;
    }

    public float aqa() {
        return this.cDP;
    }

    public void bg(float f) {
        this.cDP = f;
    }

    public long getSize() {
        return this.cDQ;
    }

    public void setSize(long j) {
        this.cDQ = j;
    }

    public long getDuration() {
        return this.mDuration;
    }

    public void setDuration(long j) {
        this.mDuration = j;
    }

    public String aqb() {
        return this.cDR;
    }

    public void ho(String str) {
        this.cDR = str;
    }

    public int getWidth() {
        return this.mWidth;
    }

    public void setWidth(int i) {
        this.mWidth = i;
    }

    public int getHeight() {
        return this.mHeight;
    }

    public void setHeight(int i) {
        this.mHeight = i;
    }

    public int aqc() {
        return this.cDS;
    }

    public void mu(int i) {
        this.cDS = i;
    }

    public boolean isChecked() {
        return this.cDT;
    }

    public void setChecked(boolean z) {
        this.cDT = z;
    }

    public boolean isEnable() {
        return this.cDU;
    }

    public void setEnable(boolean z) {
        this.cDU = z;
    }

    protected AlbumFile(Parcel parcel) {
        this.cDU = true;
        this.mPath = parcel.readString();
        this.mName = parcel.readString();
        this.cDJ = parcel.readString();
        this.cDK = parcel.readInt();
        this.mBucketName = parcel.readString();
        this.cDL = parcel.readString();
        this.cDM = parcel.readLong();
        this.cDN = parcel.readLong();
        this.cDO = parcel.readFloat();
        this.cDP = parcel.readFloat();
        this.cDQ = parcel.readLong();
        this.mDuration = parcel.readLong();
        this.cDR = parcel.readString();
        this.mWidth = parcel.readInt();
        this.mHeight = parcel.readInt();
        this.cDS = parcel.readInt();
        this.cDT = parcel.readByte() != 0;
        this.cDU = parcel.readByte() != 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.mPath);
        parcel.writeString(this.mName);
        parcel.writeString(this.cDJ);
        parcel.writeInt(this.cDK);
        parcel.writeString(this.mBucketName);
        parcel.writeString(this.cDL);
        parcel.writeLong(this.cDM);
        parcel.writeLong(this.cDN);
        parcel.writeFloat(this.cDO);
        parcel.writeFloat(this.cDP);
        parcel.writeLong(this.cDQ);
        parcel.writeLong(this.mDuration);
        parcel.writeString(this.cDR);
        parcel.writeInt(this.mWidth);
        parcel.writeInt(this.mHeight);
        parcel.writeInt(this.cDS);
        parcel.writeByte(this.cDT ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.cDU ? (byte) 1 : (byte) 0);
    }
}
