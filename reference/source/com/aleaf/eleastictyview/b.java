package com.aleaf.eleastictyview;

import android.support.annotation.NonNull;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;

/* compiled from: ElasticityRecyclerViewHelper.java */
/* loaded from: classes.dex */
public class b extends e {
    private RecyclerView lG;

    public b(@NonNull RecyclerView recyclerView) {
        super(recyclerView);
        this.lG = recyclerView;
    }

    @Override // com.aleaf.eleastictyview.e
    public void a(AttributeSet attributeSet, int i) {
        this.lG.setOverScrollMode(0);
        this.lG.setWillNotDraw(false);
        super.a(attributeSet, i);
    }
}
