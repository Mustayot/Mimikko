package com.bumptech.glide.load.resource.bitmap;

import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Build;
import android.support.annotation.Nullable;
import android.util.DisplayMetrics;
import android.util.Log;
import com.bumptech.glide.load.DecodeFormat;
import com.bumptech.glide.load.ImageHeaderParser;
import com.bumptech.glide.load.resource.bitmap.DownsampleStrategy;
import def.mi;
import def.ml;
import def.rt;
import def.rx;
import def.rz;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.Collections;
import java.util.EnumSet;
import java.util.HashSet;
import java.util.List;
import java.util.Queue;
import java.util.Set;

/* compiled from: Downsampler.java */
/* loaded from: classes.dex */
public final class n {
    static final String TAG = "Downsampler";
    public static final com.bumptech.glide.load.f<DecodeFormat> aFe = com.bumptech.glide.load.f.e("com.bumptech.glide.load.resource.bitmap.Downsampler.DecodeFormat", DecodeFormat.DEFAULT);

    @Deprecated
    public static final com.bumptech.glide.load.f<DownsampleStrategy> aFf = DownsampleStrategy.aFc;
    public static final com.bumptech.glide.load.f<Boolean> aFg = com.bumptech.glide.load.f.e("com.bumptech.glide.load.resource.bitmap.Downsampler.FixBitmapSize", false);
    public static final com.bumptech.glide.load.f<Boolean> aFh = com.bumptech.glide.load.f.aS("com.bumtpech.glide.load.resource.bitmap.Downsampler.AllowHardwareDecode");
    private static final String aFi = "image/vnd.wap.wbmp";
    private static final String aFj = "image/x-ico";
    private static final Set<String> aFk = Collections.unmodifiableSet(new HashSet(Arrays.asList(aFi, aFj)));
    private static final a aFl = new a() { // from class: com.bumptech.glide.load.resource.bitmap.n.1
        @Override // com.bumptech.glide.load.resource.bitmap.n.a
        public void a(ml mlVar, Bitmap bitmap) {
        }

        @Override // com.bumptech.glide.load.resource.bitmap.n.a
        public void zj() {
        }
    };
    private static final Set<ImageHeaderParser.ImageType> aFm = Collections.unmodifiableSet(EnumSet.of(ImageHeaderParser.ImageType.JPEG, ImageHeaderParser.ImageType.PNG_A, ImageHeaderParser.ImageType.PNG));
    private static final Queue<BitmapFactory.Options> aFn = rz.dd(0);
    private static final int axC = 10485760;
    private final DisplayMetrics aCq;
    private final r aFo = r.zl();
    private final ml auo;
    private final mi ayb;
    private final List<ImageHeaderParser> ays;

    /* compiled from: Downsampler.java */
    public interface a {
        void a(ml mlVar, Bitmap bitmap) throws IOException;

        void zj();
    }

    private static int i(double d) {
        return (int) (d + 0.5d);
    }

    public boolean g(ByteBuffer byteBuffer) {
        return true;
    }

    public boolean k(InputStream inputStream) {
        return true;
    }

    public n(List<ImageHeaderParser> list, DisplayMetrics displayMetrics, ml mlVar, mi miVar) {
        this.ays = list;
        this.aCq = (DisplayMetrics) rx.checkNotNull(displayMetrics);
        this.auo = (ml) rx.checkNotNull(mlVar);
        this.ayb = (mi) rx.checkNotNull(miVar);
    }

    public com.bumptech.glide.load.engine.t<Bitmap> a(InputStream inputStream, int i, int i2, com.bumptech.glide.load.g gVar) throws IOException {
        return a(inputStream, i, i2, gVar, aFl);
    }

    public com.bumptech.glide.load.engine.t<Bitmap> a(InputStream inputStream, int i, int i2, com.bumptech.glide.load.g gVar, a aVar) throws IOException {
        rx.b(inputStream.markSupported(), "You must provide an InputStream that supports mark()");
        byte[] bArr = (byte[]) this.ayb.b(65536, byte[].class);
        BitmapFactory.Options zi = zi();
        zi.inTempStorage = bArr;
        DecodeFormat decodeFormat = (DecodeFormat) gVar.a(aFe);
        try {
            return f.a(a(inputStream, zi, (DownsampleStrategy) gVar.a(DownsampleStrategy.aFc), decodeFormat, decodeFormat == DecodeFormat.PREFER_ARGB_8888_DISALLOW_HARDWARE ? false : gVar.a(aFh) != null && ((Boolean) gVar.a(aFh)).booleanValue(), i, i2, ((Boolean) gVar.a(aFg)).booleanValue(), aVar), this.auo);
        } finally {
            c(zi);
            this.ayb.put(bArr);
        }
    }

    private Bitmap a(InputStream inputStream, BitmapFactory.Options options, DownsampleStrategy downsampleStrategy, DecodeFormat decodeFormat, boolean z, int i, int i2, boolean z2, a aVar) throws IOException {
        int i3;
        int i4;
        n nVar;
        int round;
        int round2;
        int i5;
        long BE = rt.BE();
        int[] a2 = a(inputStream, options, aVar, this.auo);
        int i6 = a2[0];
        int i7 = a2[1];
        String str = options.outMimeType;
        boolean z3 = (i6 == -1 || i7 == -1) ? false : z;
        int b = com.bumptech.glide.load.c.b(this.ays, inputStream, this.ayb);
        int cI = x.cI(b);
        boolean cJ = x.cJ(b);
        if (i == Integer.MIN_VALUE) {
            i3 = i2;
            i4 = i6;
        } else {
            i3 = i2;
            i4 = i;
        }
        int i8 = i3 == Integer.MIN_VALUE ? i7 : i3;
        ImageHeaderParser.ImageType a3 = com.bumptech.glide.load.c.a(this.ays, inputStream, this.ayb);
        a(a3, inputStream, aVar, this.auo, downsampleStrategy, cI, i6, i7, i4, i8, options);
        a(inputStream, decodeFormat, z3, cJ, options, i4, i8);
        boolean z4 = Build.VERSION.SDK_INT >= 19;
        if (options.inSampleSize == 1 || z4) {
            nVar = this;
            if (nVar.a(a3)) {
                if (i6 < 0 || i7 < 0 || !z2 || !z4) {
                    float f = a(options) ? options.inTargetDensity / options.inDensity : 1.0f;
                    int i9 = options.inSampleSize;
                    float f2 = i9;
                    int ceil = (int) Math.ceil(i6 / f2);
                    int ceil2 = (int) Math.ceil(i7 / f2);
                    round = Math.round(ceil * f);
                    round2 = Math.round(ceil2 * f);
                    if (Log.isLoggable(TAG, 2)) {
                        Log.v(TAG, "Calculated target [" + round + "x" + round2 + "] for source [" + i6 + "x" + i7 + "], sampleSize: " + i9 + ", targetDensity: " + options.inTargetDensity + ", density: " + options.inDensity + ", density multiplier: " + f);
                    }
                } else {
                    round = i4;
                    round2 = i8;
                }
                if (round > 0 && round2 > 0) {
                    a(options, nVar.auo, round, round2);
                }
            }
        } else {
            nVar = this;
        }
        Bitmap b2 = b(inputStream, options, aVar, nVar.auo);
        aVar.a(nVar.auo, b2);
        if (Log.isLoggable(TAG, 2)) {
            i5 = b;
            a(i6, i7, str, options, b2, i, i2, BE);
        } else {
            i5 = b;
        }
        Bitmap bitmap = null;
        if (b2 != null) {
            b2.setDensity(nVar.aCq.densityDpi);
            bitmap = x.a(nVar.auo, b2, i5);
            if (!b2.equals(bitmap)) {
                nVar.auo.n(b2);
            }
        }
        return bitmap;
    }

    private static void a(ImageHeaderParser.ImageType imageType, InputStream inputStream, a aVar, ml mlVar, DownsampleStrategy downsampleStrategy, int i, int i2, int i3, int i4, int i5, BitmapFactory.Options options) throws IOException {
        float f;
        int min;
        int i6;
        int floor;
        int floor2;
        if (i2 <= 0 || i3 <= 0) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Unable to determine dimensions for: " + imageType + " with target [" + i4 + "x" + i5 + "]");
                return;
            }
            return;
        }
        if (i == 90 || i == 270) {
            f = downsampleStrategy.f(i3, i2, i4, i5);
        } else {
            f = downsampleStrategy.f(i2, i3, i4, i5);
        }
        if (f <= 0.0f) {
            throw new IllegalArgumentException("Cannot scale with factor: " + f + " from: " + downsampleStrategy + ", source: [" + i2 + "x" + i3 + "], target: [" + i4 + "x" + i5 + "]");
        }
        DownsampleStrategy.SampleSizeRounding g = downsampleStrategy.g(i2, i3, i4, i5);
        if (g == null) {
            throw new IllegalArgumentException("Cannot round with null rounding");
        }
        float f2 = i2;
        float f3 = i3;
        int i7 = i2 / i(f * f2);
        int i8 = i3 / i(f * f3);
        if (g == DownsampleStrategy.SampleSizeRounding.MEMORY) {
            min = Math.max(i7, i8);
        } else {
            min = Math.min(i7, i8);
        }
        if (Build.VERSION.SDK_INT > 23 || !aFk.contains(options.outMimeType)) {
            int max = Math.max(1, Integer.highestOneBit(min));
            i6 = (g != DownsampleStrategy.SampleSizeRounding.MEMORY || ((float) max) >= 1.0f / f) ? max : max << 1;
        } else {
            i6 = 1;
        }
        options.inSampleSize = i6;
        if (imageType == ImageHeaderParser.ImageType.JPEG) {
            float min2 = Math.min(i6, 8);
            floor = (int) Math.ceil(f2 / min2);
            floor2 = (int) Math.ceil(f3 / min2);
            int i9 = i6 / 8;
            if (i9 > 0) {
                floor /= i9;
                floor2 /= i9;
            }
        } else if (imageType == ImageHeaderParser.ImageType.PNG || imageType == ImageHeaderParser.ImageType.PNG_A) {
            float f4 = i6;
            floor = (int) Math.floor(f2 / f4);
            floor2 = (int) Math.floor(f3 / f4);
        } else if (imageType == ImageHeaderParser.ImageType.WEBP || imageType == ImageHeaderParser.ImageType.WEBP_A) {
            if (Build.VERSION.SDK_INT >= 24) {
                float f5 = i6;
                floor = Math.round(f2 / f5);
                floor2 = Math.round(f3 / f5);
            } else {
                float f6 = i6;
                floor = (int) Math.floor(f2 / f6);
                floor2 = (int) Math.floor(f3 / f6);
            }
        } else if (i2 % i6 != 0 || i3 % i6 != 0) {
            int[] a2 = a(inputStream, options, aVar, mlVar);
            floor = a2[0];
            floor2 = a2[1];
        } else {
            floor = i2 / i6;
            floor2 = i3 / i6;
        }
        double f7 = downsampleStrategy.f(floor, floor2, i4, i5);
        if (Build.VERSION.SDK_INT >= 19) {
            options.inTargetDensity = g(f7);
            options.inDensity = h(f7);
        }
        if (a(options)) {
            options.inScaled = true;
        } else {
            options.inTargetDensity = 0;
            options.inDensity = 0;
        }
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, "Calculate scaling, source: [" + i2 + "x" + i3 + "], target: [" + i4 + "x" + i5 + "], power of two scaled: [" + floor + "x" + floor2 + "], exact scale factor: " + f + ", power of 2 sample size: " + i6 + ", adjusted scale factor: " + f7 + ", target density: " + options.inTargetDensity + ", density: " + options.inDensity);
        }
    }

    private static int g(double d) {
        int h = h(d);
        double d2 = h;
        Double.isNaN(d2);
        int i = i(d2 * d);
        double d3 = i / h;
        Double.isNaN(d3);
        double d4 = i;
        Double.isNaN(d4);
        return i((d / d3) * d4);
    }

    private static int h(double d) {
        if (d > 1.0d) {
            d = 1.0d / d;
        }
        return (int) Math.round(d * 2.147483647E9d);
    }

    private boolean a(ImageHeaderParser.ImageType imageType) {
        if (Build.VERSION.SDK_INT >= 19) {
            return true;
        }
        return aFm.contains(imageType);
    }

    private void a(InputStream inputStream, DecodeFormat decodeFormat, boolean z, boolean z2, BitmapFactory.Options options, int i, int i2) {
        boolean z3;
        if (this.aFo.a(i, i2, options, decodeFormat, z, z2)) {
            return;
        }
        if (decodeFormat == DecodeFormat.PREFER_ARGB_8888 || decodeFormat == DecodeFormat.PREFER_ARGB_8888_DISALLOW_HARDWARE || Build.VERSION.SDK_INT == 16) {
            options.inPreferredConfig = Bitmap.Config.ARGB_8888;
            return;
        }
        try {
            z3 = com.bumptech.glide.load.c.a(this.ays, inputStream, this.ayb).hasAlpha();
        } catch (IOException e) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Cannot determine whether the image has alpha or not from header, format " + decodeFormat, e);
            }
            z3 = false;
        }
        options.inPreferredConfig = z3 ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565;
        if (options.inPreferredConfig == Bitmap.Config.RGB_565) {
            options.inDither = true;
        }
    }

    private static int[] a(InputStream inputStream, BitmapFactory.Options options, a aVar, ml mlVar) throws IOException {
        options.inJustDecodeBounds = true;
        b(inputStream, options, aVar, mlVar);
        options.inJustDecodeBounds = false;
        return new int[]{options.outWidth, options.outHeight};
    }

    /* JADX WARN: Code restructure failed: missing block: B:25:?, code lost:
    
        throw r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Bitmap b(InputStream inputStream, BitmapFactory.Options options, a aVar, ml mlVar) throws IOException {
        if (options.inJustDecodeBounds) {
            inputStream.mark(axC);
        } else {
            aVar.zj();
        }
        int i = options.outWidth;
        int i2 = options.outHeight;
        String str = options.outMimeType;
        x.zq().lock();
        try {
            try {
                Bitmap decodeStream = BitmapFactory.decodeStream(inputStream, null, options);
                x.zq().unlock();
                if (options.inJustDecodeBounds) {
                    inputStream.reset();
                }
                return decodeStream;
            } catch (IllegalArgumentException e) {
                IOException a2 = a(e, i, i2, str, options);
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "Failed to decode with inBitmap, trying again without Bitmap re-use", a2);
                }
                if (options.inBitmap != null) {
                    try {
                        inputStream.reset();
                        mlVar.n(options.inBitmap);
                        options.inBitmap = null;
                        Bitmap b = b(inputStream, options, aVar, mlVar);
                        x.zq().unlock();
                        return b;
                    } catch (IOException unused) {
                        throw a2;
                    }
                }
                throw a2;
            }
        } catch (Throwable th) {
            x.zq().unlock();
            throw th;
        }
    }

    private static boolean a(BitmapFactory.Options options) {
        return options.inTargetDensity > 0 && options.inDensity > 0 && options.inTargetDensity != options.inDensity;
    }

    private static void a(int i, int i2, String str, BitmapFactory.Options options, Bitmap bitmap, int i3, int i4, long j) {
        Log.v(TAG, "Decoded " + q(bitmap) + " from [" + i + "x" + i2 + "] " + str + " with inBitmap " + b(options) + " for [" + i3 + "x" + i4 + "], sample size: " + options.inSampleSize + ", density: " + options.inDensity + ", target density: " + options.inTargetDensity + ", thread: " + Thread.currentThread().getName() + ", duration: " + rt.ab(j));
    }

    private static String b(BitmapFactory.Options options) {
        return q(options.inBitmap);
    }

    @TargetApi(19)
    @Nullable
    private static String q(Bitmap bitmap) {
        String str;
        if (bitmap == null) {
            return null;
        }
        if (Build.VERSION.SDK_INT >= 19) {
            str = " (" + bitmap.getAllocationByteCount() + ")";
        } else {
            str = "";
        }
        return "[" + bitmap.getWidth() + "x" + bitmap.getHeight() + "] " + bitmap.getConfig() + str;
    }

    private static IOException a(IllegalArgumentException illegalArgumentException, int i, int i2, String str, BitmapFactory.Options options) {
        return new IOException("Exception decoding bitmap, outWidth: " + i + ", outHeight: " + i2 + ", outMimeType: " + str + ", inBitmap: " + b(options), illegalArgumentException);
    }

    @TargetApi(26)
    private static void a(BitmapFactory.Options options, ml mlVar, int i, int i2) {
        Bitmap.Config config;
        if (Build.VERSION.SDK_INT < 26) {
            config = null;
        } else if (options.inPreferredConfig == Bitmap.Config.HARDWARE) {
            return;
        } else {
            config = options.outConfig;
        }
        if (config == null) {
            config = options.inPreferredConfig;
        }
        options.inBitmap = mlVar.g(i, i2, config);
    }

    private static synchronized BitmapFactory.Options zi() {
        BitmapFactory.Options poll;
        synchronized (n.class) {
            synchronized (aFn) {
                poll = aFn.poll();
            }
            if (poll == null) {
                poll = new BitmapFactory.Options();
                d(poll);
            }
        }
        return poll;
    }

    private static void c(BitmapFactory.Options options) {
        d(options);
        synchronized (aFn) {
            aFn.offer(options);
        }
    }

    private static void d(BitmapFactory.Options options) {
        options.inTempStorage = null;
        options.inDither = false;
        options.inScaled = false;
        options.inSampleSize = 1;
        options.inPreferredConfig = null;
        options.inJustDecodeBounds = false;
        options.inDensity = 0;
        options.inTargetDensity = 0;
        options.outWidth = 0;
        options.outHeight = 0;
        options.outMimeType = null;
        options.inBitmap = null;
        options.inMutable = true;
    }
}
