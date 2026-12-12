package com.mimikko.user.function.skin;

import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import def.bih;
import def.bij;

/* compiled from: CustomSkinContract.java */
/* loaded from: classes2.dex */
public interface a {

    /* compiled from: CustomSkinContract.java */
    /* renamed from: com.mimikko.user.function.skin.a$a, reason: collision with other inner class name */
    public interface InterfaceC0101a extends bih<b> {
        void a(Bitmap bitmap, int i, int i2, int i3, boolean z);

        void aBV();

        void init();

        void pl(int i);

        void u(Intent intent);
    }

    /* compiled from: CustomSkinContract.java */
    public interface b extends bij {
        int aBP();

        int aBQ();

        void aBR();

        void aBS();

        boolean aBT();

        void aBU();

        @Override // def.bij
        void onFinish();

        void ph(int i);

        void pi(int i);

        void pj(int i);

        void pk(int i);

        void setBackgroundDrawable(Drawable drawable);

        void setThemeColor(int i);
    }
}
