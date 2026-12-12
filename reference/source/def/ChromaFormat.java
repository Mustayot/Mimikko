/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agh
 * 原始类名 : ChromaFormat
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: ChromaFormat.java */
/* loaded from: classes3.dex */
public class ChromaFormat {
    private int bmB;
    private int bmC;
    private int id;
    public static agh bmx = new ChromaFormat(0, 0, 0);
    public static agh bmy = new ChromaFormat(1, 2, 2);
    public static agh bmz = new ChromaFormat(2, 2, 1);
    public static agh bmA = new ChromaFormat(3, 1, 1);

    public agh(int i, int i2, int i3) {
        this.id = i;
        this.bmB = i2;
        this.bmC = i3;
    }

    public static agh hj(int i) {
        if (i == bmx.id) {
            return bmx;
        }
        if (i == bmy.id) {
            return bmy;
        }
        if (i == bmz.id) {
            return bmz;
        }
        if (i == bmA.id) {
            return bmA;
        }
        return null;
    }

    public int getId() {
        return this.id;
    }

    public int Oi() {
        return this.bmB;
    }

    public int Oj() {
        return this.bmC;
    }

    public String toString() {
        return "ChromaFormat{\nid=" + this.id + ",\n subWidth=" + this.bmB + ",\n subHeight=" + this.bmC + '}';
    }
}
