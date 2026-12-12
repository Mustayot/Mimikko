package com.alibaba.android.arouter.routes;

import com.mimikko.servant.beans.ServantFileAction;
import def.fx;
import def.fy;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Root$$servant_feature implements fy {
    @Override // def.fy
    public void loadInto(Map<String, Class<? extends fx>> map) {
        map.put(ServantFileAction.HANDLER_SERVANT, ARouter$$Group$$servant.class);
    }
}
