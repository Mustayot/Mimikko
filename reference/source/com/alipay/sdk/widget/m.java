package com.alipay.sdk.widget;

import android.view.animation.Animation;
import com.alipay.sdk.widget.j;

/* loaded from: classes.dex */
class m extends j.a {
    final /* synthetic */ WebViewWindow a;
    final /* synthetic */ String b;
    final /* synthetic */ j c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    m(j jVar, WebViewWindow webViewWindow, String str) {
        super(jVar, null);
        this.c = jVar;
        this.a = webViewWindow;
        this.b = str;
    }

    @Override // com.alipay.sdk.widget.j.a, android.view.animation.Animation.AnimationListener
    public void onAnimationEnd(Animation animation) {
        WebViewWindow webViewWindow;
        this.c.removeView(this.a);
        webViewWindow = this.c.x;
        webViewWindow.a(this.b);
        this.c.v = false;
    }
}
