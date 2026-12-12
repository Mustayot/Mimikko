/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sn
 * 原始类名 : IsoTypeReaderVariable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: IsoTypeReaderVariable.java */
/* loaded from: classes.dex */
public final class IsoTypeReaderVariable {
    public static long b(ByteBuffer byteBuffer, int i) {
        if (i != 8) {
            switch (i) {
                case 1:
                    return sm.r(byteBuffer);
                case 2:
                    return sm.p(byteBuffer);
                case 3:
                    return sm.o(byteBuffer);
                case 4:
                    return sm.n(byteBuffer);
                default:
                    throw new RuntimeException("I don't know how to read " + i + " bytes");
            }
        }
        return sm.t(byteBuffer);
    }
}
