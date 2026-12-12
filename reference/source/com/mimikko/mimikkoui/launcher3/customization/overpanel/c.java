package com.mimikko.mimikkoui.launcher3.customization.overpanel;

/* compiled from: PanelItemModel.java */
/* loaded from: classes2.dex */
public class c {
    private int crr;
    private int iconResId;
    private int order;
    private String title;

    public c(String str, int i, int i2, int i3) {
        this.title = str;
        this.iconResId = i;
        this.order = i2;
        this.crr = i3;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public int getIconResId() {
        return this.iconResId;
    }

    public void setIconResId(int i) {
        this.iconResId = i;
    }

    public int getOrder() {
        return this.order;
    }

    public void setOrder(int i) {
        this.order = i;
    }

    public int alI() {
        return this.crr;
    }

    public void lJ(int i) {
        this.crr = i;
    }
}
