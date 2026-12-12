package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import com.bumptech.glide.load.EncodeStrategy;
import def.lq;
import def.mi;
import def.rt;
import def.rz;
import def.sc;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/* compiled from: BitmapEncoder.java */
/* loaded from: classes.dex */
public class e implements com.bumptech.glide.load.i<Bitmap> {
    private static final String TAG = "BitmapEncoder";
    public static final com.bumptech.glide.load.f<Integer> aEs = com.bumptech.glide.load.f.e("com.bumptech.glide.load.resource.bitmap.BitmapEncoder.CompressionQuality", 90);
    public static final com.bumptech.glide.load.f<Bitmap.CompressFormat> aEt = com.bumptech.glide.load.f.aS("com.bumptech.glide.load.resource.bitmap.BitmapEncoder.CompressionFormat");

    @Nullable
    private final mi aut;

    public e(@NonNull mi miVar) {
        this.aut = miVar;
    }

    @Deprecated
    public e() {
        this.aut = null;
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x0068, code lost:
    
        if (r5 != null) goto L46;
     */
    @Override // com.bumptech.glide.load.a
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean a(@NonNull com.bumptech.glide.load.engine.t<Bitmap> tVar, @NonNull File file, @NonNull com.bumptech.glide.load.g gVar) {
        FileOutputStream fileOutputStream;
        Bitmap bitmap = tVar.get();
        Bitmap.CompressFormat a = a(bitmap, gVar);
        sc.a("encode: [%dx%d] %s", Integer.valueOf(bitmap.getWidth()), Integer.valueOf(bitmap.getHeight()), a);
        try {
            long BE = rt.BE();
            int intValue = ((Integer) gVar.a(aEs)).intValue();
            boolean z = false;
            OutputStream outputStream = null;
            try {
                try {
                    fileOutputStream = new FileOutputStream(file);
                } catch (IOException e) {
                    e = e;
                }
            } catch (Throwable th) {
                th = th;
            }
            try {
                outputStream = this.aut != null ? new lq(fileOutputStream, this.aut) : fileOutputStream;
                bitmap.compress(a, intValue, outputStream);
                outputStream.close();
                z = true;
            } catch (IOException e2) {
                e = e2;
                outputStream = fileOutputStream;
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "Failed to encode Bitmap", e);
                }
            } catch (Throwable th2) {
                th = th2;
                outputStream = fileOutputStream;
                if (outputStream != null) {
                    try {
                        outputStream.close();
                    } catch (IOException unused) {
                    }
                }
                throw th;
            }
            try {
                outputStream.close();
            } catch (IOException unused2) {
            }
            if (Log.isLoggable(TAG, 2)) {
                Log.v(TAG, "Compressed with type: " + a + " of size " + rz.z(bitmap) + " in " + rt.ab(BE) + ", options format: " + gVar.a(aEt) + ", hasAlpha: " + bitmap.hasAlpha());
            }
            return z;
        } finally {
            sc.endSection();
        }
    }

    private Bitmap.CompressFormat a(Bitmap bitmap, com.bumptech.glide.load.g gVar) {
        Bitmap.CompressFormat compressFormat = (Bitmap.CompressFormat) gVar.a(aEt);
        if (compressFormat != null) {
            return compressFormat;
        }
        if (bitmap.hasAlpha()) {
            return Bitmap.CompressFormat.PNG;
        }
        return Bitmap.CompressFormat.JPEG;
    }

    @Override // com.bumptech.glide.load.i
    @NonNull
    public EncodeStrategy b(@NonNull com.bumptech.glide.load.g gVar) {
        return EncodeStrategy.TRANSFORMED;
    }
}
