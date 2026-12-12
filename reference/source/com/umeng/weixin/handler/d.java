package com.umeng.weixin.handler;

import com.umeng.socialize.UMAuthListener;
import com.umeng.socialize.bean.SHARE_MEDIA;
import com.umeng.socialize.bean.UmengErrorCode;
import java.util.Map;

/* loaded from: classes2.dex */
class d implements Runnable {
    final /* synthetic */ UMAuthListener a;
    final /* synthetic */ Map b;
    final /* synthetic */ UmengWXHandler c;

    d(UmengWXHandler umengWXHandler, UMAuthListener uMAuthListener, Map map) {
        this.c = umengWXHandler;
        this.a = uMAuthListener;
        this.b = map;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.c.getAuthListener(this.a).onError(SHARE_MEDIA.WEIXIN, 2, new Throwable(UmengErrorCode.RequestForUserProfileFailed.getMessage() + ((String) this.b.get("errcode"))));
    }
}
