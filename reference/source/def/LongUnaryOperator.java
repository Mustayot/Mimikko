/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.jn
 * 原始类名 : LongUnaryOperator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/jn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: LongUnaryOperator.java */
@it
/* loaded from: classes3.dex */
public interface LongUnaryOperator {
    long applyAsLong(long j);

    /* compiled from: LongUnaryOperator.java */
    public static class R {
        private a() {
        }

        public static jn vm() {
            return new LongUnaryOperator() { // from class: def.jn.a.1
                @Override // def.jn
                public long applyAsLong(long j) {
                    return j;
                }
            };
        }
    }
}
