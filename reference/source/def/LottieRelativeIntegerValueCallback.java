/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dw
 * 原始类名 : LottieRelativeIntegerValueCallback
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: LottieRelativeIntegerValueCallback.java */
/* loaded from: classes3.dex */
public class LottieRelativeIntegerValueCallback extends LottieValueCallback<Integer> {
    @Override // def.dy
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public Integer a(dq<Integer> dqVar) {
        return Integer.valueOf(dm.lerp(dqVar.ed().intValue(), dqVar.ee().intValue(), dqVar.eg()) + e(dqVar).intValue());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Integer e(dq<Integer> dqVar) {
        if (this.value == 0) {
            throw new IllegalArgumentException("You must provide a static value in the constructor , call setValue, or override getValue.");
        }
        return (Integer) this.value;
    }
}
