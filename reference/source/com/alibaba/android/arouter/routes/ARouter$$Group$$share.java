package com.alibaba.android.arouter.routes;

import com.alibaba.android.arouter.facade.enums.RouteType;
import com.mimikko.mimikkoui.share_feature.ShareActivity;
import def.fj;
import def.fx;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Group$$share implements fx {
    @Override // def.fx
    public void loadInto(Map<String, fj> map) {
        map.put("/share/main", fj.a(RouteType.ACTIVITY, ShareActivity.class, "/share/main", "share", new HashMap<String, Integer>() { // from class: com.alibaba.android.arouter.routes.ARouter$$Group$$share.1
            {
                put("shareInfo", 9);
                put("imagePath", 8);
                put("message", 8);
            }
        }, -1, Integer.MIN_VALUE));
    }
}
