package com.mimikko.mimikkoui.photo_process.durban;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes2.dex */
public class Controller implements Parcelable {
    public static final Parcelable.Creator<Controller> CREATOR = new Parcelable.Creator<Controller>() { // from class: com.mimikko.mimikkoui.photo_process.durban.Controller.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: C, reason: merged with bridge method [inline-methods] */
        public Controller createFromParcel(Parcel parcel) {
            return new Controller(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: mU, reason: merged with bridge method [inline-methods] */
        public Controller[] newArray(int i) {
            return new Controller[i];
        }
    };
    private boolean cHo;
    private boolean cHp;
    private boolean cHq;
    private boolean cHr;
    private boolean enable;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    private Controller(Parcel parcel) {
        this.enable = parcel.readByte() != 0;
        this.cHo = parcel.readByte() != 0;
        this.cHp = parcel.readByte() != 0;
        this.cHq = parcel.readByte() != 0;
        this.cHr = parcel.readByte() != 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeByte(this.enable ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.cHo ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.cHp ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.cHq ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.cHr ? (byte) 1 : (byte) 0);
    }

    public static a ark() {
        return new a();
    }

    private Controller(a aVar) {
        this.enable = aVar.enable;
        this.cHo = aVar.cHo;
        this.cHp = aVar.cHp;
        this.cHq = aVar.cHq;
        this.cHr = aVar.cHr;
    }

    public boolean isEnable() {
        return this.enable;
    }

    public boolean arl() {
        return this.cHo;
    }

    public boolean arm() {
        return this.cHp;
    }

    public boolean arn() {
        return this.cHq;
    }

    public boolean aro() {
        return this.cHr;
    }

    public static final class a {
        private boolean cHo;
        private boolean cHp;
        private boolean cHq;
        private boolean cHr;
        private boolean enable;

        private a() {
            this.enable = true;
            this.cHo = true;
            this.cHp = true;
            this.cHq = true;
            this.cHr = true;
        }

        public a es(boolean z) {
            this.enable = z;
            return this;
        }

        public a et(boolean z) {
            this.cHo = z;
            return this;
        }

        public a eu(boolean z) {
            this.cHp = z;
            return this;
        }

        public a ev(boolean z) {
            this.cHq = z;
            return this;
        }

        public a ew(boolean z) {
            this.cHr = z;
            return this;
        }

        public Controller arp() {
            return new Controller(this);
        }
    }
}
