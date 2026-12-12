/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bud
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bud.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class bud implements buv {
    float a = 0.0f;
    float b = 0.0f;
    float c = 1.0f;
    float d = 1.0f;
    float e = 0.0f;
    boolean f = false;
    boolean g = false;

    void a() {
        System.out.printf("原点(%7.2f,%7.2f) 拡大(%7.2f,%7.2f) 回転(%5.1f度)\n", Float.valueOf(this.a), Float.valueOf(this.b), Float.valueOf(this.c), Float.valueOf(this.d), Float.valueOf(this.e));
    }

    void a(bud budVar) {
        this.a = budVar.a;
        this.b = budVar.b;
        this.c = budVar.c;
        this.d = budVar.d;
        this.e = budVar.e;
        this.f = budVar.f;
        this.g = budVar.g;
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.a = butVar.Wi();
        this.b = butVar.Wi();
        this.c = butVar.Wi();
        this.d = butVar.Wi();
        this.e = butVar.Wi();
        if (butVar.a() >= 10) {
            this.f = butVar.i();
            this.g = butVar.i();
        }
    }
}
