package com.bumptech.glide.load.resource.bitmap;

import android.annotation.TargetApi;
import android.content.res.AssetFileDescriptor;
import android.graphics.Bitmap;
import android.media.MediaMetadataRetriever;
import android.os.Build;
import android.os.ParcelFileDescriptor;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import com.bumptech.glide.load.f;
import def.ml;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.security.MessageDigest;

/* compiled from: VideoDecoder.java */
/* loaded from: classes.dex */
public class aa<T> implements com.bumptech.glide.load.h<T, Bitmap> {
    private static final String TAG = "VideoDecoder";
    public static final long aFJ = -1;

    @VisibleForTesting
    static final int aFK = 2;
    public static final com.bumptech.glide.load.f<Long> aFL = com.bumptech.glide.load.f.a("com.bumptech.glide.load.resource.bitmap.VideoBitmapDecode.TargetFrame", -1L, new f.a<Long>() { // from class: com.bumptech.glide.load.resource.bitmap.aa.1
        private final ByteBuffer aFQ = ByteBuffer.allocate(8);

        @Override // com.bumptech.glide.load.f.a
        public void a(@NonNull byte[] bArr, @NonNull Long l, @NonNull MessageDigest messageDigest) {
            messageDigest.update(bArr);
            synchronized (this.aFQ) {
                this.aFQ.position(0);
                messageDigest.update(this.aFQ.putLong(l.longValue()).array());
            }
        }
    });
    public static final com.bumptech.glide.load.f<Integer> aFM = com.bumptech.glide.load.f.a("com.bumptech.glide.load.resource.bitmap.VideoBitmapDecode.FrameOption", 2, new f.a<Integer>() { // from class: com.bumptech.glide.load.resource.bitmap.aa.2
        private final ByteBuffer aFQ = ByteBuffer.allocate(4);

        @Override // com.bumptech.glide.load.f.a
        public void a(@NonNull byte[] bArr, @NonNull Integer num, @NonNull MessageDigest messageDigest) {
            if (num == null) {
                return;
            }
            messageDigest.update(bArr);
            synchronized (this.aFQ) {
                this.aFQ.position(0);
                messageDigest.update(this.aFQ.putInt(num.intValue()).array());
            }
        }
    });
    private static final b aFN = new b();
    private final c<T> aFO;
    private final b aFP;
    private final ml auo;

    /* compiled from: VideoDecoder.java */
    @VisibleForTesting
    interface c<T> {
        void a(MediaMetadataRetriever mediaMetadataRetriever, T t);
    }

    @Override // com.bumptech.glide.load.h
    public boolean a(@NonNull T t, @NonNull com.bumptech.glide.load.g gVar) {
        return true;
    }

    public static com.bumptech.glide.load.h<AssetFileDescriptor, Bitmap> b(ml mlVar) {
        return new aa(mlVar, new a());
    }

    public static com.bumptech.glide.load.h<ParcelFileDescriptor, Bitmap> c(ml mlVar) {
        return new aa(mlVar, new d());
    }

    aa(ml mlVar, c<T> cVar) {
        this(mlVar, cVar, aFN);
    }

    @VisibleForTesting
    aa(ml mlVar, c<T> cVar, b bVar) {
        this.auo = mlVar;
        this.aFO = cVar;
        this.aFP = bVar;
    }

    @Override // com.bumptech.glide.load.h
    public com.bumptech.glide.load.engine.t<Bitmap> a(@NonNull T t, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) throws IOException {
        long longValue = ((Long) gVar.a(aFL)).longValue();
        if (longValue < 0 && longValue != -1) {
            throw new IllegalArgumentException("Requested frame must be non-negative, or DEFAULT_FRAME, given: " + longValue);
        }
        Integer num = (Integer) gVar.a(aFM);
        if (num == null) {
            num = 2;
        }
        DownsampleStrategy downsampleStrategy = (DownsampleStrategy) gVar.a(DownsampleStrategy.aFc);
        if (downsampleStrategy == null) {
            downsampleStrategy = DownsampleStrategy.aFb;
        }
        DownsampleStrategy downsampleStrategy2 = downsampleStrategy;
        MediaMetadataRetriever zr = this.aFP.zr();
        try {
            try {
                this.aFO.a(zr, t);
                Bitmap a2 = a(zr, longValue, num.intValue(), i, i2, downsampleStrategy2);
                zr.release();
                return f.a(a2, this.auo);
            } catch (RuntimeException e) {
                throw new IOException(e);
            }
        } catch (Throwable th) {
            zr.release();
            throw th;
        }
    }

    @Nullable
    private static Bitmap a(MediaMetadataRetriever mediaMetadataRetriever, long j, int i, int i2, int i3, DownsampleStrategy downsampleStrategy) {
        Bitmap b2 = (Build.VERSION.SDK_INT < 27 || i2 == Integer.MIN_VALUE || i3 == Integer.MIN_VALUE || downsampleStrategy == DownsampleStrategy.aFa) ? null : b(mediaMetadataRetriever, j, i, i2, i3, downsampleStrategy);
        return b2 == null ? a(mediaMetadataRetriever, j, i) : b2;
    }

    @TargetApi(27)
    private static Bitmap b(MediaMetadataRetriever mediaMetadataRetriever, long j, int i, int i2, int i3, DownsampleStrategy downsampleStrategy) {
        try {
            int parseInt = Integer.parseInt(mediaMetadataRetriever.extractMetadata(18));
            int parseInt2 = Integer.parseInt(mediaMetadataRetriever.extractMetadata(19));
            int parseInt3 = Integer.parseInt(mediaMetadataRetriever.extractMetadata(24));
            if (parseInt3 == 90 || parseInt3 == 270) {
                parseInt2 = parseInt;
                parseInt = parseInt2;
            }
            float f = downsampleStrategy.f(parseInt, parseInt2, i2, i3);
            return mediaMetadataRetriever.getScaledFrameAtTime(j, i, Math.round(parseInt * f), Math.round(f * parseInt2));
        } catch (Throwable th) {
            if (!Log.isLoggable(TAG, 3)) {
                return null;
            }
            Log.d(TAG, "Exception trying to decode frame on oreo+", th);
            return null;
        }
    }

    private static Bitmap a(MediaMetadataRetriever mediaMetadataRetriever, long j, int i) {
        return mediaMetadataRetriever.getFrameAtTime(j, i);
    }

    /* compiled from: VideoDecoder.java */
    @VisibleForTesting
    static class b {
        b() {
        }

        public MediaMetadataRetriever zr() {
            return new MediaMetadataRetriever();
        }
    }

    /* compiled from: VideoDecoder.java */
    private static final class a implements c<AssetFileDescriptor> {
        private a() {
        }

        @Override // com.bumptech.glide.load.resource.bitmap.aa.c
        public void a(MediaMetadataRetriever mediaMetadataRetriever, AssetFileDescriptor assetFileDescriptor) {
            mediaMetadataRetriever.setDataSource(assetFileDescriptor.getFileDescriptor(), assetFileDescriptor.getStartOffset(), assetFileDescriptor.getLength());
        }
    }

    /* compiled from: VideoDecoder.java */
    static final class d implements c<ParcelFileDescriptor> {
        d() {
        }

        @Override // com.bumptech.glide.load.resource.bitmap.aa.c
        public void a(MediaMetadataRetriever mediaMetadataRetriever, ParcelFileDescriptor parcelFileDescriptor) {
            mediaMetadataRetriever.setDataSource(parcelFileDescriptor.getFileDescriptor());
        }
    }
}
