package com.mimikko.mimikkoui.note.widgets;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import def.bbe;

/* loaded from: classes2.dex */
public class TextSizeLayout extends FrameLayout implements View.OnClickListener {
    private a cDc;
    private TextView cDd;
    private TextView cDe;
    private TextView cDf;
    private int size;

    public interface a {
        void me(int i);
    }

    public TextSizeLayout(@NonNull Context context) {
        this(context, null);
    }

    public TextSizeLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public TextSizeLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        cB(context);
    }

    private void cB(Context context) {
        View inflate = LayoutInflater.from(context).inflate(bbe.l.layout_note_text_size, (ViewGroup) this, false);
        this.cDd = (TextView) inflate.findViewById(bbe.i.tv_note_textsize_small);
        this.cDe = (TextView) inflate.findViewById(bbe.i.tv_note_textsize_medium);
        this.cDf = (TextView) inflate.findViewById(bbe.i.tv_note_textsize_large);
        this.cDd.setOnClickListener(this);
        this.cDe.setOnClickListener(this);
        this.cDf.setOnClickListener(this);
        addView(inflate);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        setSelectedTextSize(bN(view), true);
    }

    public void setSelectedTextSize(int i, boolean z) {
        this.cDd.setSelected(false);
        this.cDe.setSelected(false);
        this.cDf.setSelected(false);
        ms(i).setSelected(true);
        if (this.cDc == null || !z) {
            return;
        }
        this.cDc.me(i);
    }

    private int bN(View view) {
        if (view == this.cDe) {
            return 5;
        }
        return view == this.cDf ? 6 : 4;
    }

    private View ms(int i) {
        if (i == 5) {
            return this.cDe;
        }
        if (i == 6) {
            return this.cDf;
        }
        return this.cDd;
    }

    public void setOnTextSizeChangedListener(a aVar) {
        this.cDc = aVar;
    }
}
