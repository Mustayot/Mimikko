package com.alibaba.android.arouter.routes;

import com.alibaba.android.arouter.facade.enums.RouteType;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.ServiceCardEditActivity;
import def.fj;
import def.fx;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Group$$serviceCard implements fx {
    @Override // def.fx
    public void loadInto(Map<String, fj> map) {
        map.put("/serviceCard/edit", fj.a(RouteType.ACTIVITY, ServiceCardEditActivity.class, "/servicecard/edit", "servicecard", null, -1, Integer.MIN_VALUE));
    }
}
