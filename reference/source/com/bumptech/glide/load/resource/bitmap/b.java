package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.support.annotation.NonNull;
import com.bumptech.glide.load.EncodeStrategy;
import def.ml;
import java.io.File;

/* compiled from: BitmapDrawableEncoder.java */
/* loaded from: classes.dex */
public class b implements com.bumptech.glide.load.i<BitmapDrawable> {
    private final ml auo;
    private final com.bumptech.glide.load.i<Bitmap> azx;

    public b(ml mlVar, com.bumptech.glide.load.i<Bitmap> iVar) {
        this.auo = mlVar;
        this.azx = iVar;
    }

    @Override // com.bumptech.glide.load.a
    public boolean a(@NonNull com.bumptech.glide.load.engine.t<BitmapDrawable> tVar, @NonNull File file, @NonNull com.bumptech.glide.load.g gVar) {
        return this.azx.a(new f(tVar.get().getBitmap(), this.auo), file, gVar);
    }

    @Override // com.bumptech.glide.load.i
    @NonNull
    public EncodeStrategy b(@NonNull com.bumptech.glide.load.g gVar) {
        return this.azx.b(gVar);
    }
}
