package com.mimikko.user.function.feedback.replenish;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class FeedbackRelenishActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        FeedbackRelenishActivity feedbackRelenishActivity = (FeedbackRelenishActivity) obj;
        feedbackRelenishActivity.dnE = feedbackRelenishActivity.getIntent().getIntExtra(com.mimikko.user.c.dlx, feedbackRelenishActivity.dnE);
    }
}
