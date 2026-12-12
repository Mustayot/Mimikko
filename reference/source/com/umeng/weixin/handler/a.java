package com.umeng.weixin.handler;

import com.umeng.socialize.UMShareListener;
import com.umeng.socialize.bean.SHARE_MEDIA;
import com.umeng.socialize.bean.UmengErrorCode;

/* loaded from: classes2.dex */
class a implements Runnable {
    final /* synthetic */ UMShareListener a;
    final /* synthetic */ UmengWXHandler b;

    a(UmengWXHandler umengWXHandler, UMShareListener uMShareListener) {
        this.b = umengWXHandler;
        this.a = uMShareListener;
    }

    @Override // java.lang.Runnable
    public void run() {
        SHARE_MEDIA share_media;
        UMShareListener shareListener = this.b.getShareListener(this.a);
        share_media = this.b.i;
        shareListener.onError(share_media, new Throwable(UmengErrorCode.NotInstall.getMessage()));
    }
}
