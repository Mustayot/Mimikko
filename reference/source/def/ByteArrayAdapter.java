/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mn
 * 原始类名 : ByteArrayAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: ByteArrayAdapter.java */
/* loaded from: classes.dex */
public final class ByteArrayAdapter implements ArrayAdapterInterface<byte[]> {
    private static final String TAG = "ByteArrayPool";

    @Override // def.mh
    public String getTag() {
        return TAG;
    }

    @Override // def.mh
    public int xY() {
        return 1;
    }

    @Override // def.mh
    /* renamed from: s, reason: merged with bridge method [inline-methods] */
    public int J(byte[] bArr) {
        return bArr.length;
    }

    @Override // def.mh
    /* renamed from: cv, reason: merged with bridge method [inline-methods] */
    public byte[] bY(int i) {
        return new byte[i];
    }
}
