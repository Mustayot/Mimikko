package com.mimikko.mimikkoui.feature_store.ui;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes.dex */
public class WebShopActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        WebShopActivity webShopActivity = (WebShopActivity) obj;
        webShopActivity.ceV = webShopActivity.getIntent().getStringExtra("WhichPage");
    }
}
