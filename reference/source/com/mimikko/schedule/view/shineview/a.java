package com.mimikko.schedule.view.shineview;

import android.animation.ValueAnimator;
import android.graphics.Canvas;
import com.daasuu.ei.Ease;
import com.mimikko.mimikkoui.servant_board_feature.widgets.b;

/* compiled from: ShineAnimator.java */
/* loaded from: classes2.dex */
class a extends ValueAnimator {
    private float MAX_VALUE = 1.5f;
    private long abN = b.cLm;
    private Canvas clC;

    a() {
        setFloatValues(1.0f, this.MAX_VALUE);
        setDuration(this.abN);
        setStartDelay(200L);
        setInterpolator(new com.daasuu.ei.b(Ease.QUART_OUT));
    }

    a(long j, float f, long j2) {
        setFloatValues(1.0f, f);
        setDuration(j);
        setStartDelay(j2);
        setInterpolator(new com.daasuu.ei.b(Ease.QUART_OUT));
    }

    public void a(ShineView shineView, int i, int i2) {
        start();
    }

    public void t(Canvas canvas) {
        this.clC = canvas;
    }
}
