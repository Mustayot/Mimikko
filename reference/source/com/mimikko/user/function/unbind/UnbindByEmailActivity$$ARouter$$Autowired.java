package com.mimikko.user.function.unbind;

import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class UnbindByEmailActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        UnbindByEmailActivity unbindByEmailActivity = (UnbindByEmailActivity) obj;
        unbindByEmailActivity.type = unbindByEmailActivity.getIntent().getStringExtra("type");
    }
}
