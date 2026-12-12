package com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit;

import android.support.v7.util.DiffUtil;
import def.bgl;
import java.util.List;
import java.util.Objects;

/* compiled from: DiffCallback.java */
/* loaded from: classes2.dex */
public class b extends DiffUtil.Callback {
    private static final String TAG = "DiffCallback";
    List<a> cpn;
    List<a> cpo;
    int cwh;

    public b(List<a> list, List<a> list2) {
        this.cpn = list;
        this.cpo = list2;
    }

    public b(List<a> list, List<a> list2, int i) {
        this.cpn = list;
        this.cpo = list2;
        this.cwh = i;
    }

    @Override // android.support.v7.util.DiffUtil.Callback
    public int getOldListSize() {
        return this.cpn.size() + this.cwh;
    }

    @Override // android.support.v7.util.DiffUtil.Callback
    public int getNewListSize() {
        return this.cpo.size() + this.cwh;
    }

    @Override // android.support.v7.util.DiffUtil.Callback
    public boolean areItemsTheSame(int i, int i2) {
        bgl.d(TAG, " areItemsTheSame oldItemPosition = " + i + " newItemPosition = " + i2);
        if (i < this.cwh && i2 < this.cwh) {
            return true;
        }
        if (i < this.cwh || i2 < this.cwh) {
            return false;
        }
        return Objects.equals(this.cpn.get(i - this.cwh).cwe, this.cpo.get(i2 - this.cwh).cwe);
    }

    @Override // android.support.v7.util.DiffUtil.Callback
    public boolean areContentsTheSame(int i, int i2) {
        bgl.d(TAG, " areContentsTheSame oldItemPosition = " + i + " newItemPosition = " + i2);
        if (i < this.cwh && i2 < this.cwh) {
            return true;
        }
        if (i < this.cwh || i2 < this.cwh) {
            return false;
        }
        int i3 = i - this.cwh;
        int i4 = i2 - this.cwh;
        if (i3 >= this.cpn.size() || i4 >= this.cpo.size()) {
            return true;
        }
        return Objects.equals(this.cpn.get(i3), this.cpo.get(i4));
    }
}
