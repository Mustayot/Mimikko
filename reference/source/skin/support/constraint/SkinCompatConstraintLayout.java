package skin.support.constraint;

import android.content.Context;
import android.support.constraint.ConstraintLayout;
import android.util.AttributeSet;
import skin.support.widget.g;

/* loaded from: classes2.dex */
public class SkinCompatConstraintLayout extends ConstraintLayout implements g {
    private final skin.support.widget.a cnK;

    public SkinCompatConstraintLayout(Context context) {
        this(context, null);
    }

    public SkinCompatConstraintLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SkinCompatConstraintLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cnK = new skin.support.widget.a(this);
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
