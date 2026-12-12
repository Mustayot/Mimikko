package skin.support.design.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.support.design.widget.FloatingActionButton;
import android.util.AttributeSet;
import def.clw;
import def.cma;
import skin.support.widget.c;
import skin.support.widget.d;
import skin.support.widget.g;

/* loaded from: classes2.dex */
public class SkinMaterialFloatingActionButton extends FloatingActionButton implements g {
    private int ehx;
    private int ehy;
    private d ehz;

    public SkinMaterialFloatingActionButton(Context context) {
        this(context, null);
    }

    public SkinMaterialFloatingActionButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SkinMaterialFloatingActionButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.ehx = 0;
        this.ehy = 0;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, cma.m.FloatingActionButton, i, cma.l.Widget_Design_FloatingActionButton);
        this.ehy = obtainStyledAttributes.getResourceId(cma.m.FloatingActionButton_backgroundTint, 0);
        this.ehx = obtainStyledAttributes.getResourceId(cma.m.FloatingActionButton_rippleColor, 0);
        obtainStyledAttributes.recycle();
        bcc();
        bcd();
        this.ehz = new d(this);
        this.ehz.loadFromAttributes(attributeSet, i);
    }

    private void bcc() {
        this.ehy = c.tq(this.ehy);
        if (this.ehy != 0) {
            setBackgroundTintList(clw.getColorStateList(getContext(), this.ehy));
        }
    }

    private void bcd() {
        this.ehx = c.tq(this.ehx);
        if (this.ehx != 0) {
            setRippleColor(clw.getColor(getContext(), this.ehx));
        }
    }

    @Override // skin.support.widget.g
    public void aeq() {
        bcc();
        bcd();
        if (this.ehz != null) {
            this.ehz.aeq();
        }
    }
}
