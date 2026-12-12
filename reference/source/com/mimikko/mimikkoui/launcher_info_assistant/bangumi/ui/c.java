package com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui;

import android.support.annotation.NonNull;
import java.util.List;

/* compiled from: BangumiListContract.java */
/* loaded from: classes2.dex */
public interface c {

    /* compiled from: BangumiListContract.java */
    public interface a {
        void aS(@NonNull List<com.mimikko.common.bean.a> list);

        void amO();

        void amP();

        @NonNull
        List<com.mimikko.common.bean.a> amQ();
    }

    /* compiled from: BangumiListContract.java */
    /* loaded from: classes.dex */
    public interface b {
        <T extends a> void a(int i, @NonNull T t);

        @NonNull
        List<com.mimikko.common.bean.a> amQ();

        boolean ana();

        void refresh();
    }

    /* compiled from: BangumiListContract.java */
    /* renamed from: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c$c, reason: collision with other inner class name */
    public interface InterfaceC0065c extends a {
        void aW(@NonNull List<String> list);

        void ec(boolean z);
    }

    /* compiled from: BangumiListContract.java */
    /* loaded from: classes.dex */
    public interface d extends b {
        boolean ane();

        @NonNull
        List<String> anf();

        void gG(@NonNull String str);
    }
}
