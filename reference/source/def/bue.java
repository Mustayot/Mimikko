/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bue
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bue.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;
import jp.live2d.Live2D;

/* loaded from: classes3.dex */
public class bue extends buc {
    bvb a = null;
    ArrayList b = null;
    static final /* synthetic */ boolean j = !bue.class.desiredAssertionStatus();
    static float[] c = new float[2];
    static float[] d = new float[2];
    static float[] e = new float[2];
    static float[] f = new float[2];
    static float[] g = new float[2];
    static float[] h = new float[2];
    static boolean[] i = new boolean[1];

    public class a extends buh {
        int a;
        bud dMs;
        bud dMt;

        a(bue bueVar) {
            super(bueVar);
            this.a = -2;
            this.dMs = null;
            this.dMt = null;
        }
    }

    @Override // def.buc
    public buh a(jp.live2d.b bVar) {
        a aVar = new a(this);
        aVar.dMs = new bud();
        if (f()) {
            aVar.dMt = new bud();
        }
        return aVar;
    }

    public void a() {
        this.a = new bvb();
        this.a.a();
        this.b = new ArrayList();
    }

    void a(jp.live2d.b bVar, buc bucVar, buh buhVar, float[] fArr, float[] fArr2, float[] fArr3) {
        if (!j && bucVar != buhVar.aLx()) {
            throw new AssertionError();
        }
        float[] fArr4 = f;
        f[0] = fArr[0];
        f[1] = fArr[1];
        bucVar.a(bVar, buhVar, fArr4, fArr4, 1, 0, 2);
        float[] fArr5 = g;
        float[] fArr6 = h;
        float f2 = 1.0f;
        int i2 = 0;
        for (int i3 = 10; i2 < i3; i3 = 10) {
            fArr6[0] = fArr[0] + (fArr2[0] * f2);
            fArr6[1] = fArr[1] + (fArr2[1] * f2);
            float f3 = f2;
            int i4 = i2;
            bucVar.a(bVar, buhVar, fArr6, fArr5, 1, 0, 2);
            fArr5[0] = fArr5[0] - fArr4[0];
            fArr5[1] = fArr5[1] - fArr4[1];
            if (fArr5[0] != 0.0f || fArr5[1] != 0.0f) {
                fArr3[0] = fArr5[0];
                fArr3[1] = fArr5[1];
                return;
            }
            fArr6[0] = fArr[0] - (f3 * fArr2[0]);
            fArr6[1] = fArr[1] - (f3 * fArr2[1]);
            bucVar.a(bVar, buhVar, fArr6, fArr5, 1, 0, 2);
            fArr5[0] = fArr5[0] - fArr4[0];
            fArr5[1] = fArr5[1] - fArr4[1];
            if (fArr5[0] != 0.0f || fArr5[1] != 0.0f) {
                fArr5[0] = -fArr5[0];
                fArr5[0] = -fArr5[0];
                fArr3[0] = fArr5[0];
                fArr3[1] = fArr5[1];
                return;
            }
            double d2 = f3;
            Double.isNaN(d2);
            f2 = (float) (d2 * 0.1d);
            i2 = i4 + 1;
        }
        if (Live2D.dLw) {
            System.out.printf("failed to transform BDAffine＼n", new Object[0]);
        }
    }

    @Override // def.buc
    public void a(jp.live2d.b bVar, buh buhVar) {
        short[] sArr;
        a aVar;
        bue bueVar;
        if (!j && this != buhVar.aLx()) {
            throw new AssertionError();
        }
        a aVar2 = (a) buhVar;
        if (this.a.a(bVar)) {
            boolean[] zArr = i;
            zArr[0] = false;
            int a2 = this.a.a(bVar, zArr);
            buhVar.b(zArr[0]);
            a(bVar, this.a, buhVar, zArr);
            short[] aLt = bVar.aLt();
            float[] aLu = bVar.aLu();
            this.a.a(aLt, aLu, a2);
            if (a2 <= 0) {
                aVar2.dMs.a((bud) this.b.get(aLt[0]));
            } else if (a2 == 1) {
                bud budVar = (bud) this.b.get(aLt[0]);
                bud budVar2 = (bud) this.b.get(aLt[1]);
                float f2 = aLu[0];
                aVar2.dMs.a = budVar.a + ((budVar2.a - budVar.a) * f2);
                aVar2.dMs.b = budVar.b + ((budVar2.b - budVar.b) * f2);
                aVar2.dMs.c = budVar.c + ((budVar2.c - budVar.c) * f2);
                aVar2.dMs.d = budVar.d + ((budVar2.d - budVar.d) * f2);
                aVar2.dMs.e = budVar.e + ((budVar2.e - budVar.e) * f2);
            } else {
                if (a2 != 2) {
                    if (a2 == 3) {
                        bud budVar3 = (bud) this.b.get(aLt[0]);
                        bud budVar4 = (bud) this.b.get(aLt[1]);
                        bud budVar5 = (bud) this.b.get(aLt[2]);
                        bud budVar6 = (bud) this.b.get(aLt[3]);
                        bud budVar7 = (bud) this.b.get(aLt[4]);
                        bud budVar8 = (bud) this.b.get(aLt[5]);
                        bud budVar9 = (bud) this.b.get(aLt[6]);
                        bud budVar10 = (bud) this.b.get(aLt[7]);
                        float f3 = aLu[0];
                        float f4 = aLu[1];
                        float f5 = aLu[2];
                        sArr = aLt;
                        float f6 = budVar3.a + ((budVar4.a - budVar3.a) * f3);
                        float f7 = budVar5.a + ((budVar6.a - budVar5.a) * f3);
                        float f8 = budVar7.a + ((budVar8.a - budVar7.a) * f3);
                        float f9 = 1.0f - f5;
                        aVar2.dMs.a = ((f6 + ((f7 - f6) * f4)) * f9) + ((f8 + (((budVar9.a + ((budVar10.a - budVar9.a) * f3)) - f8) * f4)) * f5);
                        float f10 = budVar3.b + ((budVar4.b - budVar3.b) * f3);
                        float f11 = budVar5.b + ((budVar6.b - budVar5.b) * f3);
                        float f12 = budVar7.b + ((budVar8.b - budVar7.b) * f3);
                        aVar2.dMs.b = ((f10 + ((f11 - f10) * f4)) * f9) + ((f12 + (((budVar9.b + ((budVar10.b - budVar9.b) * f3)) - f12) * f4)) * f5);
                        float f13 = budVar3.c + ((budVar4.c - budVar3.c) * f3);
                        float f14 = budVar5.c + ((budVar6.c - budVar5.c) * f3);
                        float f15 = budVar7.c + ((budVar8.c - budVar7.c) * f3);
                        aVar2.dMs.c = ((f13 + ((f14 - f13) * f4)) * f9) + ((f15 + (((budVar9.c + ((budVar10.c - budVar9.c) * f3)) - f15) * f4)) * f5);
                        float f16 = budVar3.d + ((budVar4.d - budVar3.d) * f3);
                        float f17 = budVar5.d + ((budVar6.d - budVar5.d) * f3);
                        float f18 = budVar7.d + ((budVar8.d - budVar7.d) * f3);
                        aVar2.dMs.d = ((f16 + ((f17 - f16) * f4)) * f9) + ((f18 + (((budVar9.d + ((budVar10.d - budVar9.d) * f3)) - f18) * f4)) * f5);
                        float f19 = budVar3.e + ((budVar4.e - budVar3.e) * f3);
                        float f20 = budVar5.e + ((budVar6.e - budVar5.e) * f3);
                        float f21 = budVar7.e + ((budVar8.e - budVar7.e) * f3);
                        aVar2.dMs.e = (f9 * (f19 + ((f20 - f19) * f4))) + (f5 * (f21 + (((budVar9.e + ((budVar10.e - budVar9.e) * f3)) - f21) * f4)));
                        aVar = aVar2;
                    } else {
                        sArr = aLt;
                        if (a2 == 4) {
                            bud budVar11 = (bud) this.b.get(sArr[0]);
                            bud budVar12 = (bud) this.b.get(sArr[1]);
                            bud budVar13 = (bud) this.b.get(sArr[2]);
                            bud budVar14 = (bud) this.b.get(sArr[3]);
                            bud budVar15 = (bud) this.b.get(sArr[4]);
                            bud budVar16 = (bud) this.b.get(sArr[5]);
                            bud budVar17 = (bud) this.b.get(sArr[6]);
                            bud budVar18 = (bud) this.b.get(sArr[7]);
                            bud budVar19 = (bud) this.b.get(sArr[8]);
                            bud budVar20 = (bud) this.b.get(sArr[9]);
                            bud budVar21 = (bud) this.b.get(sArr[10]);
                            bud budVar22 = (bud) this.b.get(sArr[11]);
                            bud budVar23 = (bud) this.b.get(sArr[12]);
                            bud budVar24 = (bud) this.b.get(sArr[13]);
                            bud budVar25 = (bud) this.b.get(sArr[14]);
                            bud budVar26 = (bud) this.b.get(sArr[15]);
                            float f22 = aLu[0];
                            float f23 = aLu[1];
                            float f24 = aLu[2];
                            float f25 = aLu[3];
                            float f26 = budVar11.a + ((budVar12.a - budVar11.a) * f22);
                            float f27 = budVar13.a + ((budVar14.a - budVar13.a) * f22);
                            float f28 = budVar15.a + ((budVar16.a - budVar15.a) * f22);
                            float f29 = budVar17.a + ((budVar18.a - budVar17.a) * f22);
                            float f30 = budVar19.a + ((budVar20.a - budVar19.a) * f22);
                            float f31 = budVar21.a + ((budVar22.a - budVar21.a) * f22);
                            float f32 = budVar23.a + ((budVar24.a - budVar23.a) * f22);
                            float f33 = budVar25.a + ((budVar26.a - budVar25.a) * f22);
                            aVar = aVar2;
                            float f34 = 1.0f - f25;
                            float f35 = 1.0f - f24;
                            aVar.dMs.a = ((((f26 + ((f27 - f26) * f23)) * f35) + ((f28 + ((f29 - f28) * f23)) * f24)) * f34) + (f25 * (((f30 + ((f31 - f30) * f23)) * f35) + ((f32 + ((f33 - f32) * f23)) * f24)));
                            float f36 = budVar11.b + ((budVar12.b - budVar11.b) * f22);
                            float f37 = budVar13.b + ((budVar14.b - budVar13.b) * f22);
                            float f38 = budVar15.b + ((budVar16.b - budVar15.b) * f22);
                            float f39 = budVar17.b + ((budVar18.b - budVar17.b) * f22);
                            float f40 = budVar19.b + ((budVar20.b - budVar19.b) * f22);
                            float f41 = budVar21.b + ((budVar22.b - budVar21.b) * f22);
                            float f42 = budVar23.b + ((budVar24.b - budVar23.b) * f22);
                            aVar.dMs.b = ((((f36 + ((f37 - f36) * f23)) * f35) + ((f38 + ((f39 - f38) * f23)) * f24)) * f34) + (f25 * (((f40 + ((f41 - f40) * f23)) * f35) + ((f42 + (((budVar25.b + ((budVar26.b - budVar25.b) * f22)) - f42) * f23)) * f24)));
                            float f43 = budVar11.c + ((budVar12.c - budVar11.c) * f22);
                            float f44 = budVar13.c + ((budVar14.c - budVar13.c) * f22);
                            float f45 = budVar15.c + ((budVar16.c - budVar15.c) * f22);
                            float f46 = budVar17.c + ((budVar18.c - budVar17.c) * f22);
                            float f47 = budVar19.c + ((budVar20.c - budVar19.c) * f22);
                            float f48 = budVar21.c + ((budVar22.c - budVar21.c) * f22);
                            float f49 = budVar23.c + ((budVar24.c - budVar23.c) * f22);
                            aVar.dMs.c = ((((f43 + ((f44 - f43) * f23)) * f35) + ((f45 + ((f46 - f45) * f23)) * f24)) * f34) + (f25 * (((f47 + ((f48 - f47) * f23)) * f35) + ((f49 + (((budVar25.c + ((budVar26.c - budVar25.c) * f22)) - f49) * f23)) * f24)));
                            float f50 = budVar11.d + ((budVar12.d - budVar11.d) * f22);
                            float f51 = budVar13.d + ((budVar14.d - budVar13.d) * f22);
                            float f52 = budVar15.d + ((budVar16.d - budVar15.d) * f22);
                            float f53 = budVar17.d + ((budVar18.d - budVar17.d) * f22);
                            float f54 = budVar19.d + ((budVar20.d - budVar19.d) * f22);
                            float f55 = budVar21.d + ((budVar22.d - budVar21.d) * f22);
                            float f56 = budVar23.d + ((budVar24.d - budVar23.d) * f22);
                            aVar.dMs.d = ((((f50 + ((f51 - f50) * f23)) * f35) + ((f52 + ((f53 - f52) * f23)) * f24)) * f34) + (f25 * (((f54 + ((f55 - f54) * f23)) * f35) + ((f56 + (((budVar25.d + ((budVar26.d - budVar25.d) * f22)) - f56) * f23)) * f24)));
                            float f57 = budVar11.e + ((budVar12.e - budVar11.e) * f22);
                            float f58 = budVar13.e + ((budVar14.e - budVar13.e) * f22);
                            float f59 = budVar15.e + ((budVar16.e - budVar15.e) * f22);
                            float f60 = budVar17.e + ((budVar18.e - budVar17.e) * f22);
                            float f61 = budVar19.e + ((budVar20.e - budVar19.e) * f22);
                            float f62 = budVar21.e + ((budVar22.e - budVar21.e) * f22);
                            float f63 = budVar23.e + ((budVar24.e - budVar23.e) * f22);
                            aVar.dMs.e = (f34 * (((f57 + ((f58 - f57) * f23)) * f35) + ((f59 + ((f60 - f59) * f23)) * f24))) + (f25 * ((f35 * (f61 + ((f62 - f61) * f23))) + (f24 * (f63 + (((budVar25.e + ((budVar26.e - budVar25.e) * f22)) - f63) * f23)))));
                        } else {
                            aVar = aVar2;
                            int pow = (int) Math.pow(2.0d, a2);
                            float[] fArr = new float[pow];
                            for (int i2 = 0; i2 < pow; i2++) {
                                int i3 = i2;
                                float f64 = 1.0f;
                                for (int i4 = 0; i4 < a2; i4++) {
                                    f64 *= i3 % 2 == 0 ? 1.0f - aLu[i4] : aLu[i4];
                                    i3 /= 2;
                                }
                                fArr[i2] = f64;
                            }
                            bud[] budVarArr = new bud[pow];
                            for (int i5 = 0; i5 < pow; i5++) {
                                budVarArr[i5] = (bud) this.b.get(sArr[i5]);
                            }
                            float f65 = 0.0f;
                            float f66 = 0.0f;
                            float f67 = 0.0f;
                            float f68 = 0.0f;
                            float f69 = 0.0f;
                            for (int i6 = 0; i6 < pow; i6++) {
                                f65 += fArr[i6] * budVarArr[i6].a;
                                f66 += fArr[i6] * budVarArr[i6].b;
                                f67 += fArr[i6] * budVarArr[i6].c;
                                f68 += fArr[i6] * budVarArr[i6].d;
                                f69 += fArr[i6] * budVarArr[i6].e;
                            }
                            aVar.dMs.a = f65;
                            aVar.dMs.b = f66;
                            aVar.dMs.c = f67;
                            aVar.dMs.d = f68;
                            aVar.dMs.e = f69;
                        }
                    }
                    bueVar = this;
                    bud budVar27 = (bud) bueVar.b.get(sArr[0]);
                    aVar.dMs.f = budVar27.f;
                    aVar.dMs.g = budVar27.g;
                }
                bud budVar28 = (bud) this.b.get(aLt[0]);
                bud budVar29 = (bud) this.b.get(aLt[1]);
                bud budVar30 = (bud) this.b.get(aLt[2]);
                bud budVar31 = (bud) this.b.get(aLt[3]);
                float f70 = aLu[0];
                float f71 = aLu[1];
                float f72 = budVar28.a + ((budVar29.a - budVar28.a) * f70);
                aVar2.dMs.a = f72 + (((budVar30.a + ((budVar31.a - budVar30.a) * f70)) - f72) * f71);
                float f73 = budVar28.b + ((budVar29.b - budVar28.b) * f70);
                aVar2.dMs.b = f73 + (((budVar30.b + ((budVar31.b - budVar30.b) * f70)) - f73) * f71);
                float f74 = budVar28.c + ((budVar29.c - budVar28.c) * f70);
                aVar2.dMs.c = f74 + (((budVar30.c + ((budVar31.c - budVar30.c) * f70)) - f74) * f71);
                float f75 = budVar28.d + ((budVar29.d - budVar28.d) * f70);
                aVar2.dMs.d = f75 + (((budVar30.d + ((budVar31.d - budVar30.d) * f70)) - f75) * f71);
                float f76 = budVar28.e + ((budVar29.e - budVar28.e) * f70);
                aVar2.dMs.e = f76 + (((budVar30.e + ((budVar31.e - budVar30.e) * f70)) - f76) * f71);
            }
            bueVar = this;
            sArr = aLt;
            aVar = aVar2;
            bud budVar272 = (bud) bueVar.b.get(sArr[0]);
            aVar.dMs.f = budVar272.f;
            aVar.dMs.g = budVar272.g;
        }
    }

    @Override // def.buc
    public void a(jp.live2d.b bVar, buh buhVar, float[] fArr, float[] fArr2, int i2, int i3, int i4) {
        if (!j && this != buhVar.aLx()) {
            throw new AssertionError();
        }
        a aVar = (a) buhVar;
        bud budVar = aVar.dMt != null ? aVar.dMt : aVar.dMs;
        float sin = (float) Math.sin(bvk.b * budVar.e);
        float cos = (float) Math.cos(bvk.b * budVar.e);
        float e2 = aVar.e();
        float f2 = budVar.f ? -1 : 1;
        float f3 = budVar.g ? -1 : 1;
        float f4 = cos * e2;
        float f5 = f4 * f2;
        float f6 = (-sin) * e2 * f3;
        float f7 = sin * e2 * f2;
        float f8 = f4 * f3;
        float f9 = budVar.a;
        float f10 = budVar.b;
        int i5 = i2 * i4;
        int i6 = i3;
        while (i6 < i5) {
            float f11 = fArr[i6];
            int i7 = i6 + 1;
            float f12 = fArr[i7];
            fArr2[i6] = (f5 * f11) + (f6 * f12) + f9;
            fArr2[i7] = (f11 * f7) + (f12 * f8) + f10;
            i6 += i4;
        }
    }

    @Override // def.buc
    public int b() {
        return 1;
    }

    @Override // def.buc
    public void b(jp.live2d.b bVar, buh buhVar) {
        if (!j && this != buhVar.aLx()) {
            throw new AssertionError();
        }
        a aVar = (a) buhVar;
        aVar.a(true);
        if (!f()) {
            aVar.a(aVar.dMs.c);
            aVar.bz(aVar.aLy());
            return;
        }
        buo d2 = d();
        if (aVar.a == -2) {
            aVar.a = bVar.d(d2);
        }
        if (aVar.a >= 0) {
            buc qX = bVar.qX(aVar.a);
            if (qX != null) {
                buh ra = bVar.ra(aVar.a);
                float[] fArr = c;
                fArr[0] = aVar.dMs.a;
                fArr[1] = aVar.dMs.b;
                float[] fArr2 = d;
                fArr2[0] = 0.0f;
                fArr2[1] = -0.1f;
                int b = ra.aLx().b();
                if (b == 1 || (b == 2 && bVar.aLv().booleanValue())) {
                    fArr2[1] = -10.0f;
                } else {
                    fArr2[1] = -0.1f;
                }
                float[] fArr3 = e;
                a(bVar, qX, ra, fArr, fArr2, fArr3);
                float a2 = (float) bvk.a(fArr2, fArr3);
                qX.a(bVar, ra, fArr, fArr, 1, 0, 2);
                aVar.dMt.a = fArr[0];
                aVar.dMt.b = fArr[1];
                aVar.dMt.c = aVar.dMs.c;
                aVar.dMt.d = aVar.dMs.d;
                aVar.dMt.e = aVar.dMs.e - (a2 * bvk.d);
                aVar.a(ra.e() * aVar.dMt.c);
                aVar.bz(ra.aLz() * aVar.aLy());
                aVar.dMt.f = aVar.dMs.f;
                aVar.dMt.g = aVar.dMs.g;
                aVar.a(ra.a());
                return;
            }
        } else if (Live2D.dLw) {
            bvi.error("Not supported base :: %s", d2);
        }
        aVar.a(false);
    }

    @Override // def.buc, def.buv
    public void readV2(but butVar) {
        super.readV2(butVar);
        this.a = (bvb) butVar.aLO();
        this.b = (ArrayList) butVar.aLO();
        super.a(butVar);
    }
}
