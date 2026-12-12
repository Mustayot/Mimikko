package com.alibaba.android.arouter.routes;

import android.support.v4.app.NotificationCompat;
import com.alibaba.android.arouter.facade.enums.RouteType;
import def.atm;
import def.atn;
import def.fj;
import def.fw;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Providers$$base implements fw {
    @Override // def.fw
    public void loadInto(Map<String, fj> map) {
        map.put("com.alibaba.android.arouter.facade.service.DegradeService", fj.a(RouteType.PROVIDER, atm.class, "/service/degrade", NotificationCompat.CATEGORY_SERVICE, null, -1, Integer.MIN_VALUE));
        map.put("com.alibaba.android.arouter.facade.service.SerializationService", fj.a(RouteType.PROVIDER, atn.class, "/service/json", NotificationCompat.CATEGORY_SERVICE, null, -1, Integer.MIN_VALUE));
    }
}
