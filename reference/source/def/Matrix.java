/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahe
 * 原始类名 : Matrix
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahe.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: Matrix.java */
/* loaded from: classes3.dex */
public class Matrix {
    public static final ahe boY = new Matrix(1.0d, 0.0d, 0.0d, 1.0d, 0.0d, 0.0d, 1.0d, 0.0d, 0.0d);
    public static final ahe boZ = new Matrix(0.0d, 1.0d, -1.0d, 0.0d, 0.0d, 0.0d, 1.0d, 0.0d, 0.0d);
    public static final ahe bpa = new Matrix(-1.0d, 0.0d, 0.0d, -1.0d, 0.0d, 0.0d, 1.0d, 0.0d, 0.0d);
    public static final ahe bpb = new Matrix(0.0d, -1.0d, 1.0d, 0.0d, 0.0d, 0.0d, 1.0d, 0.0d, 0.0d);
    double a;
    double b;
    double boV;
    double boW;
    double boX;
    double c;
    double d;
    double oM;
    double w;

    public ahe(double d, double d2, double d3, double d4, double d5, double d6, double d7, double d8, double d9) {
        this.oM = d5;
        this.boV = d6;
        this.w = d7;
        this.a = d;
        this.b = d2;
        this.c = d3;
        this.d = d4;
        this.boW = d8;
        this.boX = d9;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        ahe aheVar = (ahe) obj;
        return Double.compare(aheVar.a, this.a) == 0 && Double.compare(aheVar.b, this.b) == 0 && Double.compare(aheVar.c, this.c) == 0 && Double.compare(aheVar.d, this.d) == 0 && Double.compare(aheVar.boW, this.boW) == 0 && Double.compare(aheVar.boX, this.boX) == 0 && Double.compare(aheVar.oM, this.oM) == 0 && Double.compare(aheVar.boV, this.boV) == 0 && Double.compare(aheVar.w, this.w) == 0;
    }

    public int hashCode() {
        long doubleToLongBits = Double.doubleToLongBits(this.oM);
        long doubleToLongBits2 = Double.doubleToLongBits(this.boV);
        int i = (((int) (doubleToLongBits ^ (doubleToLongBits >>> 32))) * 31) + ((int) (doubleToLongBits2 ^ (doubleToLongBits2 >>> 32)));
        long doubleToLongBits3 = Double.doubleToLongBits(this.w);
        int i2 = (i * 31) + ((int) (doubleToLongBits3 ^ (doubleToLongBits3 >>> 32)));
        long doubleToLongBits4 = Double.doubleToLongBits(this.a);
        int i3 = (i2 * 31) + ((int) (doubleToLongBits4 ^ (doubleToLongBits4 >>> 32)));
        long doubleToLongBits5 = Double.doubleToLongBits(this.b);
        int i4 = (i3 * 31) + ((int) (doubleToLongBits5 ^ (doubleToLongBits5 >>> 32)));
        long doubleToLongBits6 = Double.doubleToLongBits(this.c);
        int i5 = (i4 * 31) + ((int) (doubleToLongBits6 ^ (doubleToLongBits6 >>> 32)));
        long doubleToLongBits7 = Double.doubleToLongBits(this.d);
        int i6 = (i5 * 31) + ((int) (doubleToLongBits7 ^ (doubleToLongBits7 >>> 32)));
        long doubleToLongBits8 = Double.doubleToLongBits(this.boW);
        int i7 = (i6 * 31) + ((int) (doubleToLongBits8 ^ (doubleToLongBits8 >>> 32)));
        long doubleToLongBits9 = Double.doubleToLongBits(this.boX);
        return (i7 * 31) + ((int) ((doubleToLongBits9 >>> 32) ^ doubleToLongBits9));
    }

    public String toString() {
        if (equals(boY)) {
            return "Rotate 0°";
        }
        if (equals(boZ)) {
            return "Rotate 90°";
        }
        if (equals(bpa)) {
            return "Rotate 180°";
        }
        if (equals(bpb)) {
            return "Rotate 270°";
        }
        return "Matrix{u=" + this.oM + ", v=" + this.boV + ", w=" + this.w + ", a=" + this.a + ", b=" + this.b + ", c=" + this.c + ", d=" + this.d + ", tx=" + this.boW + ", ty=" + this.boX + '}';
    }

    public static ahe a(double d, double d2, double d3, double d4, double d5, double d6, double d7, double d8, double d9) {
        return new Matrix(d, d2, d4, d5, d3, d6, d9, d7, d8);
    }

    public static ahe X(ByteBuffer byteBuffer) {
        return a(sm.u(byteBuffer), sm.u(byteBuffer), sm.v(byteBuffer), sm.u(byteBuffer), sm.u(byteBuffer), sm.v(byteBuffer), sm.u(byteBuffer), sm.u(byteBuffer), sm.v(byteBuffer));
    }

    public void B(ByteBuffer byteBuffer) {
        so.a(byteBuffer, this.a);
        so.a(byteBuffer, this.b);
        so.b(byteBuffer, this.oM);
        so.a(byteBuffer, this.c);
        so.a(byteBuffer, this.d);
        so.b(byteBuffer, this.boV);
        so.a(byteBuffer, this.boW);
        so.a(byteBuffer, this.boX);
        so.b(byteBuffer, this.w);
    }
}
