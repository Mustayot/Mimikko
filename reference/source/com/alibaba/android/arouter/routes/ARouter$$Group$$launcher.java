package com.alibaba.android.arouter.routes;

import com.alibaba.android.arouter.facade.enums.RouteType;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.SetDefaultGuideActivity;
import def.fj;
import def.fx;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Group$$launcher implements fx {
    @Override // def.fx
    public void loadInto(Map<String, fj> map) {
        map.put("/launcher/set_default_guide", fj.a(RouteType.ACTIVITY, SetDefaultGuideActivity.class, "/launcher/set_default_guide", "launcher", null, -1, Integer.MIN_VALUE));
    }
}
