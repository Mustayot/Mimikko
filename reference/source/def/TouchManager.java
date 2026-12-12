/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aul
 * 原始类名 : TouchManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aul.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: TouchManager.java */
/* loaded from: classes3.dex */
public class TouchManager {
    static boolean bQh = true;
    private float bQi = 0.0f;
    private float bQj = 0.0f;
    private float bQk = 0.0f;
    private float bQl = 0.0f;
    private float bQm = 0.0f;
    private float bQn = 0.0f;
    private float bQo = -1.0f;
    private float bQp;
    private float bQq;
    private boolean bQr;
    private boolean bQs;
    private float scale;
    private float startX;
    private float startY;

    public void g(float f, float f2, float f3, float f4) {
        float distance = distance(f, f2, f3, f4);
        float f5 = (this.bQk + this.bQm) * 0.5f;
        float f6 = ((-this.bQl) - this.bQn) * 0.5f;
        this.bQi = f5;
        this.bQj = f6;
        this.startX = f5;
        this.startY = f6;
        this.bQo = distance;
        this.bQs = true;
        this.bQr = false;
    }

    public void z(float f, float f2) {
        this.bQi = f;
        float f3 = -f2;
        this.bQj = f3;
        this.startX = f;
        this.startY = f3;
        this.bQo = -1.0f;
        this.bQs = true;
        this.bQr = true;
    }

    public void A(float f, float f2) {
        this.bQi = f;
        this.bQj = -f2;
        this.bQo = -1.0f;
        this.bQr = true;
    }

    public void h(float f, float f2, float f3, float f4) {
        float distance = distance(f, f2, f3, f4);
        float f5 = (f + f3) * 0.5f;
        float f6 = -f2;
        float f7 = -f4;
        float f8 = (f6 + f7) * 0.5f;
        if (this.bQo > 0.0f) {
            this.scale = (float) Math.pow(distance / this.bQo, 0.75d);
            this.bQp = B(f - this.bQk, f3 - this.bQm);
            this.bQq = B(f6 - this.bQl, f7 - this.bQn);
        } else {
            this.scale = 1.0f;
            this.bQp = 0.0f;
            this.bQq = 0.0f;
        }
        this.bQi = f5;
        this.bQj = f8;
        this.bQk = f;
        this.bQl = f6;
        this.bQm = f3;
        this.bQn = f7;
        this.bQo = distance;
        this.bQr = false;
    }

    public float getCenterX() {
        return this.bQi;
    }

    public float getCenterY() {
        return this.bQj;
    }

    public float YT() {
        return this.bQp;
    }

    public float YU() {
        return this.bQq;
    }

    public float YV() {
        return this.startX;
    }

    public float YW() {
        return this.startY;
    }

    public float getScale() {
        return this.scale;
    }

    public float getX() {
        return this.bQi;
    }

    public float getY() {
        return this.bQj;
    }

    public float YX() {
        return this.bQk;
    }

    public float YY() {
        return this.bQl;
    }

    public float YZ() {
        return this.bQm;
    }

    public float Za() {
        return this.bQn;
    }

    private float distance(float f, float f2, float f3, float f4) {
        float f5 = f - f3;
        float f6 = f2 - f4;
        return (float) Math.sqrt((f5 * f5) + (f6 * f6));
    }

    private float B(float f, float f2) {
        if ((f > 0.0f) != (f2 > 0.0f)) {
            return 0.0f;
        }
        float f3 = f > 0.0f ? 1.0f : -1.0f;
        float abs = Math.abs(f);
        float abs2 = Math.abs(f2);
        if (abs >= abs2) {
            abs = abs2;
        }
        return f3 * abs;
    }

    public float Zb() {
        return distance(this.startX, this.startY, this.bQi, this.bQj);
    }

    public boolean Zc() {
        return this.bQr;
    }

    public boolean Zd() {
        return this.bQs;
    }

    public void Ze() {
        this.bQs = false;
    }
}
