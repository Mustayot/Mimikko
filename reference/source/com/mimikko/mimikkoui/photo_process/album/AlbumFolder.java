package com.mimikko.mimikkoui.photo_process.album;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.HashSet;

/* loaded from: classes2.dex */
public class AlbumFolder implements Parcelable {
    public static final Parcelable.Creator<AlbumFolder> CREATOR = new Parcelable.Creator<AlbumFolder>() { // from class: com.mimikko.mimikkoui.photo_process.album.AlbumFolder.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: z, reason: merged with bridge method [inline-methods] */
        public AlbumFolder createFromParcel(Parcel parcel) {
            return new AlbumFolder(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: mw, reason: merged with bridge method [inline-methods] */
        public AlbumFolder[] newArray(int i) {
            return new AlbumFolder[i];
        }
    };
    private boolean cDT;
    private ArrayList<AlbumFile> cDV;
    private HashSet<AlbumFile> cDW;
    private int id;
    private String name;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public AlbumFolder() {
        this.cDV = new ArrayList<>(128);
        this.cDW = new HashSet<>(128);
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public ArrayList<AlbumFile> aqd() {
        return this.cDV;
    }

    public void b(AlbumFile albumFile) {
        if (this.cDW.contains(albumFile)) {
            return;
        }
        this.cDW.add(albumFile);
        this.cDV.add(albumFile);
    }

    public boolean isChecked() {
        return this.cDT;
    }

    public void setChecked(boolean z) {
        this.cDT = z;
    }

    protected AlbumFolder(Parcel parcel) {
        this.cDV = new ArrayList<>(128);
        this.cDW = new HashSet<>(128);
        this.id = parcel.readInt();
        this.name = parcel.readString();
        this.cDV = parcel.createTypedArrayList(AlbumFile.CREATOR);
        this.cDT = parcel.readByte() != 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.id);
        parcel.writeString(this.name);
        parcel.writeTypedList(this.cDV);
        parcel.writeByte(this.cDT ? (byte) 1 : (byte) 0);
    }
}
