package com.mimikko.mimikkoui.note.widgets;

import android.content.Context;
import android.graphics.Color;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import def.bbe;

/* loaded from: classes2.dex */
public class TextColorLayout extends FrameLayout implements View.OnClickListener {
    private LinearLayout cDa;
    private a cDb;

    public interface a {
        void md(int i);
    }

    public TextColorLayout(@NonNull Context context) {
        this(context, null);
    }

    public TextColorLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public TextColorLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        cB(context);
    }

    private void cB(Context context) {
        View inflate = LayoutInflater.from(context).inflate(bbe.l.layout_note_text_colors, (ViewGroup) this, false);
        this.cDa = (LinearLayout) inflate.findViewById(bbe.i.layout_selector_color_container);
        String[] stringArray = context.getResources().getStringArray(bbe.c.TextColors);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(bbe.g.note_circle_color_padding);
        for (String str : stringArray) {
            CircleColorView circleColorView = new CircleColorView(getContext());
            circleColorView.setOnClickListener(this);
            circleColorView.setPadding(dimensionPixelSize, dimensionPixelSize, dimensionPixelSize, dimensionPixelSize);
            circleColorView.setPaintColor(Color.parseColor(str));
            this.cDa.addView(circleColorView);
        }
        addView(inflate);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.cDa != null && (view instanceof CircleColorView)) {
            setSelectedColors(((CircleColorView) view).getPaintColor(), true);
        }
    }

    public void setSelectedColors(int i, boolean z) {
        for (int i2 = 0; i2 < this.cDa.getChildCount(); i2++) {
            View childAt = this.cDa.getChildAt(i2);
            if (childAt instanceof CircleColorView) {
                CircleColorView circleColorView = (CircleColorView) childAt;
                if (i == circleColorView.getPaintColor()) {
                    circleColorView.setSelector(true);
                } else {
                    circleColorView.setSelector(false);
                }
            }
        }
        if (this.cDb == null || !z) {
            return;
        }
        this.cDb.md(i);
    }

    public void setOnTextColorChangedListener(a aVar) {
        this.cDb = aVar;
    }
}
