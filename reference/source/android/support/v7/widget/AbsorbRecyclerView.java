package android.support.v7.widget;

import android.content.Context;
import android.util.AttributeSet;

/* loaded from: classes.dex */
public class AbsorbRecyclerView extends RecyclerView {
    @Override // android.support.v7.widget.RecyclerView
    protected void absorbGlows(int i, int i2) {
    }

    protected AbsorbRecyclerView(Context context) {
        this(context, null);
    }

    protected AbsorbRecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    protected AbsorbRecyclerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public void clearRecycler() {
        this.mRecycler.clear();
        getRecycledViewPool().clear();
        invalidateItemDecorations();
    }
}
