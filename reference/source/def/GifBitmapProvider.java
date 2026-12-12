/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ph
 * 原始类名 : GifBitmapProvider
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ph.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.GifDecoder;

/* compiled from: GifBitmapProvider.java */
/* loaded from: classes.dex */
public final class GifBitmapProvider implements GifDecoder.a {
    private final ml auo;

    @Nullable
    private final mi aut;

    public ph(ml mlVar) {
        this(mlVar, null);
    }

    public ph(ml mlVar, @Nullable mi miVar) {
        this.auo = mlVar;
        this.aut = miVar;
    }

    @Override // def.li.a
    @NonNull
    public Bitmap a(int i, int i2, @NonNull Bitmap.Config config) {
        return this.auo.g(i, i2, config);
    }

    @Override // def.li.a
    public void m(@NonNull Bitmap bitmap) {
        this.auo.n(bitmap);
    }

    @Override // def.li.a
    @NonNull
    public byte[] cp(int i) {
        if (this.aut == null) {
            return new byte[i];
        }
        return (byte[]) this.aut.b(i, byte[].class);
    }

    @Override // def.li.a
    public void q(@NonNull byte[] bArr) {
        if (this.aut == null) {
            return;
        }
        this.aut.put(bArr);
    }

    @Override // def.li.a
    @NonNull
    public int[] cq(int i) {
        if (this.aut == null) {
            return new int[i];
        }
        return (int[]) this.aut.b(i, int[].class);
    }

    @Override // def.li.a
    public void g(@NonNull int[] iArr) {
        if (this.aut == null) {
            return;
        }
        this.aut.put(iArr);
    }
}
