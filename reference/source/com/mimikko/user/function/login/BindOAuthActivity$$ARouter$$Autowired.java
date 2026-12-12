package com.mimikko.user.function.login;

import com.mimikko.user.beans.OAuthPayload;
import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class BindOAuthActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        BindOAuthActivity bindOAuthActivity = (BindOAuthActivity) obj;
        bindOAuthActivity.dpO = (OAuthPayload) bindOAuthActivity.getIntent().getParcelableExtra("payload");
    }
}
