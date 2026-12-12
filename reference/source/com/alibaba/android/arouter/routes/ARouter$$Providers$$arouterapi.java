package com.alibaba.android.arouter.routes;

import com.alibaba.android.arouter.facade.enums.RouteType;
import def.et;
import def.ev;
import def.fj;
import def.fw;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Providers$$arouterapi implements fw {
    @Override // def.fw
    public void loadInto(Map<String, fj> map) {
        map.put("com.alibaba.android.arouter.facade.service.AutowiredService", fj.a(RouteType.PROVIDER, et.class, "/arouter/service/autowired", "arouter", null, -1, Integer.MIN_VALUE));
        map.put("com.alibaba.android.arouter.facade.service.InterceptorService", fj.a(RouteType.PROVIDER, ev.class, "/arouter/service/interceptor", "arouter", null, -1, Integer.MIN_VALUE));
    }
}
