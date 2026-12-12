package com.mimikko.mimikkoui.task.ui;

import android.content.Context;
import android.graphics.Rect;
import android.support.v4.view.OnApplyWindowInsetsListener;
import android.support.v4.view.ViewCompat;
import android.support.v4.view.WindowInsetsCompat;
import android.util.AttributeSet;
import android.view.View;
import android.widget.RelativeLayout;
import def.bgl;

/* loaded from: classes2.dex */
public class GuideMaskLayout extends RelativeLayout {
    private b cQz;

    public GuideMaskLayout(Context context) {
        super(context);
    }

    public GuideMaskLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public GuideMaskLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public void setGuideMask(b bVar) {
        this.cQz = bVar;
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        ViewCompat.setOnApplyWindowInsetsListener(this, new OnApplyWindowInsetsListener() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$GuideMaskLayout$V459i3JHYRXszoTaMl0OFboZZ3w
            @Override // android.support.v4.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                WindowInsetsCompat a;
                a = GuideMaskLayout.a(view, windowInsetsCompat);
                return a;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ WindowInsetsCompat a(View view, WindowInsetsCompat windowInsetsCompat) {
        bgl.d("GuideMaskLayout", "onApplyWindowInsets: bottom=" + windowInsetsCompat.getSystemWindowInsetBottom());
        return windowInsetsCompat;
    }

    @Override // android.view.View
    protected boolean fitSystemWindows(Rect rect) {
        bgl.d("GuideMaskLayout", "fitSystemWindows: bottom=" + rect.bottom);
        return super.fitSystemWindows(rect);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        com.mimikko.mimikkoui.task.b.asG().a(this.cQz);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        com.mimikko.mimikkoui.task.b.asG().b(this.cQz);
    }
}
