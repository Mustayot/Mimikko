package skin.support.widget;

import android.content.Context;
import android.support.v7.widget.AppCompatSeekBar;
import android.util.AttributeSet;
import def.clm;

/* loaded from: classes2.dex */
public class SkinCompatSeekBar extends AppCompatSeekBar implements g {
    private f eim;

    public SkinCompatSeekBar(Context context) {
        this(context, null);
    }

    public SkinCompatSeekBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, clm.b.seekBarStyle);
    }

    public SkinCompatSeekBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.eim = new f(this);
        this.eim.loadFromAttributes(attributeSet, i);
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.eim != null) {
            this.eim.aeq();
        }
    }
}
