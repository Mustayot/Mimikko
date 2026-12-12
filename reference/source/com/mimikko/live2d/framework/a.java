package com.mimikko.live2d.framework;

/* compiled from: HitArea.java */
/* loaded from: classes.dex */
public class a {
    public static final int TAP = 1;
    public static final int bMC = 2;
    private int action;
    private String actionName;
    private String bMD;

    public a() {
    }

    public a(int i, String str, String str2) {
        this.action = i;
        this.actionName = str;
        this.bMD = str2;
    }

    public int getAction() {
        return this.action;
    }

    public void setAction(int i) {
        this.action = i;
    }

    public String getActionName() {
        return this.actionName;
    }

    public void setActionName(String str) {
        this.actionName = str;
    }

    public String XX() {
        return this.bMD;
    }

    public void eI(String str) {
        this.bMD = str;
    }
}
