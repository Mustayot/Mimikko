package com.mimikko.servant.activity;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class SDCardPermissionActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        SDCardPermissionActivity sDCardPermissionActivity = (SDCardPermissionActivity) obj;
        sDCardPermissionActivity.url = sDCardPermissionActivity.getIntent().getStringExtra("url");
        sDCardPermissionActivity.title = sDCardPermissionActivity.getIntent().getStringExtra("title");
    }
}
