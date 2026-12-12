package com.android.launcher3.widget;

import android.support.v7.widget.RecyclerView;
import android.view.ViewGroup;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.ba;

/* compiled from: WidgetsRowViewHolder.java */
/* loaded from: classes.dex */
public class i extends RecyclerView.ViewHolder {
    public final ViewGroup apy;
    public final BubbleTextView apz;

    public i(ViewGroup viewGroup) {
        super(viewGroup);
        this.apy = (ViewGroup) viewGroup.findViewById(ba.j.widgets_cell_list);
        this.apz = (BubbleTextView) viewGroup.findViewById(ba.j.section);
    }
}
