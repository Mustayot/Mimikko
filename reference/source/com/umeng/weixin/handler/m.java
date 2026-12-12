package com.umeng.weixin.handler;

import android.os.Bundle;
import com.umeng.socialize.PlatformConfig;
import com.umeng.socialize.UMAuthListener;
import com.umeng.socialize.common.QueuedWork;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import com.umeng.socialize.utils.SocializeUtils;
import java.util.Map;

/* loaded from: classes2.dex */
class m implements Runnable {
    final /* synthetic */ StringBuilder a;
    final /* synthetic */ UMAuthListener b;
    final /* synthetic */ UmengWXHandler c;

    m(UmengWXHandler umengWXHandler, StringBuilder sb, UMAuthListener uMAuthListener) {
        this.c = umengWXHandler;
        this.a = sb;
        this.b = uMAuthListener;
    }

    @Override // java.lang.Runnable
    public void run() {
        Bundle d;
        PlatformConfig.APPIDPlatform aPPIDPlatform;
        PlatformConfig.APPIDPlatform aPPIDPlatform2;
        String a = r.a(this.a.toString());
        try {
            Map<String, String> jsonToMap = SocializeUtils.jsonToMap(a);
            if (jsonToMap == null || jsonToMap.size() == 0) {
                this.c.f();
            }
            d = this.c.d(a);
            this.c.a(d);
            aPPIDPlatform = this.c.h;
            jsonToMap.put("aid", aPPIDPlatform.appId);
            aPPIDPlatform2 = this.c.h;
            jsonToMap.put(CommonNetImpl.AS, aPPIDPlatform2.appkey);
            jsonToMap.put("uid", jsonToMap.get("openid"));
            jsonToMap.put(CommonNetImpl.UNIONID, jsonToMap.get(CommonNetImpl.UNIONID));
            QueuedWork.runInMain(new n(this, jsonToMap));
        } catch (Exception unused) {
        }
    }
}
