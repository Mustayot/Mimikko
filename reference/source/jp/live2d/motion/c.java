package jp.live2d.motion;

import def.bvp;
import java.util.ArrayList;
import jp.live2d.ALive2DModel;
import jp.live2d.motion.d;

/* loaded from: classes2.dex */
public class c extends jp.live2d.motion.a {
    static transient b dMK = new b();
    static final String e = "VISIBLE:";
    static final String f = "LAYOUT:";
    static int m = 0;
    static final int o = 1;
    ArrayList g = new ArrayList();
    float h;
    int i;
    int j;
    boolean k;
    int l;

    static class a {
        public static final int a = 0;
        public static final int b = 1;
        public static final int c = 100;
        public static final int d = 101;
        public static final int e = 102;
        public static final int f = 103;
        public static final int g = 104;
        public static final int h = 105;
        float[] dML;
        String i = null;
        int k;
    }

    static class b {
        float[] dMJ = new float[100];
        int b = 0;

        b() {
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

    public c() {
        int i = m;
        m = i + 1;
        this.l = i;
        this.h = 30.0f;
        this.i = 0;
        this.k = true;
        this.j = -1;
        aLQ();
    }

    /* JADX WARN: Removed duplicated region for block: B:102:0x0187  */
    /* JADX WARN: Removed duplicated region for block: B:119:0x01c5  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x01c9 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x01b9 A[EDGE_INSN: B:128:0x01b9->B:117:0x01b9 BREAK  A[LOOP:6: B:101:0x0184->B:114:0x01b7], SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static c ai(byte[] bArr) {
        String str;
        int i;
        int i2;
        int i3;
        c cVar = new c();
        int[] iArr = new int[1];
        int length = bArr.length;
        cVar.i = 0;
        int i4 = 0;
        while (i4 < length) {
            char c = (char) (bArr[i4] & com.liulishuo.filedownloader.model.b.bAr);
            if (c != '\n' && c != '\r') {
                if (c == '#') {
                    while (i4 < length && bArr[i4] != 10 && bArr[i4] != 13) {
                        i4++;
                    }
                } else {
                    int i5 = -1;
                    if (c == '$') {
                        int i6 = i4;
                        while (i6 < length) {
                            char c2 = (char) (bArr[i6] & com.liulishuo.filedownloader.model.b.bAr);
                            if (c2 == '\r' || c2 == '\n') {
                                break;
                            }
                            if (c2 == '=') {
                                i3 = i6;
                                break;
                            }
                            i6++;
                        }
                        i3 = -1;
                        if (i3 >= 0) {
                            boolean z = i3 == i4 + 4 && bArr[i4 + 1] == 102 && bArr[i4 + 2] == 112 && bArr[i4 + 3] == 115;
                            int i7 = i3 + 1;
                            while (i7 < length) {
                                char c3 = (char) (bArr[i7] & com.liulishuo.filedownloader.model.b.bAr);
                                if (c3 == '\r' || c3 == '\n') {
                                    break;
                                }
                                if (c3 != ',' && c3 != ' ' && c3 != '\t') {
                                    float e2 = (float) bvp.e(bArr, length, i7, iArr);
                                    if (iArr[0] > 0 && z && 5.0f < e2 && e2 < 121.0f) {
                                        cVar.h = e2;
                                    }
                                    i7 = iArr[0];
                                }
                                i7++;
                            }
                            i4 = i7;
                        } else {
                            i4 = i6;
                        }
                        while (i4 < length && bArr[i4] != 10 && bArr[i4] != 13) {
                            i4++;
                        }
                    } else if (('a' <= c && c <= 'z') || (('A' <= c && c <= 'Z') || c == '_')) {
                        int i8 = i4;
                        while (true) {
                            if (i8 >= length) {
                                break;
                            }
                            char c4 = (char) (bArr[i8] & com.liulishuo.filedownloader.model.b.bAr);
                            if (c4 == '\r' || c4 == '\n') {
                                break;
                            }
                            if (c4 == '=') {
                                i5 = i8;
                                break;
                            }
                            i8++;
                        }
                        if (i5 >= 0) {
                            a aVar = new a();
                            if (bvp.c(bArr, i4, e)) {
                                aVar.k = 1;
                                str = new String(bArr, i4, i5 - i4);
                            } else if (bvp.c(bArr, i4, f)) {
                                int i9 = i4 + 7;
                                aVar.i = new String(bArr, i9, (i5 - i4) - 7);
                                if (bvp.c(bArr, i9, "ANCHOR_X")) {
                                    aVar.k = 102;
                                } else {
                                    if (bvp.c(bArr, i9, "ANCHOR_Y")) {
                                        i = 103;
                                    } else if (bvp.c(bArr, i9, "SCALE_X")) {
                                        i = 104;
                                    } else if (bvp.c(bArr, i9, "SCALE_Y")) {
                                        i = 105;
                                    } else if (bvp.c(bArr, i9, "X")) {
                                        i = 100;
                                    } else if (bvp.c(bArr, i9, "Y")) {
                                        i = 101;
                                    }
                                    aVar.k = i;
                                }
                                cVar.g.add(aVar);
                                dMK.a();
                                i4 = i5 + 1;
                                i2 = 0;
                                while (true) {
                                    if (i4 >= length) {
                                        break;
                                    }
                                    char c5 = (char) (bArr[i4] & com.liulishuo.filedownloader.model.b.bAr);
                                    if (c5 == '\r' || c5 == '\n') {
                                        break;
                                    }
                                    if (c5 != ',' && c5 != ' ' && c5 != '\t') {
                                        float e3 = (float) bvp.e(bArr, length, i4, iArr);
                                        if (iArr[0] > 0) {
                                            dMK.a(e3);
                                            i2++;
                                            int i10 = iArr[0];
                                            if (i10 < i4) {
                                                System.out.printf("Illegal state . @Live2DMotion loadMotion()\n", new Object[0]);
                                                break;
                                            }
                                            i4 = i10;
                                        } else {
                                            continue;
                                        }
                                    }
                                    i4++;
                                }
                                aVar.dML = dMK.b();
                                if (i2 <= cVar.i) {
                                    cVar.i = i2;
                                }
                            } else {
                                aVar.k = 0;
                                str = new String(bArr, i4, i5 - i4);
                            }
                            aVar.i = str;
                            cVar.g.add(aVar);
                            dMK.a();
                            i4 = i5 + 1;
                            i2 = 0;
                            while (true) {
                                if (i4 >= length) {
                                }
                                i4++;
                            }
                            aVar.dML = dMK.b();
                            if (i2 <= cVar.i) {
                            }
                        } else {
                            i4 = i8;
                        }
                    }
                }
            }
            i4++;
        }
        cVar.j = (int) ((cVar.i * 1000) / cVar.h);
        return cVar;
    }

    @Override // jp.live2d.motion.a
    public void a(ALive2DModel aLive2DModel, long j, float f2, d.a aVar) {
        float f3 = ((j - aVar.d) * this.h) / 1000.0f;
        int i = (int) f3;
        float f4 = f3 - i;
        for (int i2 = 0; i2 < this.g.size(); i2++) {
            a aVar2 = (a) this.g.get(i2);
            int length = aVar2.dML.length;
            String str = aVar2.i;
            if (aVar2.k == 1) {
                aLive2DModel.d(str, aVar2.dML[i >= length ? length - 1 : i]);
            } else if (100 > aVar2.k || aVar2.k > 105) {
                float mG = aLive2DModel.mG(str);
                float f5 = aVar2.dML[i >= length ? length - 1 : i];
                float[] fArr = aVar2.dML;
                int i3 = i + 1;
                if (i3 >= length) {
                    i3 = length - 1;
                }
                aLive2DModel.d(str, mG + (((f5 + ((fArr[i3] - f5) * f4)) - mG) * f2));
            }
        }
        if (i >= this.i) {
            if (!this.k) {
                aVar.c = true;
            } else {
                aVar.d = j;
                aVar.e = j;
            }
        }
    }

    @Override // jp.live2d.motion.a
    public int aLU() {
        return this.j;
    }

    public void dump() {
        for (int i = 0; i < this.g.size(); i++) {
            a aVar = (a) this.g.get(i);
            System.out.printf("paramID[%s] [%d]. ", aVar.i, Integer.valueOf(aVar.dML.length));
            for (int i2 = 0; i2 < aVar.dML.length && i2 < 10; i2++) {
                System.out.printf("%5.2f ,", Float.valueOf(aVar.dML[i2]));
            }
            System.out.printf("\n", new Object[0]);
        }
    }

    public boolean isLoop() {
        return this.k;
    }

    public void setLoop(boolean z) {
        this.k = z;
    }
}
