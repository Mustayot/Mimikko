package com.mimikko.mimikkoui.float_ball.menu;

import android.support.annotation.DrawableRes;

/* compiled from: FloatMenuItem.java */
/* loaded from: classes2.dex */
public class b {

    @DrawableRes
    private int chx;
    private String name;
    private int type;

    public b(int i, String str, int i2) {
        this.chx = i;
        this.name = str;
        this.type = i2;
    }

    public int ahg() {
        return this.chx;
    }

    public void kY(int i) {
        this.chx = i;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }
}
