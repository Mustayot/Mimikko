package com.mimikko.mimikkoui.information_feature.function.dailyshare;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class DailyShareActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        DailyShareActivity dailyShareActivity = (DailyShareActivity) obj;
        dailyShareActivity.cin = dailyShareActivity.getIntent().getStringExtra("dailyShareArticleId");
    }
}
