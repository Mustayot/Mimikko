package com.mimikko.user.beans;

import android.graphics.drawable.Drawable;

/* loaded from: classes2.dex */
public class LoginMode {
    private Drawable icon;
    private boolean isBind;
    private String label;
    private String type;

    public LoginMode() {
    }

    public LoginMode(String str, Drawable drawable, String str2, boolean z) {
        this.label = str;
        this.icon = drawable;
        this.type = str2;
        this.isBind = z;
    }

    public String getLabel() {
        return this.label;
    }

    public Drawable getIcon() {
        return this.icon;
    }

    public String getType() {
        return this.type;
    }

    public boolean isBind() {
        return this.isBind;
    }

    public void setLabel(String str) {
        this.label = str;
    }

    public void setIcon(Drawable drawable) {
        this.icon = drawable;
    }

    public void setType(String str) {
        this.type = str;
    }

    public void setBind(boolean z) {
        this.isBind = z;
    }
}
