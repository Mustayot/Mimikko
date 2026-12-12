package com.umeng.weixin.handler;

import com.umeng.socialize.UMAuthListener;
import com.umeng.socialize.bean.SHARE_MEDIA;

/* loaded from: classes2.dex */
class i implements Runnable {
    final /* synthetic */ UMAuthListener a;
    final /* synthetic */ UmengWXHandler b;

    i(UmengWXHandler umengWXHandler, UMAuthListener uMAuthListener) {
        this.b = umengWXHandler;
        this.a = uMAuthListener;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.b.getAuthListener(this.a).onComplete(SHARE_MEDIA.WEIXIN, 1, null);
    }
}
