package skin.support.widget;

import android.annotation.TargetApi;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.support.annotation.RequiresApi;
import android.util.AttributeSet;
import android.widget.TextView;
import def.clm;
import def.clw;

/* compiled from: SkinCompatTextHelperV17.java */
@RequiresApi(17)
@TargetApi(17)
/* loaded from: classes2.dex */
public class i extends h {
    private int eiu;
    private int eiv;

    public i(TextView textView) {
        super(textView);
        this.eiu = 0;
        this.eiv = 0;
    }

    @Override // skin.support.widget.h
    public void loadFromAttributes(AttributeSet attributeSet, int i) {
        TypedArray obtainStyledAttributes = this.mView.getContext().obtainStyledAttributes(attributeSet, clm.l.SkinCompatTextHelper, i, 0);
        if (obtainStyledAttributes.hasValue(clm.l.SkinCompatTextHelper_android_drawableStart)) {
            this.eiu = obtainStyledAttributes.getResourceId(clm.l.SkinCompatTextHelper_android_drawableStart, 0);
            this.eiu = c.tq(this.eiu);
        }
        if (obtainStyledAttributes.hasValue(clm.l.SkinCompatTextHelper_android_drawableEnd)) {
            this.eiv = obtainStyledAttributes.getResourceId(clm.l.SkinCompatTextHelper_android_drawableEnd, 0);
            this.eiv = c.tq(this.eiv);
        }
        obtainStyledAttributes.recycle();
        super.loadFromAttributes(attributeSet, i);
    }

    @Override // skin.support.widget.h
    public void v(@DrawableRes int i, @DrawableRes int i2, @DrawableRes int i3, @DrawableRes int i4) {
        this.eiu = i;
        this.eit = i2;
        this.eiv = i3;
        this.eiq = i4;
        bcx();
    }

    @Override // skin.support.widget.h
    protected void bcx() {
        this.eir = tq(this.eir);
        Drawable as = this.eir != 0 ? clw.as(this.mView.getContext(), this.eir) : null;
        this.eit = tq(this.eit);
        Drawable as2 = this.eit != 0 ? clw.as(this.mView.getContext(), this.eit) : null;
        this.eis = tq(this.eis);
        Drawable as3 = this.eis != 0 ? clw.as(this.mView.getContext(), this.eis) : null;
        this.eiq = tq(this.eiq);
        Drawable as4 = this.eiq != 0 ? clw.as(this.mView.getContext(), this.eiq) : null;
        Drawable as5 = this.eiu != 0 ? clw.as(this.mView.getContext(), this.eiu) : null;
        if (as5 != null) {
            as = as5;
        }
        Drawable as6 = this.eiv != 0 ? clw.as(this.mView.getContext(), this.eiv) : null;
        if (as6 == null) {
            as6 = as3;
        }
        if (this.eir == 0 && this.eit == 0 && this.eis == 0 && this.eiq == 0 && this.eiu == 0 && this.eiv == 0) {
            return;
        }
        this.mView.setCompoundDrawablesWithIntrinsicBounds(as, as2, as6, as4);
    }
}
