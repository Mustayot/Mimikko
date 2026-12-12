/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvm
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvm.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class bvm {
    public void a(float[] fArr, int i, int i2) {
        for (int i3 = 0; i3 < i2; i3++) {
            for (int i4 = 0; i4 < i; i4++) {
                int i5 = ((i3 * i) + i4) * 2;
                System.out.printf("(% 7.3f , % 7.3f) , ", Float.valueOf(fArr[i5]), Float.valueOf(fArr[i5 + 1]));
            }
            System.out.printf("\n", new Object[0]);
        }
        System.out.printf("\n", new Object[0]);
    }
}
