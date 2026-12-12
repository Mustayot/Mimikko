package com.liulishuo.filedownloader.model;

import android.content.ContentValues;
import android.os.Parcel;
import android.os.Parcelable;
import def.apf;
import java.io.File;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

/* loaded from: classes.dex */
public class FileDownloadModel implements Parcelable {
    public static final Parcelable.Creator<FileDownloadModel> CREATOR = new Parcelable.Creator<FileDownloadModel>() { // from class: com.liulishuo.filedownloader.model.FileDownloadModel.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: r, reason: merged with bridge method [inline-methods] */
        public FileDownloadModel createFromParcel(Parcel parcel) {
            return new FileDownloadModel(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: iF, reason: merged with bridge method [inline-methods] */
        public FileDownloadModel[] newArray(int i) {
            return new FileDownloadModel[i];
        }
    };
    public static final String ETAG = "etag";
    public static final String FILENAME = "filename";
    public static final String ID = "_id";
    public static final String STATUS = "status";
    public static final String URL = "url";
    public static final String bAa = "pathAsDirectory";
    public static final String bAe = "sofar";
    public static final String bAf = "total";
    public static final String bAg = "errMsg";
    public static final String bAi = "connectionCount";
    public static final int byh = -1;
    public static final int bzX = 100;
    public static final String bzY = "path";
    private final AtomicInteger bAb;
    private final AtomicLong bAc;
    private long bAd;
    private int bAh;
    private boolean bzH;
    private boolean bzZ;
    private String eTag;
    private String errMsg;
    private String filename;
    private int id;
    private String path;
    private String url;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public void setId(int i) {
        this.id = i;
    }

    public void setUrl(String str) {
        this.url = str;
    }

    public void f(String str, boolean z) {
        this.path = str;
        this.bzZ = z;
    }

    public void n(byte b) {
        this.bAb.set(b);
    }

    public void bP(long j) {
        this.bAc.set(j);
    }

    public void bQ(long j) {
        this.bAc.addAndGet(j);
    }

    public void bR(long j) {
        this.bzH = j > 2147483647L;
        this.bAd = j;
    }

    public int getId() {
        return this.id;
    }

    public String getUrl() {
        return this.url;
    }

    public String getPath() {
        return this.path;
    }

    public String getTargetFilePath() {
        return apf.a(getPath(), RD(), RE());
    }

    public String Ug() {
        if (getTargetFilePath() == null) {
            return null;
        }
        return apf.dQ(getTargetFilePath());
    }

    public byte RN() {
        return (byte) this.bAb.get();
    }

    public long UK() {
        return this.bAc.get();
    }

    public long getTotal() {
        return this.bAd;
    }

    public boolean isChunked() {
        return this.bAd == -1;
    }

    public String getETag() {
        return this.eTag;
    }

    public void setETag(String str) {
        this.eTag = str;
    }

    public String UL() {
        return this.errMsg;
    }

    public void dE(String str) {
        this.errMsg = str;
    }

    public void dF(String str) {
        this.filename = str;
    }

    public boolean RD() {
        return this.bzZ;
    }

    public String RE() {
        return this.filename;
    }

    public void iE(int i) {
        this.bAh = i;
    }

    public int UM() {
        return this.bAh;
    }

    public void UN() {
        this.bAh = 1;
    }

    public ContentValues UJ() {
        ContentValues contentValues = new ContentValues();
        contentValues.put(ID, Integer.valueOf(getId()));
        contentValues.put("url", getUrl());
        contentValues.put(bzY, getPath());
        contentValues.put("status", Byte.valueOf(RN()));
        contentValues.put(bAe, Long.valueOf(UK()));
        contentValues.put(bAf, Long.valueOf(getTotal()));
        contentValues.put(bAg, UL());
        contentValues.put(ETAG, getETag());
        contentValues.put(bAi, Integer.valueOf(UM()));
        contentValues.put(bAa, Boolean.valueOf(RD()));
        if (RD() && RE() != null) {
            contentValues.put(FILENAME, RE());
        }
        return contentValues;
    }

    public boolean RX() {
        return this.bzH;
    }

    public void UO() {
        UP();
        UQ();
    }

    public void UP() {
        String Ug = Ug();
        if (Ug != null) {
            File file = new File(Ug);
            if (file.exists()) {
                file.delete();
            }
        }
    }

    public void UQ() {
        String targetFilePath = getTargetFilePath();
        if (targetFilePath != null) {
            File file = new File(targetFilePath);
            if (file.exists()) {
                file.delete();
            }
        }
    }

    public String toString() {
        return apf.h("id[%d], url[%s], path[%s], status[%d], sofar[%s], total[%d], etag[%s], %s", Integer.valueOf(this.id), this.url, this.path, Integer.valueOf(this.bAb.get()), this.bAc, Long.valueOf(this.bAd), this.eTag, super.toString());
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.id);
        parcel.writeString(this.url);
        parcel.writeString(this.path);
        parcel.writeByte(this.bzZ ? (byte) 1 : (byte) 0);
        parcel.writeString(this.filename);
        parcel.writeByte((byte) this.bAb.get());
        parcel.writeLong(this.bAc.get());
        parcel.writeLong(this.bAd);
        parcel.writeString(this.errMsg);
        parcel.writeString(this.eTag);
        parcel.writeInt(this.bAh);
        parcel.writeByte(this.bzH ? (byte) 1 : (byte) 0);
    }

    public FileDownloadModel() {
        this.bAc = new AtomicLong();
        this.bAb = new AtomicInteger();
    }

    protected FileDownloadModel(Parcel parcel) {
        this.id = parcel.readInt();
        this.url = parcel.readString();
        this.path = parcel.readString();
        this.bzZ = parcel.readByte() != 0;
        this.filename = parcel.readString();
        this.bAb = new AtomicInteger(parcel.readByte());
        this.bAc = new AtomicLong(parcel.readLong());
        this.bAd = parcel.readLong();
        this.errMsg = parcel.readString();
        this.eTag = parcel.readString();
        this.bAh = parcel.readInt();
        this.bzH = parcel.readByte() != 0;
    }
}
