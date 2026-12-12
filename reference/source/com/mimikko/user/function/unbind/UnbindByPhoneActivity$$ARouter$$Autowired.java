package com.mimikko.user.function.unbind;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class UnbindByPhoneActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        UnbindByPhoneActivity unbindByPhoneActivity = (UnbindByPhoneActivity) obj;
        unbindByPhoneActivity.type = unbindByPhoneActivity.getIntent().getStringExtra("type");
    }
}
