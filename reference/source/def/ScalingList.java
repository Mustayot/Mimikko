/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agk
 * 原始类名 : ScalingList
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.view.InputDeviceCompat;
import java.io.IOException;

/* compiled from: ScalingList.java */
/* loaded from: classes3.dex */
public class ScalingList {
    public int[] bnm;
    public boolean bnn;

    public void a(agr agrVar) throws IOException {
        if (this.bnn) {
            agrVar.l(0, "SPS: ");
            return;
        }
        int i = 8;
        for (int i2 = 0; i2 < this.bnm.length; i2++) {
            agrVar.l((this.bnm[i2] - i) + InputDeviceCompat.SOURCE_ANY, "SPS: ");
            i = this.bnm[i2];
        }
    }

    public static agk a(agp agpVar, int i) throws IOException {
        agk agkVar = new ScalingList();
        agkVar.bnm = new int[i];
        int i2 = 0;
        int i3 = 8;
        int i4 = 8;
        while (i2 < i) {
            if (i3 != 0) {
                i3 = ((agpVar.dd("deltaScale") + i4) + 256) % 256;
                agkVar.bnn = i2 == 0 && i3 == 0;
            }
            int[] iArr = agkVar.bnm;
            if (i3 != 0) {
                i4 = i3;
            }
            iArr[i2] = i4;
            i4 = agkVar.bnm[i2];
            i2++;
        }
        return agkVar;
    }

    public String toString() {
        return "ScalingList{scalingList=" + this.bnm + ", useDefaultScalingMatrixFlag=" + this.bnn + '}';
    }
}
