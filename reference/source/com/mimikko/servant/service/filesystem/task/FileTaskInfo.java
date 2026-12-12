package com.mimikko.servant.service.filesystem.task;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes2.dex */
public class FileTaskInfo implements Parcelable {
    public static final Parcelable.Creator<FileTaskInfo> CREATOR = new Parcelable.Creator<FileTaskInfo>() { // from class: com.mimikko.servant.service.filesystem.task.FileTaskInfo.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: I, reason: merged with bridge method [inline-methods] */
        public FileTaskInfo createFromParcel(Parcel parcel) {
            return new FileTaskInfo(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: oL, reason: merged with bridge method [inline-methods] */
        public FileTaskInfo[] newArray(int i) {
            return new FileTaskInfo[i];
        }
    };
    private Parcelable djD;
    private String djE;
    private Type djF;
    private long djG;
    private long djH;
    private Status djI;
    private int id;
    private String md5;
    private String tag;
    private String url;

    public enum Status {
        PREPARE_BEGIN,
        PREPARE_COMPLETE,
        PROGRESS,
        PAUSE,
        COMPLETE,
        CANCEL,
        ERROR
    }

    public enum Type {
        DOWNLOAD,
        UNZIP
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public FileTaskInfo(String str, String str2, String str3, Type type) {
        this.url = str;
        this.tag = str2;
        this.djE = str3;
        this.djF = type;
        this.djI = Status.PREPARE_BEGIN;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public String getUrl() {
        return this.url;
    }

    public void setUrl(String str) {
        this.url = str;
    }

    public String getTag() {
        return this.tag;
    }

    public void setTag(String str) {
        this.tag = str;
    }

    public String ayB() {
        return this.djE;
    }

    public void jN(String str) {
        this.djE = str;
    }

    public Type ayC() {
        return this.djF;
    }

    public void b(Type type) {
        this.djF = type;
    }

    public long ayD() {
        return this.djG;
    }

    public void cP(long j) {
        this.djG = j;
    }

    public long ayE() {
        return this.djH;
    }

    public void cQ(long j) {
        this.djH = j;
    }

    public Status ayF() {
        return this.djI;
    }

    public void a(Status status) {
        this.djI = status;
    }

    public String getMd5() {
        return this.md5;
    }

    public void setMd5(String str) {
        this.md5 = str;
    }

    public Parcelable ayG() {
        return this.djD;
    }

    public void d(Parcelable parcelable) {
        this.djD = parcelable;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.id);
        parcel.writeString(this.url);
        parcel.writeString(this.tag);
        parcel.writeParcelable(this.djD, i);
        parcel.writeString(this.djE);
        parcel.writeInt(this.djF == null ? -1 : this.djF.ordinal());
        parcel.writeLong(this.djG);
        parcel.writeLong(this.djH);
        parcel.writeInt(this.djI != null ? this.djI.ordinal() : -1);
        parcel.writeString(this.md5);
    }

    protected FileTaskInfo(Parcel parcel) {
        this.id = parcel.readInt();
        this.url = parcel.readString();
        this.tag = parcel.readString();
        this.djD = parcel.readParcelable(getClass().getClassLoader());
        this.djE = parcel.readString();
        int readInt = parcel.readInt();
        this.djF = readInt == -1 ? null : Type.values()[readInt];
        this.djG = parcel.readLong();
        this.djH = parcel.readLong();
        int readInt2 = parcel.readInt();
        this.djI = readInt2 != -1 ? Status.values()[readInt2] : null;
        this.md5 = parcel.readString();
    }

    public String toString() {
        return "FileTaskInfo{id=" + this.id + ", url='" + this.url + "', tag='" + this.tag + "', obj=" + this.djD + ", savePath='" + this.djE + "', type=" + this.djF + ", countLength=" + this.djG + ", readLength=" + this.djH + ", status=" + this.djI + ", md5='" + this.md5 + "'}";
    }
}
