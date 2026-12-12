package com.umeng.weixin.handler;

import com.umeng.socialize.UMAuthListener;
import com.umeng.socialize.bean.SHARE_MEDIA;
import java.util.Map;

/* loaded from: classes2.dex */
class k implements Runnable {
    final /* synthetic */ Map a;
    final /* synthetic */ UmengWXHandler b;

    k(UmengWXHandler umengWXHandler, Map map) {
        this.b = umengWXHandler;
        this.a = map;
    }

    @Override // java.lang.Runnable
    public void run() {
        UMAuthListener uMAuthListener;
        UmengWXHandler umengWXHandler = this.b;
        uMAuthListener = this.b.j;
        umengWXHandler.getAuthListener(uMAuthListener).onComplete(SHARE_MEDIA.WEIXIN, 0, this.a);
    }
}
