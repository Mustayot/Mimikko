package com.umeng.weixin.handler;

import com.umeng.socialize.UMAuthListener;
import com.umeng.socialize.bean.SHARE_MEDIA;
import com.umeng.socialize.bean.UmengErrorCode;

/* loaded from: classes2.dex */
class c implements Runnable {
    final /* synthetic */ UMAuthListener a;
    final /* synthetic */ String b;
    final /* synthetic */ UmengWXHandler c;

    c(UmengWXHandler umengWXHandler, UMAuthListener uMAuthListener, String str) {
        this.c = umengWXHandler;
        this.a = uMAuthListener;
        this.b = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.c.getAuthListener(this.a).onError(SHARE_MEDIA.WEIXIN, 2, new Throwable(UmengErrorCode.RequestForUserProfileFailed.getMessage() + this.b));
    }
}
