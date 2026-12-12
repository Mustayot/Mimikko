package skin.support.widget;

import android.R;
import android.content.Context;
import android.util.AttributeSet;
import android.widget.ProgressBar;

/* loaded from: classes2.dex */
public class SkinCompatProgressBar extends ProgressBar implements g {
    private e eii;

    public SkinCompatProgressBar(Context context) {
        this(context, null);
    }

    public SkinCompatProgressBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.progressBarStyle);
    }

    public SkinCompatProgressBar(Context context, AttributeSet attributeSet, int i) {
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
