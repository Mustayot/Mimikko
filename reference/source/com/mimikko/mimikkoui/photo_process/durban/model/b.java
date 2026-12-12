package com.mimikko.mimikkoui.photo_process.durban.model;

/* compiled from: ExifInfo.java */
/* loaded from: classes2.dex */
public class b {
    private int cIV;
    private int cIW;
    private int cIX;

    public b(int i, int i2, int i3) {
        this.cIV = i;
        this.cIW = i2;
        this.cIX = i3;
    }

    public int arP() {
        return this.cIV;
    }

    public int arQ() {
        return this.cIW;
    }

    public int arR() {
        return this.cIX;
    }

    public void nm(int i) {
        this.cIV = i;
    }

    public void nn(int i) {
        this.cIW = i;
    }

    public void no(int i) {
        this.cIX = i;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        b bVar = (b) obj;
        return this.cIV == bVar.cIV && this.cIW == bVar.cIW && this.cIX == bVar.cIX;
    }

    public int hashCode() {
        return (((this.cIV * 31) + this.cIW) * 31) + this.cIX;
    }
}
