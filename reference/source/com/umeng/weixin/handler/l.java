package com.umeng.weixin.handler;

/* loaded from: classes2.dex */
class l implements com.umeng.weixin.umengwx.e {
    final /* synthetic */ UmengWXHandler a;

    l(UmengWXHandler umengWXHandler) {
        this.a = umengWXHandler;
    }

    @Override // com.umeng.weixin.umengwx.e
    public void a(com.umeng.weixin.umengwx.a aVar) {
    }

    @Override // com.umeng.weixin.umengwx.e
    public void a(com.umeng.weixin.umengwx.b bVar) {
        switch (bVar.a()) {
            case 1:
                this.a.a((com.umeng.weixin.umengwx.i) bVar);
                break;
            case 2:
                this.a.a((com.umeng.weixin.umengwx.k) bVar);
                break;
        }
    }
}
