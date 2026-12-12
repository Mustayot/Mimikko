package com.alibaba.android.arouter.routes;

import com.tencent.sonic.sdk.SonicSession;
import def.fx;
import def.fy;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Root$$store_feature implements fy {
    @Override // def.fy
    public void loadInto(Map<String, Class<? extends fx>> map) {
        map.put(SonicSession.OFFLINE_MODE_STORE, ARouter$$Group$$store.class);
    }
}
