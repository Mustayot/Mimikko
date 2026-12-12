package com.mimikko.mimikkoui.feature_launcher_init.activity;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes.dex */
public class NewFeaturesActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        NewFeaturesActivity newFeaturesActivity = (NewFeaturesActivity) obj;
        newFeaturesActivity.bYl = newFeaturesActivity.getIntent().getStringExtra("routerPath");
    }
}
