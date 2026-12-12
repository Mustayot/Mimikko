/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pg
 * 原始类名 : ByteBufferGifDecoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import com.bumptech.glide.load.DecodeFormat;
import com.bumptech.glide.load.ImageHeaderParser;
import def.GifDecoder;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.List;
import java.util.Queue;

/* compiled from: ByteBufferGifDecoder.java */
/* loaded from: classes.dex */
public class ByteBufferGifDecoder implements com.bumptech.glide.load.h<ByteBuffer, pi> {
    private static final String TAG = "BufferGifDecoder";
    private static final a aFY = new R();
    private static final b aFZ = new ArchTaskExecutor();
    private final b aGa;
    private final a aGb;
    private final ph aGc;
    private final List<ImageHeaderParser> ays;
    private final Context context;

    public pg(Context context) {
        this(context, com.bumptech.glide.d.aZ(context).vO().vS(), com.bumptech.glide.d.aZ(context).vH(), com.bumptech.glide.d.aZ(context).vI());
    }

    public pg(Context context, List<ImageHeaderParser> list, ml mlVar, mi miVar) {
        this(context, list, mlVar, miVar, aFZ, aFY);
    }

    @VisibleForTesting
    pg(Context context, List<ImageHeaderParser> list, ml mlVar, mi miVar, b bVar, a aVar) {
        this.context = context.getApplicationContext();
        this.ays = list;
        this.aGb = aVar;
        this.aGc = new GifBitmapProvider(mlVar, miVar);
        this.aGa = bVar;
    }

    @Override // com.bumptech.glide.load.h
    public boolean a(@NonNull ByteBuffer byteBuffer, @NonNull com.bumptech.glide.load.g gVar) throws IOException {
        return !((Boolean) gVar.a(po.aGC)).booleanValue() && com.bumptech.glide.load.c.a(this.ays, byteBuffer) == ImageHeaderParser.ImageType.GIF;
    }

    @Override // com.bumptech.glide.load.h
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public pk a(@NonNull ByteBuffer byteBuffer, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        ll i3 = this.aGa.i(byteBuffer);
        try {
            return a(byteBuffer, i, i2, i3, gVar);
        } finally {
            this.aGa.a(i3);
        }
    }

    @Nullable
    private pk a(ByteBuffer byteBuffer, int i, int i2, ll llVar, com.bumptech.glide.load.g gVar) {
        long BE = rt.BE();
        try {
            lk wG = llVar.wG();
            if (wG.wF() > 0 && wG.getStatus() == 0) {
                Bitmap.Config config = gVar.a(po.aFe) == DecodeFormat.PREFER_RGB_565 ? Bitmap.Config.RGB_565 : Bitmap.Config.ARGB_8888;
                li a2 = this.aGb.a(this.aGc, wG, byteBuffer, a(wG, i, i2));
                a2.a(config);
                a2.advance();
                Bitmap wE = a2.wE();
                if (wE == null) {
                    if (Log.isLoggable(TAG, 2)) {
                        Log.v(TAG, "Decoded GIF from stream in " + rt.ab(BE));
                    }
                    return null;
                }
                pk pkVar = new GifDrawableResource(new GifDrawable(this.context, a2, ov.zc(), i, i2, wE));
                if (Log.isLoggable(TAG, 2)) {
                    Log.v(TAG, "Decoded GIF from stream in " + rt.ab(BE));
                }
                return pkVar;
            }
            if (Log.isLoggable(TAG, 2)) {
                Log.v(TAG, "Decoded GIF from stream in " + rt.ab(BE));
            }
            return null;
        } catch (Throwable th) {
            if (Log.isLoggable(TAG, 2)) {
                Log.v(TAG, "Decoded GIF from stream in " + rt.ab(BE));
            }
            throw th;
        }
    }

    private static int a(lk lkVar, int i, int i2) {
        int min = Math.min(lkVar.getHeight() / i2, lkVar.getWidth() / i);
        int max = Math.max(1, min == 0 ? 0 : Integer.highestOneBit(min));
        if (Log.isLoggable(TAG, 2) && max > 1) {
            Log.v(TAG, "Downsampling GIF, sampleSize: " + max + ", target dimens: [" + i + "x" + i2 + "], actual dimens: [" + lkVar.getWidth() + "x" + lkVar.getHeight() + "]");
        }
        return max;
    }

    /* compiled from: ByteBufferGifDecoder.java */
    @VisibleForTesting
    static class R {
        a() {
        }

        li a(li.a aVar, lk lkVar, ByteBuffer byteBuffer, int i) {
            return new StandardGifDecoder(aVar, lkVar, byteBuffer, i);
        }
    }

    /* compiled from: ByteBufferGifDecoder.java */
    @VisibleForTesting
    static class ArchTaskExecutor {
        private final Queue<ll> aBN = rz.dd(0);

        b() {
        }

        synchronized ll i(ByteBuffer byteBuffer) {
            ll poll;
            poll = this.aBN.poll();
            if (poll == null) {
                poll = new GifHeaderParser();
            }
            return poll.e(byteBuffer);
        }

        synchronized void a(ll llVar) {
            llVar.clear();
            this.aBN.offer(llVar);
        }
    }
}
