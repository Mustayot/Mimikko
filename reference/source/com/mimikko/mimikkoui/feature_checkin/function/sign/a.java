package com.mimikko.mimikkoui.feature_checkin.function.sign;

import com.mimikko.common.bean.ShareInfo;
import com.mimikko.mimikkoui.feature_checkin.beans.SignInformation;
import def.bih;
import def.bii;
import java.util.List;

/* compiled from: SignContract.java */
/* loaded from: classes.dex */
public interface a {

    /* compiled from: SignContract.java */
    /* renamed from: com.mimikko.mimikkoui.feature_checkin.function.sign.a$a, reason: collision with other inner class name */
    public interface InterfaceC0043a extends bih<b> {
        void acE();

        void acF();

        void acG();

        void acH();

        void acI();

        void acJ();

        void acK();

        void acL();
    }

    /* compiled from: SignContract.java */
    public interface b extends bii {
        void a(ShareInfo shareInfo);

        void a(SignInformation signInformation, boolean z);

        void acy();

        void acz();

        void ak(List<CharSequence> list);

        void al(List<CharSequence> list);

        void cQ(boolean z);

        void cR(boolean z);

        void cS(boolean z);

        void cT(boolean z);

        void fu(String str);

        void kb(int i);
    }
}
