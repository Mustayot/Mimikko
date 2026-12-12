package com.mimikko.user.function.safecenter;

import com.mimikko.user.beans.LoginMode;
import com.mimikko.user.beans.models.UserEntity;
import com.umeng.socialize.bean.SHARE_MEDIA;
import def.bih;
import def.bij;

/* compiled from: SecurityCenterContract.java */
/* loaded from: classes2.dex */
public interface a {

    /* compiled from: SecurityCenterContract.java */
    /* renamed from: com.mimikko.user.function.safecenter.a$a, reason: collision with other inner class name */
    public interface InterfaceC0100a extends bih<b> {
        void ZQ();

        void c(UserEntity userEntity);

        void d(SHARE_MEDIA share_media);

        void kW(String str);
    }

    /* compiled from: SecurityCenterContract.java */
    public interface b extends bij {
        void a(LoginMode loginMode);

        void aBF();

        void aBG();

        void aBH();

        void aBI();

        void b(LoginMode loginMode);

        void c(LoginMode loginMode);

        void d(LoginMode loginMode);

        void e(LoginMode loginMode);

        void kS(String str);

        void kT(String str);

        void kU(String str);
    }
}
