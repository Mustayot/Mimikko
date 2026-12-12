/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agl
 * 原始类名 : ScalingMatrix
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Arrays;

/* compiled from: ScalingMatrix.java */
/* loaded from: classes3.dex */
public class ScalingMatrix {
    public agk[] bno;
    public agk[] bnp;

    public String toString() {
        StringBuilder sb = new StringBuilder("ScalingMatrix{ScalingList4x4=");
        sb.append(this.bno == null ? null : Arrays.asList(this.bno));
        sb.append("\n");
        sb.append(", ScalingList8x8=");
        sb.append(this.bnp != null ? Arrays.asList(this.bnp) : null);
        sb.append("\n");
        sb.append('}');
        return sb.toString();
    }
}
