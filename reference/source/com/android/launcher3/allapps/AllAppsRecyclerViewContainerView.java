package com.android.launcher3.allapps;

import android.content.Context;
import android.graphics.Bitmap;
import android.util.AttributeSet;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.ClickShadowView;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.k;

/* loaded from: classes.dex */
public class AllAppsRecyclerViewContainerView extends RelativeLayout implements BubbleTextView.a {
    private final ClickShadowView sN;

    public AllAppsRecyclerViewContainerView(Context context) {
        this(context, null);
    }

    public AllAppsRecyclerViewContainerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public AllAppsRecyclerViewContainerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        k gT = Launcher.S(context).gT();
        this.sN = new ClickShadowView(context);
        int extraSize = gT.wa + this.sN.getExtraSize();
        addView(this.sN, extraSize, extraSize);
    }

    @Override // com.android.launcher3.BubbleTextView.a
    public void setPressedIcon(BubbleTextView bubbleTextView, Bitmap bitmap) {
        if (bubbleTextView == null || bitmap == null) {
            this.sN.c(null);
            this.sN.animate().cancel();
        } else if (this.sN.c(bitmap)) {
            this.sN.a(bubbleTextView, (ViewGroup) bubbleTextView.getParent(), findViewById(ba.j.apps_list_view));
            this.sN.hQ();
        }
    }
}
