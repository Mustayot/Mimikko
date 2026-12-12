package skin.support.widget;

import android.content.res.TypedArray;
import android.support.v4.widget.CompoundButtonCompat;
import android.util.AttributeSet;
import android.widget.CompoundButton;
import def.clm;
import def.clw;

/* compiled from: SkinCompatCompoundButtonHelper.java */
/* loaded from: classes2.dex */
public class b extends c {
    private int eid = 0;
    private int eie = 0;
    private final CompoundButton mView;

    public b(CompoundButton compoundButton) {
        this.mView = compoundButton;
    }

    void loadFromAttributes(AttributeSet attributeSet, int i) {
        TypedArray obtainStyledAttributes = this.mView.getContext().obtainStyledAttributes(attributeSet, clm.l.CompoundButton, i, 0);
        try {
            if (obtainStyledAttributes.hasValue(clm.l.CompoundButton_android_button)) {
                this.eid = obtainStyledAttributes.getResourceId(clm.l.CompoundButton_android_button, 0);
            }
            if (obtainStyledAttributes.hasValue(clm.l.CompoundButton_buttonTint)) {
                this.eie = obtainStyledAttributes.getResourceId(clm.l.CompoundButton_buttonTint, 0);
            }
            obtainStyledAttributes.recycle();
            aeq();
        } catch (Throwable th) {
            obtainStyledAttributes.recycle();
            throw th;
        }
    }

    public void setButtonDrawable(int i) {
        this.eid = i;
        aeq();
    }

    @Override // skin.support.widget.c
    public void aeq() {
        this.eid = c.tq(this.eid);
        if (this.eid != 0) {
            this.mView.setButtonDrawable(clw.as(this.mView.getContext(), this.eid));
        }
        this.eie = c.tq(this.eie);
        if (this.eie != 0) {
            CompoundButtonCompat.setButtonTintList(this.mView, clw.getColorStateList(this.mView.getContext(), this.eie));
        }
    }
}
