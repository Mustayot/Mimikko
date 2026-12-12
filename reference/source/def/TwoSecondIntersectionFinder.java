/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abp
 * 原始类名 : TwoSecondIntersectionFinder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Arrays;

/* compiled from: TwoSecondIntersectionFinder.java */
/* loaded from: classes3.dex */
public class TwoSecondIntersectionFinder implements FragmentIntersectionFinder {
    private abb bbq;
    private int bbs;

    public abp(abb abbVar, int i) {
        this.bbs = 2;
        this.bbq = abbVar;
        this.bbs = i;
    }

    @Override // def.abk
    public long[] b(abf abfVar) {
        double d = 0.0d;
        for (abf abfVar2 : this.bbq.JX()) {
            double duration = abfVar2.getDuration() / abfVar2.Ka().CE();
            if (d < duration) {
                d = duration;
            }
        }
        double d2 = this.bbs;
        Double.isNaN(d2);
        int min = Math.min(((int) Math.ceil(d / d2)) - 1, abfVar.JY().size());
        if (min < 1) {
            min = 1;
        }
        long[] jArr = new long[min];
        Arrays.fill(jArr, -1L);
        int i = 0;
        jArr[0] = 1;
        long[] JZ = abfVar.JZ();
        int length = JZ.length;
        long j = 0;
        int i2 = 0;
        int i3 = 0;
        while (i2 < length) {
            long j2 = JZ[i2];
            int CE = ((int) ((j / abfVar.Ka().CE()) / this.bbs)) + 1;
            if (CE >= jArr.length) {
                break;
            }
            i3++;
            jArr[CE] = i3;
            j += j2;
            i2++;
            JZ = JZ;
            i = 0;
        }
        long j3 = i3 + 1;
        for (int length2 = jArr.length - 1; length2 >= 0; length2--) {
            if (jArr[length2] == -1) {
                jArr[length2] = j3;
            }
            j3 = jArr[length2];
        }
        long[] jArr2 = new long[i];
        int length3 = jArr.length;
        while (i < length3) {
            long j4 = jArr[i];
            if (jArr2.length == 0 || jArr2[jArr2.length - 1] != j4) {
                jArr2 = Arrays.copyOf(jArr2, jArr2.length + 1);
                jArr2[jArr2.length - 1] = j4;
            }
            i++;
        }
        return jArr2;
    }
}
