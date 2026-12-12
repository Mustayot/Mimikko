/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.buy
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/buy.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class buy implements buv {
    float a;
    float b;
    float c;
    bur d;

    public buy() {
    }

    public buy(bur burVar, float f, float f2, float f3) {
        this.d = burVar;
        this.a = f;
        this.b = f2;
        this.c = f3;
    }

    public float getDefaultValue() {
        return this.c;
    }

    public float getMaxValue() {
        return this.b;
    }

    public float getMinValue() {
        return this.a;
    }

    public bur getParamID() {
        return this.d;
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.a = butVar.Wi();
        this.b = butVar.Wi();
        this.c = butVar.Wi();
        this.d = (bur) butVar.aLO();
    }
}
