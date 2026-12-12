package com.android.launcher3.allapps.search;

import android.content.res.Resources;
import android.graphics.Outline;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import com.android.launcher3.BaseRecyclerView;
import com.android.launcher3.ba;

/* compiled from: HeaderElevationController.java */
/* loaded from: classes.dex */
public class c extends RecyclerView.OnScrollListener {
    private final View QT;
    private final View QU;
    private final float QV;
    private final float QW;
    private int QX = 0;

    public c(View view) {
        this.QT = view;
        Resources resources = this.QT.getContext().getResources();
        this.QV = resources.getDimension(ba.g.all_apps_header_max_elevation);
        this.QW = resources.getDimension(ba.g.all_apps_header_scroll_to_elevation);
        this.QT.setOutlineProvider(new ViewOutlineProvider() { // from class: com.android.launcher3.allapps.search.c.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view2, Outline outline) {
                int i = -view2.getLeft();
                int i2 = -view2.getTop();
                int width = view2.getWidth() - i;
                int height = view2.getHeight();
                int i3 = (int) c.this.QV;
                outline.setRect(i - i3, i2 - i3, width + i3, height);
            }
        });
        this.QU = ((ViewGroup) this.QT).getChildAt(0);
    }

    public void reset() {
        this.QX = 0;
        aS(this.QX);
    }

    @Override // android.support.v7.widget.RecyclerView.OnScrollListener
    public final void onScrolled(RecyclerView recyclerView, int i, int i2) {
        this.QX = ((BaseRecyclerView) recyclerView).getCurrentScrollY();
        aS(this.QX);
    }

    private void aS(int i) {
        float min = this.QV * (Math.min(i, this.QW) / this.QW);
        if (Float.compare(this.QT.getElevation(), min) != 0) {
            this.QT.setElevation(min);
            int min2 = Math.min(this.QT.getHeight(), i);
            this.QT.setTranslationY(-min2);
            this.QU.setTranslationY(min2);
        }
    }
}
