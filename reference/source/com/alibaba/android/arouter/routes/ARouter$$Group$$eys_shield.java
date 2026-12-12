package com.alibaba.android.arouter.routes;

import com.alibaba.android.arouter.facade.enums.RouteType;
import com.mimikko.mimikkoui.eyeshield.b;
import com.mimikko.mimikkoui.eyeshield.setting.EyeShieldSettingActivity;
import def.fj;
import def.fx;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Group$$eys_shield implements fx {
    @Override // def.fx
    public void loadInto(Map<String, fj> map) {
        map.put(b.bVg, fj.a(RouteType.ACTIVITY, EyeShieldSettingActivity.class, b.bVg, "eys_shield", null, -1, Integer.MIN_VALUE));
    }
}
