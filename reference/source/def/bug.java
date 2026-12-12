/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bug
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bug.smali
 * ========================================================================= */
package def;

import jp.live2d.Live2D;

/* loaded from: classes3.dex */
public class bug {
    private static final int i = -1;
    private static final int j = 0;
    private static final int k = 1;
    private static final int l = 0;
    private static final int m = 1;
    private static final int n = 2;
    private static final int o = 4;
    float a;
    float b;
    float c;
    float d;
    float dLQ;
    float e;
    int g;
    int h;

    public bug() {
        this.a = 1.0f;
        this.b = 0.0f;
        this.c = 0.0f;
        this.d = 1.0f;
        this.e = 0.0f;
        this.dLQ = 0.0f;
        this.g = 0;
        this.h = 0;
    }

    public bug(float f, float f2, float f3, float f4, float f5, float f6) {
        this.a = 1.0f;
        this.b = 0.0f;
        this.c = 0.0f;
        this.d = 1.0f;
        this.e = 0.0f;
        this.dLQ = 0.0f;
        this.g = 0;
        this.h = 0;
        this.a = f;
        this.b = f2;
        this.c = f3;
        this.d = f4;
        this.e = f5;
        this.dLQ = f6;
        a();
    }

    void a() {
        int i2;
        if (this.c != 0.0f || this.b != 0.0f) {
            i2 = (this.a == 0.0f && this.d == 0.0f) ? (this.e == 0.0f && this.dLQ == 0.0f) ? 4 : 5 : (this.e == 0.0f && this.dLQ == 0.0f) ? 6 : 7;
        } else {
            if (this.a == 1.0f && this.d == 1.0f) {
                int i3 = (this.e == 0.0f && this.dLQ == 0.0f) ? 0 : 1;
                this.g = i3;
                this.h = i3;
                return;
            }
            i2 = (this.e == 0.0f && this.dLQ == 0.0f) ? 2 : 3;
        }
        this.g = i2;
        this.h = -1;
    }

    void a(bug bugVar, bug bugVar2, float f, bug bugVar3) {
        float[] fArr = new float[6];
        float[] fArr2 = new float[6];
        bugVar.i(fArr);
        bugVar2.i(fArr2);
        bugVar3.j(new float[]{fArr[0] + ((fArr2[0] - fArr[0]) * f), fArr[1] + ((fArr2[1] - fArr[1]) * f), fArr[2] + ((fArr2[2] - fArr[2]) * f), fArr[3] + ((fArr2[3] - fArr[3]) * f), fArr[4] + ((fArr2[4] - fArr[4]) * f), fArr[5] + ((fArr2[5] - fArr[5]) * f)});
    }

    public void a(float[] fArr, float[] fArr2, int i2) {
        switch (this.g) {
            case 0:
                if (fArr != fArr2) {
                    System.arraycopy(fArr, 0, fArr2, 0, i2 * 2);
                    break;
                }
                break;
            case 1:
                float f = this.e;
                float f2 = this.dLQ;
                int i3 = i2;
                int i4 = 0;
                int i5 = 0;
                while (true) {
                    i3--;
                    if (i3 < 0) {
                        break;
                    } else {
                        int i6 = i4 + 1;
                        int i7 = i5 + 1;
                        fArr2[i4] = fArr[i5] + f;
                        i4 = i6 + 1;
                        i5 = i7 + 1;
                        fArr2[i6] = fArr[i7] + f2;
                    }
                }
            case 2:
                float f3 = this.a;
                float f4 = this.d;
                int i8 = i2;
                int i9 = 0;
                int i10 = 0;
                while (true) {
                    i8--;
                    if (i8 < 0) {
                        break;
                    } else {
                        int i11 = i9 + 1;
                        int i12 = i10 + 1;
                        fArr2[i9] = fArr[i10] * f3;
                        i9 = i11 + 1;
                        i10 = i12 + 1;
                        fArr2[i11] = fArr[i12] * f4;
                    }
                }
            case 3:
                float f5 = this.a;
                float f6 = this.e;
                float f7 = this.d;
                float f8 = this.dLQ;
                int i13 = i2;
                int i14 = 0;
                int i15 = 0;
                while (true) {
                    i13--;
                    if (i13 < 0) {
                        break;
                    } else {
                        int i16 = i14 + 1;
                        int i17 = i15 + 1;
                        fArr2[i14] = (fArr[i15] * f5) + f6;
                        i14 = i16 + 1;
                        i15 = i17 + 1;
                        fArr2[i16] = (fArr[i17] * f7) + f8;
                    }
                }
            case 4:
                float f9 = this.c;
                float f10 = this.b;
                int i18 = i2;
                int i19 = 0;
                int i20 = 0;
                while (true) {
                    i18--;
                    if (i18 < 0) {
                        break;
                    } else {
                        int i21 = i19 + 1;
                        float f11 = fArr[i19];
                        int i22 = i20 + 1;
                        fArr2[i20] = fArr[i21] * f9;
                        i20 = i22 + 1;
                        fArr2[i22] = f11 * f10;
                        i19 = i21 + 1;
                    }
                }
            case 5:
                float f12 = this.c;
                float f13 = this.e;
                float f14 = this.b;
                float f15 = this.dLQ;
                int i23 = i2;
                int i24 = 0;
                int i25 = 0;
                while (true) {
                    i23--;
                    if (i23 < 0) {
                        break;
                    } else {
                        int i26 = i24 + 1;
                        float f16 = fArr[i24];
                        int i27 = i25 + 1;
                        fArr2[i25] = (fArr[i26] * f12) + f13;
                        i25 = i27 + 1;
                        fArr2[i27] = (f16 * f14) + f15;
                        i24 = i26 + 1;
                    }
                }
            case 6:
                float f17 = this.a;
                float f18 = this.c;
                float f19 = this.b;
                float f20 = this.d;
                int i28 = i2;
                int i29 = 0;
                int i30 = 0;
                while (true) {
                    i28--;
                    if (i28 < 0) {
                        break;
                    } else {
                        int i31 = i29 + 1;
                        float f21 = fArr[i29];
                        int i32 = i31 + 1;
                        float f22 = fArr[i31];
                        int i33 = i30 + 1;
                        fArr2[i30] = (f17 * f21) + (f18 * f22);
                        i30 = i33 + 1;
                        fArr2[i33] = (f21 * f19) + (f22 * f20);
                        i29 = i32;
                    }
                }
            case 7:
                float f23 = this.a;
                float f24 = this.c;
                float f25 = this.e;
                float f26 = this.b;
                float f27 = this.d;
                float f28 = this.dLQ;
                int i34 = i2;
                int i35 = 0;
                int i36 = 0;
                while (true) {
                    i34--;
                    if (i34 < 0) {
                        break;
                    } else {
                        int i37 = i35 + 1;
                        float f29 = fArr[i35];
                        int i38 = i37 + 1;
                        float f30 = fArr[i37];
                        int i39 = i36 + 1;
                        fArr2[i36] = (f23 * f29) + (f24 * f30) + f25;
                        i36 = i39 + 1;
                        fArr2[i39] = (f29 * f26) + (f30 * f27) + f28;
                        i35 = i38;
                    }
                }
        }
    }

    public void i(float[] fArr) {
        k(fArr);
        float f = fArr[0];
        float f2 = fArr[2];
        float f3 = fArr[1];
        float f4 = fArr[3];
        float sqrt = (float) Math.sqrt((f * f) + (f3 * f3));
        float f5 = (f * f4) - (f2 * f3);
        if (sqrt != 0.0f) {
            fArr[0] = sqrt;
            fArr[1] = f5 / sqrt;
            fArr[2] = ((f4 * f3) + (f2 * f)) / f5;
            fArr[3] = (float) Math.atan2(f3, f);
            return;
        }
        if (Live2D.dLw) {
            System.out.printf("-----------------------------", new Object[0]);
            System.out.printf(" factorize() / rt==0", new Object[0]);
            System.out.printf("-----------------------------", new Object[0]);
        }
    }

    public void j(float[] fArr) {
        float cos = (float) Math.cos(fArr[3]);
        float sin = (float) Math.sin(fArr[3]);
        this.a = fArr[0] * cos;
        this.b = fArr[0] * sin;
        this.c = fArr[1] * ((fArr[2] * cos) - sin);
        this.d = fArr[1] * ((fArr[2] * sin) + cos);
        this.e = fArr[4];
        this.dLQ = fArr[5];
        a();
    }

    void k(float[] fArr) {
        fArr[0] = this.a;
        fArr[1] = this.b;
        fArr[2] = this.c;
        fArr[3] = this.d;
        fArr[4] = this.e;
        fArr[5] = this.dLQ;
    }
}
