/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ox
 * 原始类名 : BytesResource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ox.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;

/* compiled from: BytesResource.java */
/* loaded from: classes.dex */
public class BytesResource implements com.bumptech.glide.load.engine.t<byte[]> {
    private final byte[] aFR;

    @Override // com.bumptech.glide.load.engine.t
    public void recycle() {
    }

    public ox(byte[] bArr) {
        this.aFR = (byte[]) rx.checkNotNull(bArr);
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    public Class<byte[]> xV() {
        return byte[].class;
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    /* renamed from: zt, reason: merged with bridge method [inline-methods] */
    public byte[] get() {
        return this.aFR;
    }

    @Override // com.bumptech.glide.load.engine.t
    public int getSize() {
        return this.aFR.length;
    }
}
