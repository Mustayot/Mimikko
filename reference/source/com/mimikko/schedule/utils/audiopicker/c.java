package com.mimikko.schedule.utils.audiopicker;

import android.graphics.Rect;
import android.support.v7.widget.RecyclerView;
import android.view.View;

/* compiled from: AudioPickerDecoration.java */
/* loaded from: classes2.dex */
class c extends RecyclerView.ItemDecoration {
    private int cqo;

    public c(int i) {
        this.cqo = i;
    }

    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        rect.set(0, 0, 0, this.cqo);
    }
}
