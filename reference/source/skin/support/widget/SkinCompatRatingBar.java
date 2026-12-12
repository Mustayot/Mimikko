package skin.support.widget;

import android.content.Context;
import android.support.v7.widget.AppCompatRatingBar;
import android.util.AttributeSet;
import def.clm;

/* loaded from: classes2.dex */
public class SkinCompatRatingBar extends AppCompatRatingBar implements g {
    private e eii;

    public SkinCompatRatingBar(Context context) {
        this(context, null);
    }

    public SkinCompatRatingBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, clm.b.ratingBarStyle);
    }

    public SkinCompatRatingBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.eii = new e(this);
        this.eii.loadFromAttributes(attributeSet, i);
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.eii != null) {
            this.eii.aeq();
        }
    }
}
