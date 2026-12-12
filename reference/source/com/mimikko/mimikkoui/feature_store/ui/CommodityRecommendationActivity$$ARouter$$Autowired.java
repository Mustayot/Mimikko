package com.mimikko.mimikkoui.feature_store.ui;

import def.axp;
import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes.dex */
public class CommodityRecommendationActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        CommodityRecommendationActivity commodityRecommendationActivity = (CommodityRecommendationActivity) obj;
        commodityRecommendationActivity.ceS = commodityRecommendationActivity.getIntent().getStringExtra(axp.ceR);
    }
}
