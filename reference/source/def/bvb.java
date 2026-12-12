/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvb
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvb.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;
import jp.live2d.Live2D;

/* loaded from: classes3.dex */
public class bvb implements buv {
    ArrayList a = null;

    public int a(jp.live2d.b bVar, boolean[] zArr) {
        float f;
        int i;
        boolean z;
        float f2;
        int size = this.a.size();
        int aLr = bVar.aLr();
        int i2 = 0;
        for (int i3 = 0; i3 < size; i3++) {
            bva bvaVar = (bva) this.a.get(i3);
            int a = bvaVar.a(aLr);
            if (a == -2) {
                a = bVar.b(bvaVar.a());
                bvaVar.a(a, aLr);
            }
            if (a < 0) {
                throw new Exception("PivotManager#calcPivotValue() :tmpParamIndex < 0 " + bvaVar.a());
            }
            float qQ = a < 0 ? 0.0f : bVar.qQ(a);
            int b = bvaVar.b();
            float[] c = bvaVar.c();
            int i4 = -1;
            if (b >= 1) {
                if (b == 1) {
                    float f3 = c[0];
                    if (f3 - 1.0E-4f >= qQ || qQ >= f3 + 1.0E-4f) {
                        zArr[0] = true;
                    }
                } else {
                    float f4 = c[0];
                    if (qQ < f4 - 1.0E-4f) {
                        zArr[0] = true;
                    } else if (qQ >= f4 + 1.0E-4f) {
                        int i5 = 1;
                        while (true) {
                            if (i5 >= b) {
                                i = i2;
                                z = false;
                                f = 0.0f;
                                break;
                            }
                            float f5 = c[i5];
                            if (qQ < f5 + 1.0E-4f) {
                                if (f5 - 1.0E-4f < qQ) {
                                    f2 = 0.0f;
                                } else {
                                    i5--;
                                    f2 = (qQ - f4) / (f5 - f4);
                                    i2++;
                                }
                                i4 = i5;
                                f = f2;
                                i = i2;
                                z = true;
                            } else {
                                i5++;
                                f4 = f5;
                            }
                        }
                        if (z) {
                            i2 = i;
                            bvaVar.b(i4);
                            bvaVar.a(f);
                        } else {
                            zArr[0] = true;
                            i4 = b - 1;
                            i2 = i;
                        }
                    }
                }
                f = 0.0f;
                i4 = 0;
                bvaVar.b(i4);
                bvaVar.a(f);
            }
            f = 0.0f;
            bvaVar.b(i4);
            bvaVar.a(f);
        }
        return i2;
    }

    public void a() {
        this.a = new ArrayList();
    }

    public void a(int i) {
        int size = this.a.size();
        int i2 = i;
        for (int i3 = 0; i3 < size; i3++) {
            bva bvaVar = (bva) this.a.get(i3);
            int b = bvaVar.b();
            int b2 = i2 % bvaVar.b();
            System.out.printf("%s[%d]=%7.2f / ", bvaVar.a(), Integer.valueOf(b2), Float.valueOf(bvaVar.c()[b2]));
            i2 /= b;
        }
        System.out.printf("\n", new Object[0]);
    }

    public void a(bur burVar, int i, float[] fArr) {
        float[] fArr2 = new float[i];
        for (int i2 = 0; i2 < i; i2++) {
            fArr2[i2] = fArr[i2];
        }
        bva bvaVar = new bva();
        bvaVar.a(burVar);
        bvaVar.a(i, fArr2);
        this.a.add(bvaVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v1, types: [int] */
    /* JADX WARN: Type inference failed for: r14v0, types: [int] */
    public void a(short[] sArr, float[] fArr, int i) {
        int i2 = 1 << i;
        if (i2 + 1 > 65) {
            System.out.printf("=================================================\n", new Object[0]);
            System.out.printf("想定サイズを超える補間回数です %d\n ", Integer.valueOf(i2));
            System.out.printf("Live2D.h / PIVOT_TABLE_SIZE を大きくして下さい\n", new Object[0]);
            System.out.printf("=================================================\n", new Object[0]);
        }
        int size = this.a.size();
        for (int i3 = 0; i3 < i2; i3++) {
            sArr[i3] = 0;
        }
        int i4 = 0;
        int i5 = 1;
        int i6 = 1;
        for (int i7 = 0; i7 < size; i7++) {
            bva bvaVar = (bva) this.a.get(i7);
            if (bvaVar.e() == 0.0f) {
                int d = bvaVar.d() * i5;
                if (d < 0 && Live2D.dLy) {
                    throw new Exception("PivotManager#calcPivotIndexies()より前に tmpPivotIndexが適切に設定されていません");
                }
                for (int i8 = 0; i8 < i2; i8++) {
                    sArr[i8] = (short) (sArr[i8] + d);
                }
            } else {
                ?? d2 = i5 * bvaVar.d();
                ?? d3 = i5 * (bvaVar.d() + 1);
                for (int i9 = 0; i9 < i2; i9++) {
                    sArr[i9] = (short) (sArr[i9] + ((i9 / i6) % 2 == 0 ? d2 : d3));
                }
                fArr[i4] = bvaVar.e();
                i6 *= 2;
                i4++;
            }
            i5 *= bvaVar.b();
        }
        sArr[i2] = cat.MAX_VALUE;
        fArr[i4] = -1.0f;
    }

    public boolean a(jp.live2d.b bVar) {
        if (bVar.aLs()) {
            return true;
        }
        int aLr = bVar.aLr();
        for (int size = this.a.size() - 1; size >= 0; size--) {
            int a = ((bva) this.a.get(size)).a(aLr);
            if (a == -2) {
                a = bVar.b(((bva) this.a.get(size)).a());
            }
            if (bVar.qW(a)) {
                return true;
            }
        }
        return false;
    }

    public int b() {
        return this.a.size();
    }

    public ArrayList c() {
        return this.a;
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.a = (ArrayList) butVar.aLO();
    }
}
