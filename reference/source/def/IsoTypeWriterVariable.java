/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sp
 * 原始类名 : IsoTypeWriterVariable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: IsoTypeWriterVariable.java */
/* loaded from: classes.dex */
public final class IsoTypeWriterVariable {
    public static void a(long j, ByteBuffer byteBuffer, int i) {
        if (i != 8) {
            switch (i) {
                case 1:
                    so.f(byteBuffer, (int) (j & 255));
                    return;
                case 2:
                    so.d(byteBuffer, (int) (j & 65535));
                    return;
                case 3:
                    so.c(byteBuffer, (int) (j & 16777215));
                    return;
                case 4:
                    so.b(byteBuffer, j);
                    return;
                default:
                    throw new RuntimeException("I don't know how to read " + i + " bytes");
            }
        }
        so.a(byteBuffer, j);
    }
}
