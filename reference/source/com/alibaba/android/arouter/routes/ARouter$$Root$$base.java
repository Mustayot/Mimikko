package com.alibaba.android.arouter.routes;

import android.support.v4.app.NotificationCompat;
import def.fx;
import def.fy;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Root$$base implements fy {
    @Override // def.fy
    public void loadInto(Map<String, Class<? extends fx>> map) {
        map.put(NotificationCompat.CATEGORY_SERVICE, ARouter$$Group$$service.class);
    }
}
