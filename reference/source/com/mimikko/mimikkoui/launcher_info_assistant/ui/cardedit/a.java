package com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit;

import android.support.annotation.NonNull;
import android.support.annotation.StringRes;
import com.chad.library.adapter.base.entity.MultiItemEntity;
import java.util.Objects;

/* compiled from: CardEditModel.java */
/* loaded from: classes2.dex */
public class a implements MultiItemEntity {
    public static final int CONTENT = 2;
    public static final int TITLE = 1;
    public static final int cwa = 16;
    public static final int cwb = 32;
    public static final int cwc = 48;
    public static final int cwd = 64;

    @StringRes
    public int bVH;

    @NonNull
    public com.mimikko.mimikkoui.launcher_info_assistent.providers.b cwe;
    public boolean cwf;
    public boolean cwg;
    public int flag;
    public int ze;

    public a(@StringRes int i, int i2) {
        this.bVH = i;
        this.ze = 1;
        this.cwf = false;
        this.flag = i2;
    }

    public a(@NonNull com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar, int i) {
        this.cwe = bVar;
        this.ze = 2;
        this.cwf = i == 48;
        this.flag = i;
    }

    @Override // com.chad.library.adapter.base.entity.MultiItemEntity
    public int getItemType() {
        return this.ze;
    }

    public boolean anp() {
        return this.cwf && !this.cwg;
    }

    public boolean anq() {
        return this.flag == 16;
    }

    public boolean anr() {
        return this.flag == 32;
    }

    public boolean ans() {
        return this.flag == 48;
    }

    public boolean ant() {
        return this.flag == 64;
    }

    public boolean anu() {
        return this.ze == 2;
    }

    public boolean anv() {
        return this.ze == 1;
    }

    public String toString() {
        return "CardEditModel{model=" + this.cwe + ", titleResId=" + this.bVH + ", itemType=" + this.ze + ", isDrag=" + this.cwf + ", isMainPanel=" + this.cwg + ", flag=" + this.flag + '}';
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        a aVar = (a) obj;
        return this.bVH == aVar.bVH && this.ze == aVar.ze && this.cwf == aVar.cwf && this.cwg == aVar.cwg && this.flag == aVar.flag && Objects.equals(this.cwe, aVar.cwe);
    }

    public int hashCode() {
        return Objects.hash(this.cwe, Integer.valueOf(this.bVH), Integer.valueOf(this.ze), Boolean.valueOf(this.cwf), Boolean.valueOf(this.cwg), Integer.valueOf(this.flag));
    }
}
