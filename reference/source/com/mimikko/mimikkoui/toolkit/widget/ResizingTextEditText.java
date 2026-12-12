package com.mimikko.mimikkoui.toolkit.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.support.v7.widget.AppCompatEditText;
import android.util.AttributeSet;
import def.bfp;
import def.bhv;

/* loaded from: classes2.dex */
public class ResizingTextEditText extends AppCompatEditText {
    private int cUS;
    private int cUT;

    public ResizingTextEditText(Context context) {
        super(context);
        init(context, null);
    }

    public ResizingTextEditText(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init(context, attributeSet);
    }

    public ResizingTextEditText(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init(context, attributeSet);
    }

    private void init(Context context, AttributeSet attributeSet) {
        this.cUS = (int) getTextSize();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, bfp.m.ResizingText);
        this.cUT = (int) obtainStyledAttributes.getDimension(bfp.m.ResizingText_resizing_text_min_size, this.cUS);
        obtainStyledAttributes.recycle();
    }

    private void aun() {
        if (this.cUS <= 0) {
            this.cUS = (int) getTextSize();
        }
    }

    @Override // android.widget.TextView
    protected void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        super.onTextChanged(charSequence, i, i2, i3);
        aun();
        bhv.a(this, this.cUS, this.cUT);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        aun();
        bhv.a(this, this.cUS, this.cUT);
    }
}
