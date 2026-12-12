package com.mimikko.user.function.changebind;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class ChangeBindActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        ChangeBindActivity changeBindActivity = (ChangeBindActivity) obj;
        changeBindActivity.type = changeBindActivity.getIntent().getStringExtra("type");
    }
}
