package com.mimikko.schedule;

import android.graphics.Rect;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.mimikko.schedule.adapters.ScheduleNewTaskListAdapter;
import def.bgt;
import def.bhk;

/* compiled from: NewTaskItemDecoration.java */
/* loaded from: classes2.dex */
public class b extends RecyclerView.ItemDecoration {
    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        int gl = (bhk.gl(recyclerView.getContext()) - (bgt.dip2px(recyclerView.getContext(), 107.0f) * 3)) / 4;
        int childLayoutPosition = recyclerView.getChildLayoutPosition(view);
        if (((ScheduleNewTaskListAdapter) recyclerView.getAdapter()).getData().size() == 0) {
            return;
        }
        int i = childLayoutPosition % 3;
        if (i == 0) {
            rect.set(gl, 0, gl / 3, gl);
        } else if (i == 1) {
            int i2 = (gl * 2) / 3;
            rect.set(i2, 0, i2, gl);
        } else {
            rect.set(gl / 3, 0, gl, gl);
        }
    }
}
