package com.mimikko.user.beans;

/* loaded from: classes2.dex */
public class MainPageItem {
    private String desc;
    private int resId;
    private int type;

    public MainPageItem(int i, String str, int i2) {
        this.resId = i;
        this.desc = str;
        this.type = i2;
    }

    public int getResId() {
        return this.resId;
    }

    public void setResId(int i) {
        this.resId = i;
    }

    public String getDesc() {
        return this.desc;
    }

    public void setDesc(String str) {
        this.desc = str;
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }
}
