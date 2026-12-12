package com.mimikko.mimikkoui.launcher3.customization.overpanel;

import android.content.Context;
import android.support.v4.view.ViewPager;
import android.util.AttributeSet;
import android.view.View;
import def.ayu;
import def.ayv;

/* loaded from: classes2.dex */
public class CellBottomPanel extends ViewPager {
    private static final String TAG = "CellBottomPanel";
    private com.mimikko.mimikkoui.launcher3.customization.overpanel.a crn;
    private ayu cro;

    public interface a {
        void t(View view, int i);
    }

    public CellBottomPanel(Context context) {
        this(context, null);
    }

    public CellBottomPanel(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        b(context, attributeSet);
    }

    protected void b(Context context, AttributeSet attributeSet) {
        this.cro = new ayu(context, this);
    }

    @Override // android.view.ViewGroup
    protected void detachAllViewsFromParent() {
        super.detachAllViewsFromParent();
        if (this.crn.alG() != null) {
            this.crn.alG().clear();
        }
    }

    public ayv getPresenter() {
        return this.cro;
    }
}
