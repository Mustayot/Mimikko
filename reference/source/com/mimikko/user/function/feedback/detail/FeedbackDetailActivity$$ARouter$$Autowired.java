package com.mimikko.user.function.feedback.detail;

import com.mimikko.user.c;
import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class FeedbackDetailActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        FeedbackDetailActivity feedbackDetailActivity = (FeedbackDetailActivity) obj;
        feedbackDetailActivity.dnp = feedbackDetailActivity.getIntent().getIntExtra(c.dlx, feedbackDetailActivity.dnp);
        feedbackDetailActivity.dnq = feedbackDetailActivity.getIntent().getBooleanExtra(c.dly, feedbackDetailActivity.dnq);
    }
}
