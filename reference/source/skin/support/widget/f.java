package skin.support.widget;

import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.widget.SeekBar;
import def.clm;
import def.clw;

/* compiled from: SkinCompatSeekBarHelper.java */
/* loaded from: classes2.dex */
public class f extends e {
    private int ein;
    private final SeekBar mView;

    public f(SeekBar seekBar) {
        super(seekBar);
        this.ein = 0;
        this.mView = seekBar;
    }

    @Override // skin.support.widget.e
    void loadFromAttributes(AttributeSet attributeSet, int i) {
        super.loadFromAttributes(attributeSet, i);
        TypedArray obtainStyledAttributes = this.mView.getContext().obtainStyledAttributes(attributeSet, clm.l.AppCompatSeekBar, i, 0);
        this.ein = obtainStyledAttributes.getResourceId(clm.l.AppCompatSeekBar_android_thumb, 0);
        obtainStyledAttributes.recycle();
        aeq();
    }

    @Override // skin.support.widget.e, skin.support.widget.c
    public void aeq() {
        super.aeq();
        this.ein = tq(this.ein);
        if (this.ein != 0) {
            this.mView.setThumb(clw.as(this.mView.getContext(), this.ein));
        }
    }
}
