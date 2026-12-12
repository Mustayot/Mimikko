package jp.live2d.motion;

import def.bvj;
import def.bvo;
import def.bvp;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import jp.live2d.ALive2DModel;
import jp.live2d.motion.d;

/* loaded from: classes2.dex */
public class b extends jp.live2d.motion.a {
    static transient C0153b dMI = new C0153b();
    static final String e = "VISIBLE:";
    static final String f = "LAYOUT:";
    static int o = 0;
    static final int q = 1;
    float dMH;
    ArrayList g = new ArrayList();
    float h;
    int i;
    int j;
    int k;
    boolean l;
    int m;

    static class a {
        public static final int a = 0;
        public static final int b = 1;
        public static final int c = 2;
        public static final int d = 3;
        public static final int e = 100;
        public static final int f = 101;
        public static final int g = 102;
        public static final int h = 103;
        public static final int i = 104;
        public static final int j = 105;
        float[] Xo;
        int m;
        String k = null;
        int n = -1;
        int o = -1;
    }

    /* renamed from: jp.live2d.motion.b$b, reason: collision with other inner class name */
    static class C0153b {
        float[] dMJ = new float[100];
        int b = 0;

        C0153b() {
        }

        void a() {
            this.b = 0;
        }

        void a(float f) {
            if (this.dMJ.length <= this.b) {
                float[] fArr = new float[this.b * 2];
                System.arraycopy(this.dMJ, 0, fArr, 0, this.b);
                this.dMJ = fArr;
            }
            float[] fArr2 = this.dMJ;
            int i = this.b;
            this.b = i + 1;
            fArr2[i] = f;
        }

        float[] b() {
            float[] fArr = new float[this.b];
            System.arraycopy(this.dMJ, 0, fArr, 0, this.b);
            return fArr;
        }
    }

    public b() {
        int i = o;
        o = i + 1;
        this.m = i;
        this.h = 30.0f;
        this.i = 0;
        this.l = false;
        this.k = -1;
        this.dMH = 0.0f;
    }

    public static b H(InputStream inputStream) {
        return ah(bvj.I(inputStream));
    }

    /* JADX WARN: Removed duplicated region for block: B:152:0x02ae  */
    /* JADX WARN: Removed duplicated region for block: B:173:0x02f8  */
    /* JADX WARN: Removed duplicated region for block: B:180:0x02ec A[EDGE_INSN: B:180:0x02ec->B:171:0x02ec BREAK  A[LOOP:6: B:151:0x02ab->B:168:0x02e9], SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static b ah(byte[] bArr) {
        String str;
        int i;
        int i2;
        int i3;
        char c;
        b bVar = new b();
        HashMap hashMap = new HashMap();
        HashMap hashMap2 = new HashMap();
        int i4 = 1;
        int[] iArr = new int[1];
        int length = bArr.length;
        bVar.i = 0;
        int i5 = 0;
        while (i5 < length) {
            char c2 = (char) (bArr[i5] & com.liulishuo.filedownloader.model.b.bAr);
            char c3 = '\n';
            if (c2 != '\n') {
                char c4 = '\r';
                if (c2 != '\r') {
                    if (c2 == '#') {
                        while (i5 < length && bArr[i5] != 10 && bArr[i5] != 13) {
                            i5++;
                        }
                        i5 += i4;
                    } else {
                        int i6 = -1;
                        if (c2 == '$') {
                            int i7 = i5;
                            int i8 = -1;
                            while (i7 < length && (c = (char) (bArr[i7] & com.liulishuo.filedownloader.model.b.bAr)) != '\r' && c != '\n') {
                                if (c != ':') {
                                    if (c == '=') {
                                        i3 = i7;
                                        break;
                                    }
                                } else {
                                    i8 = i7 + 1;
                                }
                                i7++;
                            }
                            i3 = -1;
                            if (i3 >= 0) {
                                int i9 = i3 + 1;
                                float f2 = -1.0f;
                                while (i9 < length) {
                                    char c5 = (char) (bArr[i9] & com.liulishuo.filedownloader.model.b.bAr);
                                    if (c5 == c4 || c5 == c3) {
                                        break;
                                    }
                                    if (c5 != ',' && c5 != ' ' && c5 != '\t') {
                                        float e2 = (float) bvp.e(bArr, length, i9, iArr);
                                        if (iArr[0] > 0) {
                                            f2 = e2;
                                        }
                                        i9 = iArr[0] - i4;
                                    }
                                    i9 += i4;
                                    c3 = '\n';
                                    c4 = '\r';
                                }
                                int i10 = i5 + 4;
                                if (i3 == i10 && bArr[i5 + 1] == 102 && bArr[i5 + 2] == 112 && bArr[i5 + 3] == 115 && 5.0f < f2 && f2 < 121.0f) {
                                    bVar.h = f2;
                                }
                                int i11 = i5 + 1;
                                if (bArr[i11] == 102 && bArr[i5 + 2] == 97 && bArr[i5 + 3] == 100 && bArr[i10] == 101 && bArr[i5 + 5] == 105 && bArr[i5 + 6] == 110) {
                                    int i12 = i5 + 7;
                                    if (bArr[i12] == 61) {
                                        if (0.0f <= f2) {
                                            bVar.a = (int) f2;
                                        }
                                    } else if (bArr[i12] == 58) {
                                        hashMap.put(new String(bArr, i8, i3 - i8), Integer.valueOf((int) f2));
                                    }
                                }
                                if (bArr[i11] == 102 && bArr[i5 + 2] == 97 && bArr[i5 + 3] == 100 && bArr[i10] == 101 && bArr[i5 + 5] == 111 && bArr[i5 + 6] == 117 && bArr[i5 + 7] == 116) {
                                    int i13 = i5 + 8;
                                    if (bArr[i13] == 61) {
                                        if (0.0f <= f2) {
                                            bVar.b = (int) f2;
                                        }
                                    } else if (bArr[i13] == 58) {
                                        hashMap2.put(new String(bArr, i8, i3 - i8), Integer.valueOf((int) f2));
                                    }
                                }
                                i5 = iArr[0] - 1;
                            } else {
                                i5 = i7;
                            }
                            while (i5 < length && bArr[i5] != 10 && bArr[i5] != 13) {
                                i5++;
                            }
                        } else if (('a' <= c2 && c2 <= 'z') || (('A' <= c2 && c2 <= 'Z') || c2 == '_')) {
                            int i14 = i5;
                            while (true) {
                                if (i14 >= length) {
                                    break;
                                }
                                char c6 = (char) (bArr[i14] & com.liulishuo.filedownloader.model.b.bAr);
                                if (c6 == '\r' || c6 == '\n') {
                                    break;
                                }
                                if (c6 == '=') {
                                    i6 = i14;
                                    break;
                                }
                                i14++;
                            }
                            if (i6 >= 0) {
                                a aVar = new a();
                                if (bvp.c(bArr, i5, e)) {
                                    aVar.m = 1;
                                    str = new String(bArr, i5, i6 - i5);
                                } else if (bvp.c(bArr, i5, f)) {
                                    int i15 = i5 + 7;
                                    aVar.k = new String(bArr, i15, (i6 - i5) - 7);
                                    if (bvp.c(bArr, i15, "ANCHOR_X")) {
                                        i = 102;
                                    } else if (bvp.c(bArr, i15, "ANCHOR_Y")) {
                                        i = 103;
                                    } else if (bvp.c(bArr, i15, "SCALE_X")) {
                                        i = 104;
                                    } else if (bvp.c(bArr, i15, "SCALE_Y")) {
                                        i = 105;
                                    } else if (bvp.c(bArr, i15, "X")) {
                                        i = 100;
                                    } else {
                                        if (bvp.c(bArr, i15, "Y")) {
                                            i = 101;
                                        }
                                        bVar.g.add(aVar);
                                        dMI.a();
                                        i5 = i6 + 1;
                                        i2 = 0;
                                        while (true) {
                                            if (i5 >= length) {
                                                break;
                                            }
                                            char c7 = (char) (bArr[i5] & com.liulishuo.filedownloader.model.b.bAr);
                                            if (c7 == '\r' || c7 == '\n') {
                                                break;
                                            }
                                            if (c7 != ',' && c7 != ' ' && c7 != '\t') {
                                                float e3 = (float) bvp.e(bArr, length, i5, iArr);
                                                if (iArr[0] > 0) {
                                                    dMI.a(e3);
                                                    i2++;
                                                    int i16 = iArr[0];
                                                    if (i16 < i5) {
                                                        System.out.printf("Illegal state . @Live2DMotion loadMotion()\n", new Object[0]);
                                                        break;
                                                    }
                                                    i5 = i16 - 1;
                                                } else {
                                                    continue;
                                                }
                                            }
                                            i5++;
                                        }
                                        aVar.Xo = dMI.b();
                                        if (i2 > bVar.i) {
                                            bVar.i = i2;
                                        }
                                    }
                                    aVar.m = i;
                                    bVar.g.add(aVar);
                                    dMI.a();
                                    i5 = i6 + 1;
                                    i2 = 0;
                                    while (true) {
                                        if (i5 >= length) {
                                        }
                                        i5++;
                                    }
                                    aVar.Xo = dMI.b();
                                    if (i2 > bVar.i) {
                                    }
                                } else {
                                    aVar.m = 0;
                                    str = new String(bArr, i5, i6 - i5);
                                }
                                aVar.k = str;
                                bVar.g.add(aVar);
                                dMI.a();
                                i5 = i6 + 1;
                                i2 = 0;
                                while (true) {
                                    if (i5 >= length) {
                                    }
                                    i5++;
                                }
                                aVar.Xo = dMI.b();
                                if (i2 > bVar.i) {
                                }
                            } else {
                                i5 = i14;
                            }
                        }
                    }
                }
            }
            i4 = 1;
            i5 += i4;
        }
        bVar.k = (int) ((bVar.i * 1000) / bVar.h);
        for (Map.Entry entry : hashMap.entrySet()) {
            bVar.a((String) entry.getKey(), ((Integer) entry.getValue()).intValue());
        }
        for (Map.Entry entry2 : hashMap2.entrySet()) {
            bVar.K((String) entry2.getKey(), ((Integer) entry2.getValue()).intValue());
        }
        return bVar;
    }

    void K(String str, int i) {
        for (int i2 = 0; i2 < this.g.size(); i2++) {
            a aVar = (a) this.g.get(i2);
            if (str.equals(aVar.k)) {
                aVar.o = i;
                return;
            }
        }
    }

    void a(String str, int i) {
        for (int i2 = 0; i2 < this.g.size(); i2++) {
            a aVar = (a) this.g.get(i2);
            if (str.equals(aVar.k)) {
                aVar.n = i;
                return;
            }
        }
    }

    @Override // jp.live2d.motion.a
    public void a(ALive2DModel aLive2DModel, long j, float f2, d.a aVar) {
        int i;
        long j2;
        float f3;
        float f4;
        ALive2DModel aLive2DModel2;
        ALive2DModel aLive2DModel3 = aLive2DModel;
        float f5 = ((j - aVar.d) * this.h) / 1000.0f;
        int i2 = (int) f5;
        float f6 = f5 - i2;
        int au = (int) (this.a == 0 ? 1.0f : bvo.au((j - aVar.e) / this.a));
        int au2 = (int) ((this.b == 0 || aVar.f < 0) ? 1.0f : bvo.au((aVar.f - j) / this.b));
        int i3 = 0;
        while (i3 < this.g.size()) {
            a aVar2 = (a) this.g.get(i3);
            int length = aVar2.Xo.length;
            String str = aVar2.k;
            if (aVar2.m == 1) {
                aLive2DModel3.d(str, aVar2.Xo[i2 >= length ? length - 1 : i2]);
            } else if (100 > aVar2.m || aVar2.m > 105) {
                int mH = aLive2DModel3.mH(str);
                jp.live2d.b aLj = aLive2DModel.aLj();
                float qY = (aLj.qY(mH) - aLj.qZ(mH)) * 0.4f;
                float qQ = aLj.qQ(mH);
                float f7 = aVar2.Xo[i2 >= length ? length - 1 : i2];
                i = i3;
                float[] fArr = aVar2.Xo;
                int i4 = i2 + 1;
                if (i4 >= length) {
                    i4 = length - 1;
                }
                float f8 = fArr[i4];
                if ((f7 >= f8 || f8 - f7 <= qY) && (f7 <= f8 || f7 - f8 <= qY)) {
                    f7 += (f8 - f7) * f6;
                }
                if (aVar2.n >= 0 || aVar2.o >= 0) {
                    float au3 = aVar2.n < 0 ? au : aVar2.n == 0 ? 1.0f : bvo.au((j - aVar.e) / aVar2.n);
                    if (aVar2.o < 0) {
                        f3 = au2;
                        j2 = 0;
                    } else {
                        if (aVar2.o != 0) {
                            j2 = 0;
                            if (aVar.f >= 0) {
                                f3 = bvo.au((aVar.f - j) / aVar2.o);
                            }
                        } else {
                            j2 = 0;
                        }
                        f3 = 1.0f;
                    }
                    f4 = qQ + ((f7 - qQ) * this.c * au3 * f3);
                    aLive2DModel2 = aLive2DModel;
                } else {
                    f4 = qQ + ((f7 - qQ) * f2);
                    aLive2DModel2 = aLive2DModel;
                    j2 = 0;
                }
                aLive2DModel2.d(str, f4);
                i3 = i + 1;
                aLive2DModel3 = aLive2DModel2;
            }
            aLive2DModel2 = aLive2DModel3;
            i = i3;
            j2 = 0;
            i3 = i + 1;
            aLive2DModel3 = aLive2DModel2;
        }
        if (i2 >= this.i) {
            if (this.l) {
                aVar.d = j;
                aVar.e = j;
            } else {
                aVar.c = true;
            }
        }
        this.dMH = this.c;
    }

    @Override // jp.live2d.motion.a
    public int aLU() {
        if (this.l) {
            return -1;
        }
        return this.k;
    }

    @Override // jp.live2d.motion.a
    public int aLV() {
        return this.k;
    }

    public float aLX() {
        return this.h;
    }

    public void bC(float f2) {
        this.h = f2;
    }

    public void dump() {
        for (int i = 0; i < this.g.size(); i++) {
            a aVar = (a) this.g.get(i);
            System.out.printf("paramID[%s] [%d]. ", aVar.k, Integer.valueOf(aVar.Xo.length));
            for (int i2 = 0; i2 < aVar.Xo.length && i2 < 10; i2++) {
                System.out.printf("%5.2f ,", Float.valueOf(aVar.Xo[i2]));
            }
            System.out.printf("\n", new Object[0]);
        }
    }

    public boolean isLoop() {
        return this.l;
    }

    float mQ(String str) {
        for (int i = 0; i < this.g.size(); i++) {
            if (str.equals(((a) this.g.get(i)).k)) {
                return r1.n;
            }
        }
        return -1.0f;
    }

    float mR(String str) {
        for (int i = 0; i < this.g.size(); i++) {
            if (str.equals(((a) this.g.get(i)).k)) {
                return r1.o;
            }
        }
        return -1.0f;
    }

    public void setLoop(boolean z) {
        this.l = z;
    }
}
