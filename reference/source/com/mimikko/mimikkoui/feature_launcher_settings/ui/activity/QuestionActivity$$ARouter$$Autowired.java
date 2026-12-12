package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes.dex */
public class QuestionActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        QuestionActivity questionActivity = (QuestionActivity) obj;
        questionActivity.content = questionActivity.getIntent().getStringExtra("content");
        questionActivity.title = questionActivity.getIntent().getStringExtra("title");
    }
}
