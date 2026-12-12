/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avg
 * 原始类名 : DefDskGuideItem
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DefDskGuideItem.java */
/* loaded from: classes3.dex */
public class DefDskGuideItem {
    private int bUd;
    private int bUe;
    private int bUf;
    private int bUg;

    public avg(int i, int i2) {
        this.bUd = i;
        this.bUe = i2;
        this.bUf = 0;
        this.bUg = 0;
    }

    public avg(int i, int i2, int i3, int i4) {
        this.bUd = i;
        this.bUe = i2;
        this.bUf = i3;
        this.bUg = i4;
    }

    public int aav() {
        return this.bUd;
    }

    public void jP(int i) {
        this.bUd = i;
    }

    public int aaw() {
        return this.bUe;
    }

    public void jQ(int i) {
        this.bUe = i;
    }

    public int aax() {
        return this.bUf;
    }

    public void jR(int i) {
        this.bUf = i;
    }

    public int aay() {
        return this.bUg;
    }

    public void jS(int i) {
        this.bUg = i;
    }
}
