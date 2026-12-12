package com.mimikko.mimikkoui.launcher_info_assistent.providers;

import java.util.Objects;

/* compiled from: CardModel.java */
/* loaded from: classes2.dex */
public class b {
    public static final int cyd = 0;
    public static final int cye = 1;
    public static final int cyf = 2;
    public final String cyg;
    public final String desc;
    public final int iconResId;
    public final int subType;
    public String title;
    public final int type;

    public b(int i, int i2, int i3, String str, String str2, String str3) {
        this.type = i;
        this.subType = i2;
        this.iconResId = i3;
        this.title = str;
        this.cyg = str2;
        this.desc = str3;
    }

    public b(int i, int i2, String str, String str2) {
        this.type = i;
        this.subType = 0;
        this.iconResId = i2;
        this.title = str;
        this.cyg = str;
        this.desc = str2;
    }

    public String toString() {
        return "CardModel{type=" + this.type + ", subType=" + this.subType + ", title='" + this.title + "', previewTitle='" + this.cyg + "', iconResId=" + this.iconResId + ", desc='" + this.desc + "'}";
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        b bVar = (b) obj;
        return this.type == bVar.type && this.subType == bVar.subType && this.iconResId == bVar.iconResId && Objects.equals(this.title, bVar.title) && Objects.equals(this.cyg, bVar.cyg) && Objects.equals(this.desc, bVar.desc);
    }

    public int hashCode() {
        return Objects.hash(Integer.valueOf(this.type), Integer.valueOf(this.subType), this.title, this.cyg, Integer.valueOf(this.iconResId), this.desc);
    }
}
