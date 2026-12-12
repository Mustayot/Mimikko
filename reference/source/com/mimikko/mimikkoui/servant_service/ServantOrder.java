package com.mimikko.mimikkoui.servant_service;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes2.dex */
public class ServantOrder implements Parcelable {
    public static final Parcelable.Creator<ServantOrder> CREATOR = new Parcelable.Creator<ServantOrder>() { // from class: com.mimikko.mimikkoui.servant_service.ServantOrder.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantOrder createFromParcel(Parcel parcel) {
            return new ServantOrder(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ServantOrder[] newArray(int i) {
            return new ServantOrder[i];
        }
    };
    public static final int DEFAULT_FADE_IN = 2000;
    public static final int DEFAULT_FADE_OUT = 2000;
    private long actionId;
    private String actionName;
    private int durMsec;
    private int fadeInMsec;
    private int fadeOutMsec;
    private boolean isSoundExist;
    private String motionPath;
    private boolean needPlaySound;
    private int priority;
    private String servantId;
    private String soundPath;
    private String soundStr;
    private String src;
    private int streamType;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public ServantOrder() {
        this.needPlaySound = true;
    }

    public ServantOrder(String str, String str2, int i, int i2, int i3, int i4, int i5, String str3, String str4, String str5) {
        this.needPlaySound = true;
        this.soundPath = str;
        this.motionPath = str2;
        this.fadeInMsec = i;
        this.fadeOutMsec = i2;
        this.durMsec = i3;
        this.priority = i4;
        this.streamType = i5;
        this.actionName = str3;
        this.soundStr = str4;
        this.servantId = str5;
    }

    protected ServantOrder(Parcel parcel) {
        this.needPlaySound = true;
        this.actionId = parcel.readLong();
        this.soundPath = parcel.readString();
        this.motionPath = parcel.readString();
        this.fadeInMsec = parcel.readInt();
        this.fadeOutMsec = parcel.readInt();
        this.durMsec = parcel.readInt();
        this.priority = parcel.readInt();
        this.streamType = parcel.readInt();
        this.needPlaySound = parcel.readByte() != 0;
        this.actionName = parcel.readString();
        this.soundStr = parcel.readString();
        this.servantId = parcel.readString();
        this.isSoundExist = parcel.readByte() != 0;
        this.src = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeLong(this.actionId);
        parcel.writeString(this.soundPath);
        parcel.writeString(this.motionPath);
        parcel.writeInt(this.fadeInMsec);
        parcel.writeInt(this.fadeOutMsec);
        parcel.writeInt(this.durMsec);
        parcel.writeInt(this.priority);
        parcel.writeInt(this.streamType);
        parcel.writeByte(this.needPlaySound ? (byte) 1 : (byte) 0);
        parcel.writeString(this.actionName);
        parcel.writeString(this.soundStr);
        parcel.writeString(this.servantId);
        parcel.writeByte(this.isSoundExist ? (byte) 1 : (byte) 0);
        parcel.writeString(this.src);
    }

    public String getSoundPath() {
        return this.soundPath;
    }

    public void setSoundPath(String str) {
        this.soundPath = str;
    }

    public String getMotionPath() {
        return this.motionPath;
    }

    public void setMotionPath(String str) {
        this.motionPath = str;
    }

    public int getFadeInMsec() {
        if (this.fadeInMsec == 0) {
            return 2000;
        }
        return this.fadeInMsec;
    }

    public void setFadeInMsec(int i) {
        this.fadeInMsec = i;
    }

    public int getFadeOutMsec() {
        if (this.fadeOutMsec == 0) {
            return 2000;
        }
        return this.fadeOutMsec;
    }

    public void setFadeOutMsec(int i) {
        this.fadeOutMsec = i;
    }

    public int getDurMsec() {
        return this.durMsec;
    }

    public void setDurMsec(int i) {
        this.durMsec = i;
    }

    public int getPriority() {
        return this.priority;
    }

    public void setPriority(int i) {
        this.priority = i;
    }

    public int getStreamType() {
        return this.streamType;
    }

    public void setStreamType(int i) {
        this.streamType = i;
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

    public String getSoundStr() {
        return this.soundStr;
    }

    public void setSoundStr(String str) {
        this.soundStr = str;
    }

    public String getServantId() {
        return this.servantId;
    }

    public void setServantId(String str) {
        this.servantId = str;
    }

    public boolean isSoundExist() {
        return this.isSoundExist;
    }

    public void setSoundExist(boolean z) {
        this.isSoundExist = z;
    }

    public String getSrc() {
        return this.src;
    }

    public void setSrc(String str) {
        this.src = str;
    }

    public long getActionId() {
        return this.actionId;
    }

    public void setActionId(long j) {
        this.actionId = j;
    }
}
