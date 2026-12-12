/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.buf
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/buf.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;
import jp.live2d.Live2D;

/* loaded from: classes3.dex */
public class buf extends buc {
    static boolean[] e = new boolean[1];
    int a = 0;
    int b = 0;
    bvb c = null;
    ArrayList d = null;

    class a extends buh {
        int a;
        float[] c;
        float[] dMv;

        public a(buf bufVar) {
            super(bufVar);
            this.a = -2;
            this.dMv = null;
            this.c = null;
        }
    }

    public static void a(float[] fArr, float[] fArr2, int i, int i2, int i3, float[] fArr3, int i4, int i5) {
        boolean z;
        float f;
        float f2;
        float f3;
        float f4;
        int i6;
        int i7 = i5;
        int i8 = i * i3;
        int i9 = i2;
        boolean z2 = false;
        float f5 = 0.0f;
        float f6 = 0.0f;
        float f7 = 0.0f;
        float f8 = 0.0f;
        float f9 = 0.0f;
        float f10 = 0.0f;
        while (i9 < i8) {
            float f11 = fArr[i9];
            int i10 = i9 + 1;
            float f12 = fArr[i10];
            float f13 = i4;
            float f14 = f11 * f13;
            float f15 = i7;
            int i11 = i8;
            float f16 = f12 * f15;
            float f17 = f5;
            if (f14 < 0.0f || f16 < 0.0f || f13 <= f14 || f15 <= f16) {
                int i12 = i4 + 1;
                if (z2) {
                    z = z2;
                    f = f9;
                    f2 = f10;
                    f3 = f7;
                    f4 = f17;
                } else {
                    int i13 = i12 * 0;
                    int i14 = (i13 + 0) * 2;
                    int i15 = (i13 + i4) * 2;
                    int i16 = i7 * i12;
                    int i17 = (i16 + 0) * 2;
                    int i18 = (i16 + i4) * 2;
                    float f18 = (fArr3[i14] + fArr3[i15] + fArr3[i17] + fArr3[i18]) * 0.25f;
                    int i19 = i14 + 1;
                    int i20 = i15 + 1;
                    int i21 = i17 + 1;
                    int i22 = i18 + 1;
                    float f19 = (fArr3[i19] + fArr3[i20] + fArr3[i21] + fArr3[i22]) * 0.25f;
                    float f20 = fArr3[i18] - fArr3[i14];
                    float f21 = fArr3[i22] - fArr3[i19];
                    float f22 = fArr3[i15] - fArr3[i17];
                    float f23 = fArr3[i20] - fArr3[i21];
                    f3 = (f20 + f22) * 0.5f;
                    float f24 = (f21 + f23) * 0.5f;
                    f = (f20 - f22) * 0.5f;
                    float f25 = (f21 - f23) * 0.5f;
                    f4 = f18 - ((f3 + f) * 0.5f);
                    f2 = f25;
                    f6 = f19 - ((f24 + f25) * 0.5f);
                    f8 = f24;
                    z = true;
                }
                if (-2.0f >= f11 || f11 >= 3.0f || -2.0f >= f12 || f12 >= 3.0f) {
                    i6 = i7;
                    fArr2[i9] = (f11 * f3) + f4 + (f12 * f);
                    fArr2[i10] = (f11 * f8) + f6 + (f12 * f2);
                } else if (f11 <= 0.0f) {
                    if (f12 <= 0.0f) {
                        int i23 = ((i12 * 0) + 0) * 2;
                        float f26 = fArr3[i23];
                        float f27 = fArr3[i23 + 1];
                        float f28 = f4 - (f3 * 2.0f);
                        float f29 = f6 - (f8 * 2.0f);
                        float f30 = f * 2.0f;
                        float f31 = f4 - f30;
                        float f32 = 2.0f * f2;
                        float f33 = f6 - f32;
                        float f34 = f28 - f30;
                        float f35 = f29 - f32;
                        float f36 = (f11 - (-2.0f)) * 0.5f;
                        float f37 = (f12 - (-2.0f)) * 0.5f;
                        if (f36 + f37 <= 1.0f) {
                            fArr2[i9] = f34 + ((f31 - f34) * f36) + ((f28 - f34) * f37);
                            fArr2[i10] = f35 + ((f33 - f35) * f36) + ((f29 - f35) * f37);
                        } else {
                            float f38 = 1.0f - f36;
                            float f39 = 1.0f - f37;
                            fArr2[i9] = ((f28 - f26) * f38) + f26 + ((f31 - f26) * f39);
                            fArr2[i10] = ((f29 - f27) * f38) + f27 + ((f33 - f27) * f39);
                        }
                    } else if (f12 >= 1.0f) {
                        int i24 = ((i7 * i12) + 0) * 2;
                        float f40 = fArr3[i24];
                        float f41 = fArr3[i24 + 1];
                        float f42 = f4 - (f3 * 2.0f);
                        float f43 = (f * 1.0f) + f42;
                        float f44 = f6 - (2.0f * f8);
                        float f45 = f44 + (f2 * 1.0f);
                        float f46 = f * 3.0f;
                        float f47 = f4 + f46;
                        float f48 = 3.0f * f2;
                        float f49 = f6 + f48;
                        float f50 = f42 + f46;
                        float f51 = f44 + f48;
                        float f52 = (f11 - (-2.0f)) * 0.5f;
                        float f53 = (f12 - 1.0f) * 0.5f;
                        if (f52 + f53 <= 1.0f) {
                            fArr2[i9] = ((f40 - f43) * f52) + f43 + ((f50 - f43) * f53);
                            fArr2[i10] = f45 + ((f41 - f45) * f52) + ((f51 - f45) * f53);
                        } else {
                            float f54 = 1.0f - f52;
                            float f55 = 1.0f - f53;
                            fArr2[i9] = f47 + ((f50 - f47) * f54) + ((f40 - f47) * f55);
                            fArr2[i10] = f49 + ((f51 - f49) * f54) + ((f41 - f49) * f55);
                        }
                    } else {
                        int i25 = (int) f16;
                        if (i25 == i7) {
                            i25 = i7 - 1;
                        }
                        float f56 = (f11 - (-2.0f)) * 0.5f;
                        float f57 = i25;
                        float f58 = f16 - f57;
                        float f59 = f57 / f15;
                        int i26 = i25 + 1;
                        float f60 = i26 / f15;
                        int i27 = ((i25 * i12) + 0) * 2;
                        float f61 = fArr3[i27];
                        float f62 = fArr3[i27 + 1];
                        int i28 = ((i26 * i12) + 0) * 2;
                        float f63 = fArr3[i28];
                        float f64 = fArr3[i28 + 1];
                        float f65 = f4 - (f3 * 2.0f);
                        float f66 = f65 + (f59 * f);
                        float f67 = f6 - (2.0f * f8);
                        float f68 = f67 + (f59 * f2);
                        float f69 = f65 + (f60 * f);
                        float f70 = f67 + (f60 * f2);
                        if (f56 + f58 <= 1.0f) {
                            fArr2[i9] = f66 + ((f61 - f66) * f56) + ((f69 - f66) * f58);
                            fArr2[i10] = ((f62 - f68) * f56) + f68 + ((f70 - f68) * f58);
                        } else {
                            float f71 = 1.0f - f56;
                            float f72 = 1.0f - f58;
                            fArr2[i9] = ((f69 - f63) * f71) + f63 + ((f61 - f63) * f72);
                            fArr2[i10] = f64 + ((f70 - f64) * f71) + ((f62 - f64) * f72);
                        }
                        i6 = i5;
                    }
                    i6 = i7;
                } else if (1.0f <= f11) {
                    if (f12 <= 0.0f) {
                        int i29 = (i4 + (i12 * 0)) * 2;
                        float f73 = fArr3[i29];
                        float f74 = fArr3[i29 + 1];
                        float f75 = (f3 * 3.0f) + f4;
                        float f76 = f6 + (3.0f * f8);
                        float f77 = f * 2.0f;
                        float f78 = ((f3 * 1.0f) + f4) - f77;
                        float f79 = 2.0f * f2;
                        float f80 = ((f8 * 1.0f) + f6) - f79;
                        float f81 = f75 - f77;
                        float f82 = f76 - f79;
                        float f83 = (f11 - 1.0f) * 0.5f;
                        float f84 = (f12 - (-2.0f)) * 0.5f;
                        if (f83 + f84 <= 1.0f) {
                            fArr2[i9] = ((f81 - f78) * f83) + f78 + ((f73 - f78) * f84);
                            fArr2[i10] = ((f82 - f80) * f83) + f80 + ((f74 - f80) * f84);
                        } else {
                            float f85 = 1.0f - f83;
                            float f86 = 1.0f - f84;
                            fArr2[i9] = ((f73 - f75) * f85) + f75 + ((f81 - f75) * f86);
                            fArr2[i10] = f76 + ((f74 - f76) * f85) + ((f82 - f76) * f86);
                        }
                    } else if (f12 >= 1.0f) {
                        int i30 = ((i5 * i12) + i4) * 2;
                        float f87 = fArr3[i30];
                        float f88 = fArr3[i30 + 1];
                        float f89 = (f3 * 3.0f) + f4;
                        float f90 = (f * 1.0f) + f89;
                        float f91 = (f8 * 3.0f) + f6;
                        float f92 = (f2 * 1.0f) + f91;
                        float f93 = f * 3.0f;
                        float f94 = f4 + (f3 * 1.0f) + f93;
                        float f95 = 3.0f * f2;
                        float f96 = f6 + (f8 * 1.0f) + f95;
                        float f97 = f89 + f93;
                        float f98 = f91 + f95;
                        float f99 = (f11 - 1.0f) * 0.5f;
                        float f100 = (f12 - 1.0f) * 0.5f;
                        if (f99 + f100 <= 1.0f) {
                            fArr2[i9] = ((f90 - f87) * f99) + f87 + ((f94 - f87) * f100);
                            fArr2[i10] = ((f92 - f88) * f99) + f88 + ((f96 - f88) * f100);
                        } else {
                            float f101 = 1.0f - f99;
                            float f102 = 1.0f - f100;
                            fArr2[i9] = f97 + ((f94 - f97) * f101) + ((f90 - f97) * f102);
                            fArr2[i10] = f98 + ((f96 - f98) * f101) + ((f92 - f98) * f102);
                        }
                        i6 = i5;
                    } else {
                        int i31 = (int) f16;
                        if (i31 == i5) {
                            i31 = i5 - 1;
                        }
                        float f103 = (f11 - 1.0f) * 0.5f;
                        float f104 = i31;
                        float f105 = f16 - f104;
                        float f106 = f104 / f15;
                        int i32 = i31 + 1;
                        float f107 = i32 / f15;
                        int i33 = (i4 + (i31 * i12)) * 2;
                        float f108 = fArr3[i33];
                        float f109 = fArr3[i33 + 1];
                        int i34 = ((i32 * i12) + i4) * 2;
                        float f110 = fArr3[i34];
                        float f111 = fArr3[i34 + 1];
                        float f112 = (f3 * 3.0f) + f4;
                        float f113 = f112 + (f106 * f);
                        float f114 = f6 + (3.0f * f8);
                        float f115 = f114 + (f106 * f2);
                        float f116 = f112 + (f107 * f);
                        float f117 = f114 + (f107 * f2);
                        if (f103 + f105 <= 1.0f) {
                            fArr2[i9] = f108 + ((f113 - f108) * f103) + ((f110 - f108) * f105);
                            fArr2[i10] = ((f115 - f109) * f103) + f109 + ((f111 - f109) * f105);
                        } else {
                            float f118 = 1.0f - f103;
                            float f119 = 1.0f - f105;
                            fArr2[i9] = ((f110 - f116) * f118) + f116 + ((f113 - f116) * f119);
                            fArr2[i10] = f117 + ((f111 - f117) * f118) + ((f115 - f117) * f119);
                        }
                    }
                    i6 = i5;
                } else if (f12 <= 0.0f) {
                    int i35 = (int) f14;
                    if (i35 == i4) {
                        i35 = i4 - 1;
                    }
                    float f120 = i35;
                    float f121 = f14 - f120;
                    float f122 = (f12 - (-2.0f)) * 0.5f;
                    float f123 = f120 / f13;
                    int i36 = i35 + 1;
                    float f124 = i36 / f13;
                    int i37 = i12 * 0;
                    int i38 = (i35 + i37) * 2;
                    float f125 = fArr3[i38];
                    float f126 = fArr3[i38 + 1];
                    int i39 = (i36 + i37) * 2;
                    float f127 = fArr3[i39];
                    float f128 = fArr3[i39 + 1];
                    float f129 = f * 2.0f;
                    float f130 = ((f123 * f3) + f4) - f129;
                    float f131 = 2.0f * f2;
                    float f132 = ((f123 * f8) + f6) - f131;
                    float f133 = (f4 + (f124 * f3)) - f129;
                    float f134 = ((f124 * f8) + f6) - f131;
                    if (f121 + f122 <= 1.0f) {
                        fArr2[i9] = f130 + ((f133 - f130) * f121) + ((f125 - f130) * f122);
                        fArr2[i10] = ((f134 - f132) * f121) + f132 + ((f126 - f132) * f122);
                    } else {
                        float f135 = 1.0f - f121;
                        float f136 = 1.0f - f122;
                        fArr2[i9] = ((f125 - f127) * f135) + f127 + ((f133 - f127) * f136);
                        fArr2[i10] = ((f126 - f128) * f135) + f128 + ((f134 - f128) * f136);
                    }
                    i6 = i5;
                } else if (f12 >= 1.0f) {
                    int i40 = (int) f14;
                    if (i40 == i4) {
                        i40 = i4 - 1;
                    }
                    float f137 = i40;
                    float f138 = f14 - f137;
                    float f139 = (f12 - 1.0f) * 0.5f;
                    float f140 = f137 / f13;
                    int i41 = i40 + 1;
                    float f141 = i41 / f13;
                    i6 = i5;
                    int i42 = i12 * i6;
                    int i43 = (i40 + i42) * 2;
                    float f142 = fArr3[i43];
                    float f143 = fArr3[i43 + 1];
                    int i44 = (i41 + i42) * 2;
                    float f144 = fArr3[i44];
                    float f145 = fArr3[i44 + 1];
                    float f146 = f * 3.0f;
                    float f147 = (f140 * f3) + f4 + f146;
                    float f148 = 3.0f * f2;
                    float f149 = (f140 * f8) + f6 + f148;
                    float f150 = f4 + (f141 * f3) + f146;
                    float f151 = (f141 * f8) + f6 + f148;
                    if (f138 + f139 <= 1.0f) {
                        fArr2[i9] = f142 + ((f144 - f142) * f138) + ((f147 - f142) * f139);
                        fArr2[i10] = ((f145 - f143) * f138) + f143 + ((f149 - f143) * f139);
                    } else {
                        float f152 = 1.0f - f138;
                        float f153 = 1.0f - f139;
                        fArr2[i9] = f150 + ((f147 - f150) * f152) + ((f144 - f150) * f153);
                        fArr2[i10] = ((f149 - f151) * f152) + f151 + ((f145 - f151) * f153);
                    }
                } else {
                    i6 = i5;
                    System.err.printf("error calc : %.4f , %.4f\t\t\t\t\t@@BDBoxGrid\n", Float.valueOf(f11), Float.valueOf(f12));
                }
                f5 = f4;
                f7 = f3;
                f10 = f2;
                f9 = f;
                z2 = z;
            } else {
                int i45 = (int) f14;
                float f154 = f14 - i45;
                int i46 = (int) f16;
                float f155 = f16 - i46;
                int i47 = i4 + 1;
                int i48 = (i45 + (i46 * i47)) * 2;
                if (f154 + f155 < 1.0f) {
                    float f156 = (1.0f - f154) - f155;
                    int i49 = (i47 * 2) + i48;
                    fArr2[i9] = (fArr3[i48] * f156) + (fArr3[i48 + 2] * f154) + (fArr3[i49] * f155);
                    fArr2[i10] = (fArr3[i48 + 1] * f156) + (fArr3[i48 + 3] * f154) + (fArr3[i49 + 1] * f155);
                } else {
                    int i50 = (i47 * 2) + i48;
                    float f157 = (f154 - 1.0f) + f155;
                    float f158 = 1.0f - f154;
                    float f159 = 1.0f - f155;
                    fArr2[i9] = (fArr3[i50 + 2] * f157) + (fArr3[i50] * f158) + (fArr3[i48 + 2] * f159);
                    fArr2[i10] = (fArr3[i50 + 3] * f157) + (fArr3[i50 + 1] * f158) + (fArr3[i48 + 3] * f159);
                }
                i6 = i7;
                f5 = f17;
            }
            i9 += i3;
            i7 = i6;
            i8 = i11;
        }
    }

    @Override // def.buc
    public buh a(jp.live2d.b bVar) {
        a aVar = new a(this);
        int i = (this.a + 1) * (this.b + 1);
        if (aVar.dMv != null) {
            aVar.dMv = null;
        }
        int i2 = i * 2;
        aVar.dMv = new float[i2];
        if (aVar.c != null) {
            aVar.c = null;
        }
        if (f()) {
            aVar.c = new float[i2];
        } else {
            aVar.c = null;
        }
        return aVar;
    }

    public void a() {
        this.c = new bvb();
        this.c.a();
    }

    @Override // def.buc
    public void a(jp.live2d.b bVar, buh buhVar) {
        a aVar = (a) buhVar;
        if (this.c.a(bVar)) {
            int c = c();
            boolean[] zArr = e;
            zArr[0] = false;
            bvn.a(bVar, this.c, zArr, c, this.d, aVar.dMv, 0, 2);
            buhVar.b(zArr[0]);
            a(bVar, this.c, buhVar, zArr);
        }
    }

    @Override // def.buc
    public void a(jp.live2d.b bVar, buh buhVar, float[] fArr, float[] fArr2, int i, int i2, int i3) {
        if (!Live2D.dLC) {
            b(bVar, buhVar, fArr, fArr2, i, i2, i3);
        } else {
            a aVar = (a) buhVar;
            a(fArr, fArr2, i, i2, i3, aVar.c != null ? aVar.c : aVar.dMv, this.a, this.b);
        }
    }

    @Override // def.buc
    public int b() {
        return 2;
    }

    @Override // def.buc
    public void b(jp.live2d.b bVar, buh buhVar) {
        a aVar = (a) buhVar;
        aVar.a(true);
        if (!f()) {
            aVar.bz(aVar.aLy());
            return;
        }
        buo d = d();
        if (aVar.a == -2) {
            aVar.a = bVar.d(d);
        }
        if (aVar.a >= 0) {
            buc qX = bVar.qX(aVar.a);
            buh ra = bVar.ra(aVar.a);
            if (qX != null && ra.a()) {
                aVar.a(ra.e());
                aVar.bz(ra.aLz() * aVar.aLy());
                qX.a(bVar, ra, aVar.dMv, aVar.c, c(), 0, 2);
                aVar.a(true);
                return;
            }
        } else if (Live2D.dLw) {
            bvi.error("Not supported base :: %s", d);
        }
        aVar.a(false);
    }

    public void b(jp.live2d.b bVar, buh buhVar, float[] fArr, float[] fArr2, int i, int i2, int i3) {
        float f;
        int i4;
        float f2;
        int i5;
        a aVar = (a) buhVar;
        int i6 = this.a;
        int i7 = this.b;
        int i8 = i * i3;
        float[] fArr3 = aVar.c != null ? aVar.c : aVar.dMv;
        int i9 = i2;
        while (i9 < i8) {
            if (Live2D.dLB) {
                float f3 = fArr[i9];
                float f4 = fArr[i9 + 1];
                if (f3 < 0.0f) {
                    f3 = 0.0f;
                } else if (f3 > 1.0f) {
                    f3 = 1.0f;
                }
                if (f4 < 0.0f) {
                    f4 = 0.0f;
                } else if (f4 > 1.0f) {
                    f4 = 1.0f;
                }
                float f5 = f3 * i6;
                f = f4 * i7;
                i4 = (int) f5;
                i5 = (int) f;
                int i10 = i6 - 1;
                if (i4 > i10) {
                    i4 = i10;
                }
                int i11 = i7 - 1;
                if (i5 > i11) {
                    i5 = i11;
                }
                f2 = f5 - i4;
            } else {
                float f6 = fArr[i9] * i6;
                f = fArr[i9 + 1] * i7;
                i4 = (int) f6;
                f2 = f6 - i4;
                i5 = (int) f;
            }
            float f7 = f - i5;
            int i12 = (i4 + (i5 * (i6 + 1))) * 2;
            if (f2 + f7 < 1.0f) {
                float f8 = (1.0f - f2) - f7;
                int i13 = ((i6 + 1) * 2) + i12;
                fArr2[i9] = (fArr3[i12] * f8) + (fArr3[i12 + 2] * f2) + (fArr3[i13] * f7);
                fArr2[i9 + 1] = (fArr3[i12 + 1] * f8) + (fArr3[i12 + 3] * f2) + (fArr3[i13 + 1] * f7);
            } else {
                int i14 = ((i6 + 1) * 2) + i12;
                float f9 = (f2 - 1.0f) + f7;
                float f10 = 1.0f - f2;
                float f11 = 1.0f - f7;
                fArr2[i9] = (fArr3[i14 + 2] * f9) + (fArr3[i14] * f10) + (fArr3[i12 + 2] * f11);
                fArr2[i9 + 1] = (fArr3[i14 + 3] * f9) + (fArr3[i14 + 1] * f10) + (fArr3[i12 + 3] * f11);
            }
            i9 += i3;
        }
    }

    public int c() {
        return (this.a + 1) * (this.b + 1);
    }

    @Override // def.buc, def.buv
    public void readV2(but butVar) {
        super.readV2(butVar);
        this.b = butVar.e();
        this.a = butVar.e();
        this.c = (bvb) butVar.aLO();
        this.d = (ArrayList) butVar.aLO();
        super.a(butVar);
    }
}
