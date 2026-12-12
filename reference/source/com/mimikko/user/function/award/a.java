package com.mimikko.user.function.award;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.mimikko.user.beans.AwardModel;
import def.bih;
import def.bii;
import java.util.List;

/* compiled from: MyAwardContract.java */
/* loaded from: classes2.dex */
public interface a {

    /* compiled from: MyAwardContract.java */
    /* renamed from: com.mimikko.user.function.award.a$a, reason: collision with other inner class name */
    public interface InterfaceC0089a extends bii {
        void a(@Nullable d dVar);

        void a(boolean z, @Nullable String str, @Nullable String str2);

        void b(String str, int i, String str2);

        void b(boolean z, @Nullable List<AwardModel> list);

        void g(String str, String str2, String str3);

        void km(String str);
    }

    /* compiled from: MyAwardContract.java */
    public interface b extends bih<InterfaceC0089a> {
        void asy();

        void kn(@NonNull String str);

        void oS(int i);
    }
}
