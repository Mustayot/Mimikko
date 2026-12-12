package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import com.bumptech.glide.load.resource.bitmap.n;
import def.mi;
import def.ml;
import def.rr;
import def.rv;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: StreamBitmapDecoder.java */
/* loaded from: classes.dex */
public class w implements com.bumptech.glide.load.h<InputStream, Bitmap> {
    private final n aEu;
    private final mi ayb;

    public w(n nVar, mi miVar) {
        this.aEu = nVar;
        this.ayb = miVar;
    }

    @Override // com.bumptech.glide.load.h
    public boolean a(@NonNull InputStream inputStream, @NonNull com.bumptech.glide.load.g gVar) {
        return this.aEu.k(inputStream);
    }

    @Override // com.bumptech.glide.load.h
    public com.bumptech.glide.load.engine.t<Bitmap> a(@NonNull InputStream inputStream, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) throws IOException {
        t tVar;
        boolean z;
        if (inputStream instanceof t) {
            tVar = (t) inputStream;
            z = false;
        } else {
            tVar = new t(inputStream, this.ayb);
            z = true;
        }
        rr n = rr.n(tVar);
        try {
            return this.aEu.a(new rv(n), i, i2, gVar, new a(tVar, n));
        } finally {
            n.release();
            if (z) {
                tVar.release();
            }
        }
    }

    /* compiled from: StreamBitmapDecoder.java */
    static class a implements n.a {
        private final rr aFB;
        private final t aya;

        a(t tVar, rr rrVar) {
            this.aya = tVar;
            this.aFB = rrVar;
        }

        @Override // com.bumptech.glide.load.resource.bitmap.n.a
        public void zj() {
            this.aya.zp();
        }

        @Override // com.bumptech.glide.load.resource.bitmap.n.a
        public void a(ml mlVar, Bitmap bitmap) throws IOException {
            IOException BD = this.aFB.BD();
            if (BD != null) {
                if (bitmap != null) {
                    mlVar.n(bitmap);
                    throw BD;
                }
                throw BD;
            }
        }
    }
}
