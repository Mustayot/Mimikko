package com.mimikko.mimikkoui.feature_checkin.function.resign;

import com.mimikko.mimikkoui.feature_checkin.beans.RelenishDataBean;
import def.bih;
import def.bii;
import java.util.List;

/* compiled from: ReplenishSignContract.java */
/* loaded from: classes.dex */
public interface b {

    /* compiled from: ReplenishSignContract.java */
    public interface a extends bih<InterfaceC0042b> {
        void f(List<RelenishDataBean> list, int i);

        void init();
    }

    /* compiled from: ReplenishSignContract.java */
    /* renamed from: com.mimikko.mimikkoui.feature_checkin.function.resign.b$b, reason: collision with other inner class name */
    public interface InterfaceC0042b extends bii {
        void a(String str, Runnable runnable);

        void ach();

        void aci();

        void ah(List<RelenishDataBean> list);

        void fr(String str);

        void setReplenishCardCount(int i);
    }
}
