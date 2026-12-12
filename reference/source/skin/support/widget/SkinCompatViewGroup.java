package skin.support.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.ViewGroup;

/* loaded from: classes2.dex */
public abstract class SkinCompatViewGroup extends ViewGroup implements g {
    private a cnK;

    public SkinCompatViewGroup(Context context) {
        this(context, null);
    }

    public SkinCompatViewGroup(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SkinCompatViewGroup(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, i);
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
