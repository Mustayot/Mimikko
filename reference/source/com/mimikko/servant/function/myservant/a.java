package com.mimikko.servant.function.myservant;

import com.mimikko.servant.beans.ServantAppearanceData;
import com.mimikko.servant.beans.ServantColor;
import com.mimikko.servant.beans.VoicePackageInfo;
import def.bih;
import def.bii;
import java.util.List;

/* compiled from: MyServantContract.java */
/* loaded from: classes2.dex */
public interface a {

    /* compiled from: MyServantContract.java */
    /* renamed from: com.mimikko.servant.function.myservant.a$a, reason: collision with other inner class name */
    /* loaded from: classes.dex */
    public interface InterfaceC0086a extends bih<b> {
        void ZQ();

        void a(ServantColor servantColor);

        void axU();

        void axV();

        void axW();

        void axX();

        void axY();

        void axZ();

        void aya();

        void ayb();

        void d(VoicePackageInfo voicePackageInfo);

        void e(VoicePackageInfo voicePackageInfo);

        void f(VoicePackageInfo voicePackageInfo);

        void g(VoicePackageInfo voicePackageInfo);

        void onResume();
    }

    /* compiled from: MyServantContract.java */
    public interface b extends bii {
        void a(ServantAppearanceData servantAppearanceData, int i);

        void a(VoicePackageInfo voicePackageInfo);

        void a(List<VoicePackageInfo> list, int i, int i2);

        void ach();

        void ah(String str, String str2);

        void axt();

        void b(VoicePackageInfo voicePackageInfo);

        void bZ(int i, int i2);

        void c(VoicePackageInfo voicePackageInfo);

        void ca(int i, int i2);

        void fd(boolean z);

        void fe(boolean z);

        void jr(String str);

        void js(String str);

        void jt(String str);

        void ju(String str);

        void k(String str, boolean z);

        void l(String str, boolean z);

        void m(String str, boolean z);

        void n(String str, boolean z);

        void o(String str, boolean z);

        void oJ(int i);

        void p(String str, boolean z);
    }
}
