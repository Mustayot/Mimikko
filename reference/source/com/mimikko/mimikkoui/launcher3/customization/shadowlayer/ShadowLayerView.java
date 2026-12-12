package com.mimikko.mimikkoui.launcher3.customization.shadowlayer;

import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import com.android.launcher3.ba;

/* loaded from: classes2.dex */
public class ShadowLayerView extends LinearLayout implements a {
    private c crV;
    private ColorDrawable crW;

    @Override // def.bij
    public void abY() {
    }

    @Override // def.bij
    public void acf() {
    }

    @Override // def.bij
    public void fB(String str) {
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.shadowlayer.a
    public View getAnimationView() {
        return this;
    }

    @Override // def.bij
    public void onFinish() {
    }

    public ShadowLayerView(Context context) {
        super(context);
        init();
    }

    public ShadowLayerView(Context context, @Nullable AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    public ShadowLayerView(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init();
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.shadowlayer.a
    public void init() {
        abY();
        aca();
        acf();
    }

    @Override // def.bij
    public void aca() {
        this.crV = new c(this);
        this.crW = new ColorDrawable(getResources().getColor(ba.f.mimikko_launcher_shadow_layer_bg));
        setBackground(this.crW);
        alS();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        b.alT().a(this.crV);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        b.alT().b(this.crV);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.shadowlayer.a
    public void alS() {
        this.crW.setAlpha(0);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.shadowlayer.a
    public ColorDrawable getAnimationDrawable() {
        return this.crW;
    }
}
