package com.mimikko.mimikkoui.launcher3.customization.apphider;

import android.content.Context;
import android.util.AttributeSet;
import com.yanzhenjie.recyclerview.swipe.SwipeMenuRecyclerView;
import skin.support.widget.g;

/* loaded from: classes2.dex */
public class SkinSwipeMenuRecyclerView extends SwipeMenuRecyclerView implements g {
    private skin.support.widget.a cnK;

    public SkinSwipeMenuRecyclerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cnK = new skin.support.widget.a(this);
        this.cnK.loadFromAttributes(attributeSet, 0);
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        if (this.cnK != null) {
            this.cnK.onSetBackgroundResource(i);
        }
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.cnK != null) {
            this.cnK.aeq();
        }
    }
}
