package com.umeng.weixin.handler;

import android.os.Bundle;
import com.umeng.socialize.UMShareListener;
import com.umeng.socialize.bean.SHARE_MEDIA;
import com.umeng.socialize.bean.UmengErrorCode;

/* loaded from: classes2.dex */
class h implements Runnable {
    final /* synthetic */ Bundle a;
    final /* synthetic */ UmengWXHandler b;

    h(UmengWXHandler umengWXHandler, Bundle bundle) {
        this.b = umengWXHandler;
        this.a = bundle;
    }

    @Override // java.lang.Runnable
    public void run() {
        UMShareListener uMShareListener;
        SHARE_MEDIA share_media;
        UmengWXHandler umengWXHandler = this.b;
        uMShareListener = this.b.n;
        UMShareListener shareListener = umengWXHandler.getShareListener(uMShareListener);
        share_media = this.b.i;
        shareListener.onError(share_media, new Throwable(UmengErrorCode.UnKnowCode.getMessage() + this.a.getString("error")));
    }
}
