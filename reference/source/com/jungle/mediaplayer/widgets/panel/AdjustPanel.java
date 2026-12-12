package com.jungle.mediaplayer.widgets.panel;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ProgressBar;
import com.jungle.mediaplayer.c;

/* loaded from: classes.dex */
public class AdjustPanel extends FrameLayout {
    private ImageView bsM;
    private ProgressBar bsN;

    public AdjustPanel(Context context) {
        super(context);
        bw(context);
    }

    public AdjustPanel(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        bw(context);
    }

    public AdjustPanel(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        bw(context);
    }

    private void bw(Context context) {
        View.inflate(context, c.i.layout_adjust_panel, this);
        this.bsM = (ImageView) findViewById(c.g.adjust_icon);
        this.bsN = (ProgressBar) findViewById(c.g.adjust_percent);
    }

    public void as(float f) {
        h(c.f.ic_adjust_volume_dp, f);
    }

    public void at(float f) {
        h(c.f.ic_adjust_brightness_50dp, f);
    }

    public void Rh() {
        ((ViewGroup) getParent()).setVisibility(8);
    }

    private void h(int i, float f) {
        this.bsM.setImageResource(i);
        this.bsN.setProgress((int) (f * 100.0f));
        ((ViewGroup) getParent()).setVisibility(0);
    }
}
