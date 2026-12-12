/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvn
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvn.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;

/* loaded from: classes3.dex */
public class bvn {
    public static float a(jp.live2d.b bVar, bvb bvbVar, boolean[] zArr, float[] fArr) {
        int a = bvbVar.a(bVar, zArr);
        short[] aLt = bVar.aLt();
        float[] aLu = bVar.aLu();
        bvbVar.a(aLt, aLu, a);
        if (a <= 0) {
            return fArr[aLt[0]];
        }
        if (a == 1) {
            float f = fArr[aLt[0]];
            return f + ((fArr[aLt[1]] - f) * aLu[0]);
        }
        if (a == 2) {
            float f2 = fArr[aLt[0]];
            float f3 = fArr[aLt[1]];
            float f4 = fArr[aLt[2]];
            float f5 = fArr[aLt[3]];
            float f6 = aLu[0];
            float f7 = aLu[1];
            return ((1.0f - f7) * (f2 + ((f3 - f2) * f6))) + (f7 * (f4 + ((f5 - f4) * f6)));
        }
        if (a == 3) {
            float f8 = fArr[aLt[0]];
            float f9 = fArr[aLt[1]];
            float f10 = fArr[aLt[2]];
            float f11 = fArr[aLt[3]];
            float f12 = fArr[aLt[4]];
            float f13 = fArr[aLt[5]];
            float f14 = fArr[aLt[6]];
            float f15 = fArr[aLt[7]];
            float f16 = aLu[0];
            float f17 = aLu[1];
            float f18 = aLu[2];
            float f19 = 1.0f - f17;
            return ((1.0f - f18) * (((f8 + ((f9 - f8) * f16)) * f19) + ((f10 + ((f11 - f10) * f16)) * f17))) + (f18 * ((f19 * (f12 + ((f13 - f12) * f16))) + (f17 * (f14 + ((f15 - f14) * f16)))));
        }
        if (a == 4) {
            float f20 = fArr[aLt[0]];
            float f21 = fArr[aLt[1]];
            float f22 = fArr[aLt[2]];
            float f23 = fArr[aLt[3]];
            float f24 = fArr[aLt[4]];
            float f25 = fArr[aLt[5]];
            float f26 = fArr[aLt[6]];
            float f27 = fArr[aLt[7]];
            float f28 = fArr[aLt[8]];
            float f29 = fArr[aLt[9]];
            float f30 = fArr[aLt[10]];
            float f31 = fArr[aLt[11]];
            float f32 = fArr[aLt[12]];
            float f33 = fArr[aLt[13]];
            float f34 = fArr[aLt[14]];
            float f35 = fArr[aLt[15]];
            float f36 = aLu[0];
            float f37 = aLu[1];
            float f38 = aLu[2];
            float f39 = aLu[3];
            float f40 = 1.0f - f38;
            float f41 = 1.0f - f37;
            return ((1.0f - f39) * (((((f20 + ((f21 - f20) * f36)) * f41) + ((f22 + ((f23 - f22) * f36)) * f37)) * f40) + ((((f24 + ((f25 - f24) * f36)) * f41) + ((f26 + ((f27 - f26) * f36)) * f37)) * f38))) + (f39 * ((f40 * (((f28 + ((f29 - f28) * f36)) * f41) + ((f30 + ((f31 - f30) * f36)) * f37))) + (f38 * ((f41 * (f32 + ((f33 - f32) * f36))) + (f37 * (f34 + ((f35 - f34) * f36)))))));
        }
        int i = 1 << a;
        float[] fArr2 = new float[i];
        for (int i2 = 0; i2 < i; i2++) {
            int i3 = i2;
            float f42 = 1.0f;
            for (int i4 = 0; i4 < a; i4++) {
                f42 *= i3 % 2 == 0 ? 1.0f - aLu[i4] : aLu[i4];
                i3 /= 2;
            }
            fArr2[i2] = f42;
        }
        float[] fArr3 = new float[i];
        for (int i5 = 0; i5 < i; i5++) {
            fArr3[i5] = fArr[aLt[i5]];
        }
        float f43 = 0.0f;
        for (int i6 = 0; i6 < i; i6++) {
            f43 += fArr2[i6] * fArr3[i6];
        }
        return f43;
    }

    public static int a(jp.live2d.b bVar, bvb bvbVar, boolean[] zArr, int[] iArr) {
        int a = bvbVar.a(bVar, zArr);
        short[] aLt = bVar.aLt();
        float[] aLu = bVar.aLu();
        bvbVar.a(aLt, aLu, a);
        if (a <= 0) {
            return iArr[aLt[0]];
        }
        if (a == 1) {
            return (int) (iArr[aLt[0]] + ((iArr[aLt[1]] - r2) * aLu[0]));
        }
        if (a == 2) {
            int i = iArr[aLt[0]];
            int i2 = iArr[aLt[1]];
            int i3 = iArr[aLt[2]];
            int i4 = iArr[aLt[3]];
            return (int) (((int) (i + ((i2 - i) * aLu[0]))) + ((((int) (i3 + ((i4 - i3) * r0))) - r2) * aLu[1]));
        }
        if (a == 3) {
            int i5 = iArr[aLt[0]];
            int i6 = iArr[aLt[1]];
            int i7 = iArr[aLt[2]];
            int i8 = iArr[aLt[3]];
            int i9 = iArr[aLt[4]];
            int i10 = iArr[aLt[5]];
            int i11 = iArr[aLt[6]];
            int i12 = iArr[aLt[7]];
            float f = aLu[0];
            int i13 = (int) (i5 + ((i6 - i5) * f));
            int i14 = (int) (i7 + ((i8 - i7) * f));
            int i15 = (int) (i9 + ((i10 - i9) * f));
            return (int) (((int) (i13 + ((i14 - i13) * aLu[1]))) + ((((int) (i15 + ((((int) (i11 + ((i12 - i11) * f))) - i15) * r4))) - r2) * aLu[2]));
        }
        if (a != 4) {
            int i16 = 1 << a;
            float[] fArr = new float[i16];
            for (int i17 = 0; i17 < i16; i17++) {
                int i18 = i17;
                float f2 = 1.0f;
                for (int i19 = 0; i19 < a; i19++) {
                    f2 *= i18 % 2 == 0 ? 1.0f - aLu[i19] : aLu[i19];
                    i18 /= 2;
                }
                fArr[i17] = f2;
            }
            float[] fArr2 = new float[i16];
            for (int i20 = 0; i20 < i16; i20++) {
                fArr2[i20] = iArr[aLt[i20]];
            }
            float f3 = 0.0f;
            for (int i21 = 0; i21 < i16; i21++) {
                f3 += fArr[i21] * fArr2[i21];
            }
            return (int) (f3 + 0.5f);
        }
        int i22 = iArr[aLt[0]];
        int i23 = iArr[aLt[1]];
        int i24 = iArr[aLt[2]];
        int i25 = iArr[aLt[3]];
        int i26 = iArr[aLt[4]];
        int i27 = iArr[aLt[5]];
        int i28 = iArr[aLt[6]];
        int i29 = iArr[aLt[7]];
        int i30 = iArr[aLt[8]];
        int i31 = iArr[aLt[9]];
        int i32 = iArr[aLt[10]];
        int i33 = iArr[aLt[11]];
        int i34 = iArr[aLt[12]];
        int i35 = iArr[aLt[13]];
        int i36 = iArr[aLt[14]];
        int i37 = iArr[aLt[15]];
        float f4 = aLu[0];
        float f5 = aLu[1];
        float f6 = aLu[2];
        float f7 = aLu[3];
        int i38 = (int) (i22 + ((i23 - i22) * f4));
        int i39 = (int) (i24 + ((i25 - i24) * f4));
        int i40 = (int) (i26 + ((i27 - i26) * f4));
        int i41 = (int) (i28 + ((i29 - i28) * f4));
        int i42 = (int) (i30 + ((i31 - i30) * f4));
        int i43 = (int) (i32 + ((i33 - i32) * f4));
        int i44 = (int) (i34 + ((i35 - i34) * f4));
        int i45 = (int) (i36 + ((i37 - i36) * f4));
        int i46 = (int) (i42 + ((i43 - i42) * f5));
        return (int) (((int) (((int) (i38 + ((i39 - i38) * f5))) + ((((int) (i40 + ((i41 - i40) * f5))) - r1) * f6))) + ((((int) (i46 + ((((int) (i44 + ((i45 - i44) * f5))) - i46) * f6))) - r1) * f7));
    }

    public static void a(jp.live2d.b bVar, bvb bvbVar, boolean[] zArr, int i, ArrayList arrayList, float[] fArr, int i2, int i3) {
        int a = bvbVar.a(bVar, zArr);
        short[] aLt = bVar.aLt();
        float[] aLu = bVar.aLu();
        bvbVar.a(aLt, aLu, a);
        int i4 = i * 2;
        int i5 = 0;
        if (a <= 0) {
            float[] fArr2 = (float[]) arrayList.get(aLt[0]);
            if (i3 == 2 && i2 == 0) {
                System.arraycopy(fArr2, 0, fArr, 0, i4);
                return;
            }
            int i6 = i2;
            while (i5 < i4) {
                int i7 = i5 + 1;
                fArr[i6] = fArr2[i5];
                i5 = i7 + 1;
                fArr[i6 + 1] = fArr2[i7];
                i6 += i3;
            }
            return;
        }
        if (a == 1) {
            float[] fArr3 = (float[]) arrayList.get(aLt[0]);
            float[] fArr4 = (float[]) arrayList.get(aLt[1]);
            float f = aLu[0];
            float f2 = 1.0f - f;
            int i8 = i2;
            while (i5 < i4) {
                fArr[i8] = (fArr3[i5] * f2) + (fArr4[i5] * f);
                int i9 = i5 + 1;
                fArr[i8 + 1] = (fArr3[i9] * f2) + (fArr4[i9] * f);
                i5 = i9 + 1;
                i8 += i3;
            }
            return;
        }
        if (a == 2) {
            float[] fArr5 = (float[]) arrayList.get(aLt[0]);
            float[] fArr6 = (float[]) arrayList.get(aLt[1]);
            float[] fArr7 = (float[]) arrayList.get(aLt[2]);
            float[] fArr8 = (float[]) arrayList.get(aLt[3]);
            float f3 = aLu[0];
            float f4 = aLu[1];
            float f5 = 1.0f - f3;
            float f6 = 1.0f - f4;
            float f7 = f6 * f5;
            float f8 = f6 * f3;
            float f9 = f4 * f5;
            float f10 = f4 * f3;
            int i10 = i2;
            while (i5 < i4) {
                fArr[i10] = (fArr5[i5] * f7) + (fArr6[i5] * f8) + (fArr7[i5] * f9) + (fArr8[i5] * f10);
                int i11 = i5 + 1;
                fArr[i10 + 1] = (fArr5[i11] * f7) + (fArr6[i11] * f8) + (fArr7[i11] * f9) + (fArr8[i11] * f10);
                i5 = i11 + 1;
                i10 += i3;
            }
            return;
        }
        if (a == 3) {
            float[] fArr9 = (float[]) arrayList.get(aLt[0]);
            float[] fArr10 = (float[]) arrayList.get(aLt[1]);
            float[] fArr11 = (float[]) arrayList.get(aLt[2]);
            float[] fArr12 = (float[]) arrayList.get(aLt[3]);
            float[] fArr13 = (float[]) arrayList.get(aLt[4]);
            float[] fArr14 = (float[]) arrayList.get(aLt[5]);
            float[] fArr15 = (float[]) arrayList.get(aLt[6]);
            float[] fArr16 = (float[]) arrayList.get(aLt[7]);
            float f11 = aLu[0];
            float f12 = aLu[1];
            float f13 = aLu[2];
            float f14 = 1.0f - f11;
            float f15 = 1.0f - f12;
            float f16 = 1.0f - f13;
            float f17 = f16 * f15;
            float f18 = f17 * f14;
            float f19 = f17 * f11;
            float f20 = f16 * f12;
            float f21 = f20 * f14;
            float f22 = f20 * f11;
            float f23 = f15 * f13;
            float f24 = f23 * f14;
            float f25 = f23 * f11;
            float f26 = f13 * f12;
            float f27 = f26 * f14;
            float f28 = f26 * f11;
            int i12 = i2;
            while (i5 < i4) {
                fArr[i12] = (fArr9[i5] * f18) + (fArr10[i5] * f19) + (fArr11[i5] * f21) + (fArr12[i5] * f22) + (fArr13[i5] * f24) + (fArr14[i5] * f25) + (fArr15[i5] * f27) + (fArr16[i5] * f28);
                int i13 = i5 + 1;
                fArr[i12 + 1] = (fArr9[i13] * f18) + (fArr10[i13] * f19) + (fArr11[i13] * f21) + (fArr12[i13] * f22) + (fArr13[i13] * f24) + (fArr14[i13] * f25) + (fArr15[i13] * f27) + (fArr16[i13] * f28);
                i5 = i13 + 1;
                i12 += i3;
            }
            return;
        }
        if (a != 4) {
            int i14 = 1 << a;
            float[] fArr17 = new float[i14];
            for (int i15 = 0; i15 < i14; i15++) {
                int i16 = i15;
                float f29 = 1.0f;
                for (int i17 = 0; i17 < a; i17++) {
                    f29 *= i16 % 2 == 0 ? 1.0f - aLu[i17] : aLu[i17];
                    i16 /= 2;
                }
                fArr17[i15] = f29;
            }
            float[][] fArr18 = new float[i14][];
            for (int i18 = 0; i18 < i14; i18++) {
                fArr18[i18] = (float[]) arrayList.get(aLt[i18]);
            }
            int i19 = i2;
            int i20 = 0;
            while (i20 < i4) {
                int i21 = i20 + 1;
                float f30 = 0.0f;
                float f31 = 0.0f;
                for (int i22 = 0; i22 < i14; i22++) {
                    f30 += fArr17[i22] * fArr18[i22][i20];
                    f31 += fArr17[i22] * fArr18[i22][i21];
                }
                i20 += 2;
                fArr[i19] = f30;
                fArr[i19 + 1] = f31;
                i19 += i3;
            }
            return;
        }
        float[] fArr19 = (float[]) arrayList.get(aLt[0]);
        float[] fArr20 = (float[]) arrayList.get(aLt[1]);
        float[] fArr21 = (float[]) arrayList.get(aLt[2]);
        float[] fArr22 = (float[]) arrayList.get(aLt[3]);
        float[] fArr23 = (float[]) arrayList.get(aLt[4]);
        float[] fArr24 = (float[]) arrayList.get(aLt[5]);
        float[] fArr25 = (float[]) arrayList.get(aLt[6]);
        float[] fArr26 = (float[]) arrayList.get(aLt[7]);
        float[] fArr27 = (float[]) arrayList.get(aLt[8]);
        float[] fArr28 = (float[]) arrayList.get(aLt[9]);
        float[] fArr29 = (float[]) arrayList.get(aLt[10]);
        float[] fArr30 = (float[]) arrayList.get(aLt[11]);
        float[] fArr31 = (float[]) arrayList.get(aLt[12]);
        float[] fArr32 = (float[]) arrayList.get(aLt[13]);
        float[] fArr33 = (float[]) arrayList.get(aLt[14]);
        float[] fArr34 = (float[]) arrayList.get(aLt[15]);
        float f32 = aLu[0];
        float f33 = aLu[1];
        float f34 = aLu[2];
        float f35 = aLu[3];
        float f36 = 1.0f - f32;
        float f37 = 1.0f - f33;
        float f38 = 1.0f - f34;
        float f39 = 1.0f - f35;
        float f40 = f39 * f38;
        float f41 = f40 * f37;
        float f42 = f41 * f36;
        float f43 = f41 * f32;
        float f44 = f40 * f33;
        float f45 = f44 * f36;
        float f46 = f44 * f32;
        float f47 = f39 * f34;
        float f48 = f47 * f37;
        float f49 = f48 * f36;
        float f50 = f48 * f32;
        float f51 = f47 * f33;
        float f52 = f51 * f36;
        float f53 = f51 * f32;
        float f54 = f38 * f35;
        float f55 = f54 * f37;
        float f56 = f55 * f36;
        float f57 = f55 * f32;
        float f58 = f54 * f33;
        float f59 = f58 * f36;
        float f60 = f58 * f32;
        float f61 = f35 * f34;
        float f62 = f37 * f61;
        float f63 = f62 * f36;
        float f64 = f62 * f32;
        float f65 = f61 * f33;
        float f66 = f36 * f65;
        float f67 = f65 * f32;
        int i23 = i2;
        while (i5 < i4) {
            fArr[i23] = (fArr19[i5] * f42) + (fArr20[i5] * f43) + (fArr21[i5] * f45) + (fArr22[i5] * f46) + (fArr23[i5] * f49) + (fArr24[i5] * f50) + (fArr25[i5] * f52) + (fArr26[i5] * f53) + (fArr27[i5] * f56) + (fArr28[i5] * f57) + (fArr29[i5] * f59) + (fArr30[i5] * f60) + (fArr31[i5] * f63) + (fArr32[i5] * f64) + (fArr33[i5] * f66) + (fArr34[i5] * f67);
            int i24 = i5 + 1;
            fArr[i23 + 1] = (fArr19[i24] * f42) + (fArr20[i24] * f43) + (fArr21[i24] * f45) + (fArr22[i24] * f46) + (fArr23[i24] * f49) + (fArr24[i24] * f50) + (fArr25[i24] * f52) + (fArr26[i24] * f53) + (fArr27[i24] * f56) + (fArr28[i24] * f57) + (fArr29[i24] * f59) + (fArr30[i24] * f60) + (fArr31[i24] * f63) + (fArr32[i24] * f64) + (fArr33[i24] * f66) + (fArr34[i24] * f67);
            i5 = i24 + 1;
            i23 += i3;
        }
    }
}
