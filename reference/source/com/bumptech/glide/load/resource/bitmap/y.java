package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import def.rz;

/* compiled from: UnitBitmapDecoder.java */
/* loaded from: classes.dex */
public final class y implements com.bumptech.glide.load.h<Bitmap, Bitmap> {
    @Override // com.bumptech.glide.load.h
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public boolean a(@NonNull Bitmap bitmap, @NonNull com.bumptech.glide.load.g gVar) {
        return true;
    }

    @Override // com.bumptech.glide.load.h
    public com.bumptech.glide.load.engine.t<Bitmap> a(@NonNull Bitmap bitmap, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new a(bitmap);
    }

    /* compiled from: UnitBitmapDecoder.java */
    private static final class a implements com.bumptech.glide.load.engine.t<Bitmap> {
        private final Bitmap fC;

        @Override // com.bumptech.glide.load.engine.t
        public void recycle() {
        }

        a(@NonNull Bitmap bitmap) {
            this.fC = bitmap;
        }

        @Override // com.bumptech.glide.load.engine.t
        @NonNull
        public Class<Bitmap> xV() {
            return Bitmap.class;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.bumptech.glide.load.engine.t
        @NonNull
        public Bitmap get() {
            return this.fC;
        }

        @Override // com.bumptech.glide.load.engine.t
        public int getSize() {
            return rz.z(this.fC);
        }
    }
}
