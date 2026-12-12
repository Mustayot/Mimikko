package com.mimikko.servant.beans;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes2.dex */
public class ServantOrderSrc implements Parcelable {
    public static final Parcelable.Creator<ServantOrderSrc> CREATOR = new Parcelable.Creator<ServantOrderSrc>() { // from class: com.mimikko.servant.beans.ServantOrderSrc.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantOrderSrc createFromParcel(Parcel parcel) {
            return new ServantOrderSrc(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantOrderSrc[] newArray(int i) {
            return new ServantOrderSrc[i];
        }
    };
    private String actionName;
    private boolean needPlaySound;
    private String src;
    private int streamType;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public ServantOrderSrc(String str, int i, boolean z) {
        this.needPlaySound = true;
        this.actionName = str;
        this.streamType = i;
        this.needPlaySound = z;
    }

    public ServantOrderSrc(String str, int i, boolean z, String str2) {
        this.needPlaySound = true;
        this.actionName = str;
        this.streamType = i;
        this.needPlaySound = z;
        this.src = str2;
    }

    protected ServantOrderSrc(Parcel parcel) {
        this.needPlaySound = true;
        this.actionName = parcel.readString();
        this.streamType = parcel.readInt();
        this.needPlaySound = parcel.readByte() != 0;
        this.src = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.actionName);
        parcel.writeInt(this.streamType);
        parcel.writeByte(this.needPlaySound ? (byte) 1 : (byte) 0);
        parcel.writeString(this.src);
    }

    public boolean isNeedPlaySound() {
        return this.needPlaySound;
    }

    public void setNeedPlaySound(boolean z) {
        this.needPlaySound = z;
    }

    public String getActionName() {
        return this.actionName;
    }

    public void setActionName(String str) {
        this.actionName = str;
    }

    public int getStreamType() {
        return this.streamType;
    }

    public void setStreamType(int i) {
        this.streamType = i;
    }

    public String getSrc() {
        return this.src;
    }

    public void setSrc(String str) {
        this.src = str;
    }
}
