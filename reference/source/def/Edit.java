/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aba
 * 原始类名 : Edit
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aba.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Edit.java */
/* loaded from: classes3.dex */
public class Edit {
    private long aKL;
    private double aKM;
    private long baJ;
    private double baK;

    public aba(long j, long j2, double d, double d2) {
        this.baJ = j2;
        this.baK = d2;
        this.aKL = j;
        this.aKM = d;
    }

    public long JV() {
        return this.baJ;
    }

    public double JW() {
        return this.baK;
    }

    public long Ck() {
        return this.aKL;
    }

    public double Cl() {
        return this.aKM;
    }
}
