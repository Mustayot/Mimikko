package com.mimikko.mimikkoui.ui_toolkit_library.image;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import def.bid;
import def.bie;

/* compiled from: ImageManager.java */
/* loaded from: classes2.dex */
public class b implements bie {
    private static b cWA;
    private final String TAG = getClass().getSimpleName();
    private bid cWB = bid.auF();

    private b() {
    }

    public static b auE() {
        if (cWA == null) {
            synchronized (b.class) {
                if (cWA == null) {
                    cWA = new b();
                }
            }
        }
        return cWA;
    }

    @Override // def.bie
    public void a(Context context, String str, ImageView imageView) {
        this.cWB.a(context, str, imageView);
    }

    @Override // def.bie
    public void b(Context context, String str, ImageView imageView) {
        this.cWB.b(context, str, imageView);
    }

    @Override // def.bie
    public void c(Context context, String str, ImageView imageView) {
        this.cWB.c(context, str, imageView);
    }

    @Override // def.bie
    public void a(Context context, String str, ImageView imageView, int i, int i2) {
        this.cWB.a(context, str, imageView, i, i2);
    }

    @Override // def.bie
    public void b(Context context, String str, ImageView imageView, int i, int i2) {
        this.cWB.b(context, str, imageView, i, i2);
    }

    @Override // def.bie
    public void d(Context context, String str, ImageView imageView) {
        this.cWB.d(context, str, imageView);
    }

    @Override // def.bie
    public void a(Context context, String str, ImageView imageView, int i) {
        this.cWB.a(context, str, imageView, i);
    }

    @Override // def.bie
    public void c(Context context, String str, ImageView imageView, int i, int i2) {
        this.cWB.c(context, str, imageView, i, i2);
    }

    @Override // def.bie
    public Drawable ae(Context context, String str) {
        return this.cWB.ae(context, str);
    }

    @Override // def.bie
    public Bitmap af(Context context, String str) {
        return this.cWB.af(context, str);
    }

    @Override // def.bie
    public void gw(Context context) {
        this.cWB.gw(context);
    }

    @Override // def.bie
    public void gx(Context context) {
        this.cWB.gx(context);
    }

    @Override // def.bie
    public void gy(Context context) {
        this.cWB.gy(context);
    }
}
