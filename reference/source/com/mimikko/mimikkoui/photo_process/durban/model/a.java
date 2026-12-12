package com.mimikko.mimikkoui.photo_process.durban.model;

import android.graphics.Bitmap;

/* compiled from: CropParameters.java */
/* loaded from: classes2.dex */
public class a {
    private String cEY;
    private Bitmap.CompressFormat cHV;
    private int cHW;
    private int cIR;
    private int cIS;
    private String cIT;
    private b cIU;

    public a(int i, int i2, Bitmap.CompressFormat compressFormat, int i3, String str, String str2, b bVar) {
        this.cIR = i;
        this.cIS = i2;
        this.cHV = compressFormat;
        this.cHW = i3;
        this.cEY = str;
        this.cIT = str2;
        this.cIU = bVar;
    }

    public int arK() {
        return this.cIR;
    }

    public int arL() {
        return this.cIS;
    }

    public Bitmap.CompressFormat arM() {
        return this.cHV;
    }

    public int arN() {
        return this.cHW;
    }

    public String getImagePath() {
        return this.cEY;
    }

    public String arO() {
        return this.cIT;
    }

    public b getExifInfo() {
        return this.cIU;
    }
}
