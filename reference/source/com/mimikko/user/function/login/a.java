package com.mimikko.user.function.login;

import com.mimikko.user.beans.OAuthPayload;
import com.umeng.socialize.bean.SHARE_MEDIA;
import def.bih;
import def.bii;

/* compiled from: LoginMvpContract.java */
/* loaded from: classes2.dex */
public interface a {

    /* compiled from: LoginMvpContract.java */
    /* renamed from: com.mimikko.user.function.login.a$a, reason: collision with other inner class name */
    public interface InterfaceC0096a extends bii {
        void a(OAuthPayload oAuthPayload);

        void aAG();

        void aAH();

        void fv(boolean z);
    }

    /* compiled from: LoginMvpContract.java */
    public interface b extends bih<InterfaceC0096a> {
        void a(String str, String str2, OAuthPayload oAuthPayload);

        void b(OAuthPayload oAuthPayload);

        void c(SHARE_MEDIA share_media);

        void init();
    }
}
