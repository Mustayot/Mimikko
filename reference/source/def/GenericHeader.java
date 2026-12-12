/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aga
 * 原始类名 : GenericHeader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aga.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;
import java.util.UUID;

/* compiled from: GenericHeader.java */
/* loaded from: classes3.dex */
public class GenericHeader extends ProtectionSpecificHeader {
    public static UUID bmp = UUID.fromString("00000000-0000-0000-0000-000000000000");
    ByteBuffer aET;

    static {
        afu.blY.put(bmp, aga.class);
    }

    @Override // def.afu
    public UUID NP() {
        return bmp;
    }

    @Override // def.afu
    public void H(ByteBuffer byteBuffer) {
        this.aET = byteBuffer;
    }

    @Override // def.afu
    public ByteBuffer getData() {
        return this.aET;
    }
}
