package skin.support.design.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.support.design.widget.CollapsingToolbarLayout;
import android.util.AttributeSet;
import def.clw;
import def.cma;
import skin.support.widget.a;
import skin.support.widget.c;
import skin.support.widget.g;

/* loaded from: classes2.dex */
public class SkinMaterialCollapsingToolbarLayout extends CollapsingToolbarLayout implements g {
    private a cnK;
    private int ehv;
    private int ehw;

    public SkinMaterialCollapsingToolbarLayout(Context context) {
        this(context, null);
    }

    public SkinMaterialCollapsingToolbarLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SkinMaterialCollapsingToolbarLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.ehv = 0;
        this.ehw = 0;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, cma.m.CollapsingToolbarLayout, i, cma.l.Widget_Design_CollapsingToolbar);
        this.ehv = obtainStyledAttributes.getResourceId(cma.m.CollapsingToolbarLayout_contentScrim, 0);
        this.ehw = obtainStyledAttributes.getResourceId(cma.m.CollapsingToolbarLayout_statusBarScrim, 0);
        obtainStyledAttributes.recycle();
        bcb();
        bca();
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, 0);
    }

    private void bca() {
        Drawable as;
        this.ehw = c.tq(this.ehw);
        if (this.ehw == 0 || (as = clw.as(getContext(), this.ehw)) == null) {
            return;
        }
        setStatusBarScrim(as);
    }

    private void bcb() {
        Drawable as;
        this.ehv = c.tq(this.ehv);
        if (this.ehv == 0 || (as = clw.as(getContext(), this.ehv)) == null) {
            return;
        }
        setContentScrim(as);
    }

    @Override // skin.support.widget.g
    public void aeq() {
        bcb();
        bca();
        if (this.cnK != null) {
            this.cnK.aeq();
        }
    }
}
