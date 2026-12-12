/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.li
 * 原始类名 : GifDecoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/li.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.io.InputStream;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.nio.ByteBuffer;

/* compiled from: GifDecoder.java */
/* loaded from: classes3.dex */
public interface GifDecoder {
    public static final int STATUS_OK = 0;
    public static final int awc = 1;
    public static final int awd = 2;
    public static final int awe = 3;
    public static final int awf = 0;

    /* compiled from: GifDecoder.java */
    public interface R {
        @NonNull
        Bitmap a(int i, int i2, @NonNull Bitmap.Config config);

        @NonNull
        byte[] cp(int i);

        @NonNull
        int[] cq(int i);

        void g(@NonNull int[] iArr);

        void m(@NonNull Bitmap bitmap);

        void q(@NonNull byte[] bArr);
    }

    /* compiled from: GifDecoder.java */
    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface ArchTaskExecutor {
    }

    int a(@Nullable InputStream inputStream, int i);

    void a(@NonNull Bitmap.Config config);

    void a(@NonNull lk lkVar, @NonNull ByteBuffer byteBuffer);

    void a(@NonNull lk lkVar, @NonNull ByteBuffer byteBuffer, int i);

    void a(@NonNull lk lkVar, @NonNull byte[] bArr);

    void advance();

    void clear();

    int co(int i);

    @NonNull
    ByteBuffer getData();

    int getFrameCount();

    int getHeight();

    int getStatus();

    int getWidth();

    int read(@Nullable byte[] bArr);

    @Deprecated
    int wA();

    int wB();

    int wC();

    int wD();

    @Nullable
    Bitmap wE();

    int wx();

    int wy();

    void wz();
}
