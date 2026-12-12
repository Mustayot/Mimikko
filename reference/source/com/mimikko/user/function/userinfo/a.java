package com.mimikko.user.function.userinfo;

import android.view.View;
import com.mimikko.common.bean.e;
import def.bih;
import def.bij;
import java.util.Date;
import java.util.List;
import java.util.Map;

/* compiled from: UserInfoMvpContract.java */
/* loaded from: classes2.dex */
public interface a {

    /* compiled from: UserInfoMvpContract.java */
    /* renamed from: com.mimikko.user.function.userinfo.a$a, reason: collision with other inner class name */
    public interface InterfaceC0104a extends bij {
        void aCo();

        void ach();

        void bG(List<e> list);

        void fB(boolean z);

        void fC(String str);

        void ld(String str);

        void le(String str);

        void lf(String str);

        void lg(String str);

        void setBirthDay(String str);

        void setLocation(String str);
    }

    /* compiled from: UserInfoMvpContract.java */
    /* loaded from: classes.dex */
    public interface b extends bih<InterfaceC0104a> {
        void a(String str, String str2, String str3, String str4, String str5, String str6);

        void aCt();

        String aCu();

        String aCv();

        boolean b(String str, String str2, String str3, String str4, String str5, String str6);

        void g(Date date);

        String getBirthday();

        void h(Map.Entry<e, View> entry);

        void lh(String str);

        void li(String str);
    }
}
