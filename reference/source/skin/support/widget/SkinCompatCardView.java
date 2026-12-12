package skin.support.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.support.v7.widget.CardView;
import android.util.AttributeSet;
import def.clr;
import def.clw;

/* loaded from: classes2.dex */
public class SkinCompatCardView extends CardView implements g {
    private static final int[] COLOR_BACKGROUND_ATTR = {R.attr.colorBackground};
    private int ehZ;
    private int eia;

    public SkinCompatCardView(Context context) {
        this(context, null);
    }

    public SkinCompatCardView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SkinCompatCardView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.ehZ = 0;
        this.eia = 0;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, clr.l.CardView, i, clr.k.CardView);
        if (obtainStyledAttributes.hasValue(clr.l.CardView_cardBackgroundColor)) {
            this.eia = obtainStyledAttributes.getResourceId(clr.l.CardView_cardBackgroundColor, 0);
        } else {
            TypedArray obtainStyledAttributes2 = getContext().obtainStyledAttributes(COLOR_BACKGROUND_ATTR);
            this.ehZ = obtainStyledAttributes2.getResourceId(0, 0);
            obtainStyledAttributes2.recycle();
        }
        obtainStyledAttributes.recycle();
        bcs();
    }

    private void bcs() {
        int color;
        this.eia = c.tq(this.eia);
        this.ehZ = c.tq(this.ehZ);
        if (this.eia != 0) {
            setCardBackgroundColor(clw.getColorStateList(getContext(), this.eia));
            return;
        }
        if (this.ehZ != 0) {
            float[] fArr = new float[3];
            Color.colorToHSV(clw.getColor(getContext(), this.ehZ), fArr);
            if (fArr[2] > 0.5f) {
                color = getResources().getColor(clr.d.cardview_light_background);
            } else {
                color = getResources().getColor(clr.d.cardview_dark_background);
            }
            setCardBackgroundColor(ColorStateList.valueOf(color));
        }
    }

    @Override // skin.support.widget.g
    public void aeq() {
        bcs();
    }
}
