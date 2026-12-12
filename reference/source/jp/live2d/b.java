package jp.live2d;

import def.buc;
import def.buh;
import def.buj;
import def.buk;
import def.bun;
import def.buo;
import def.bup;
import def.bur;
import def.bus;
import def.buw;
import def.bux;
import def.buy;
import def.buz;
import def.bvi;
import java.util.ArrayList;
import java.util.HashMap;
import jp.live2d.ALive2DModel;
import jp.live2d.Live2D;

/* loaded from: classes2.dex */
public class b {
    static final boolean E = false;
    private static final int F = 32;
    static boolean a = true;
    static final short bhW = -1;
    static final short c = -1;
    static final boolean d = false;
    static final float dLQ = -1000000.0f;
    static final boolean e = true;
    static final float g = 1000000.0f;
    ALive2DModel dLR;
    short[] dMc;
    short[] dMd;
    short[] dMe;
    HashMap u;
    boolean h = true;
    int j = -1;
    int k = 0;
    bur[] dLS = new bur[32];
    float[] m = new float[32];
    float[] dLT = new float[32];
    float[] dLU = new float[32];
    float[] dLV = new float[32];
    float[] q = new float[32];
    boolean[] dLW = new boolean[32];
    ArrayList dLX = new ArrayList();
    ArrayList dLY = new ArrayList();
    ArrayList dLZ = new ArrayList();
    ArrayList dMa = new ArrayList();
    ArrayList dMb = new ArrayList();
    ArrayList y = new ArrayList();
    short[] dMf = new short[65];
    float[] dMg = new float[10];

    public b(ALive2DModel aLive2DModel) {
        this.dLR = aLive2DModel;
    }

    private void a() {
        this.dLX.clear();
        this.dLY.clear();
        this.dLZ.clear();
        if (this.u != null) {
            this.u.clear();
        }
        this.dMa.clear();
        this.dMb.clear();
        this.y.clear();
    }

    public void P(float f, float f2) {
        int length = this.dMc.length;
        for (int i = 0; i < length; i++) {
            short s = this.dMc[i];
            if (s != -1) {
                while (true) {
                    buj bujVar = (buj) this.dMb.get(s);
                    if (bujVar.c()) {
                        bujVar.aLA().a(this, bujVar, f);
                        f += f2;
                    }
                    short s2 = this.dMe[s];
                    if (s2 > s && s2 != -1) {
                        s = s2;
                    }
                }
            }
        }
    }

    public int a(bur burVar, float f, float f2, float f3) {
        if (this.k >= this.dLS.length) {
            int length = this.dLS.length;
            int i = length * 2;
            bur[] burVarArr = new bur[i];
            System.arraycopy(this.dLS, 0, burVarArr, 0, length);
            this.dLS = burVarArr;
            this.m = d(this.m, i);
            this.dLT = d(this.dLT, i);
            this.dLU = d(this.dLU, i);
            this.dLV = d(this.dLV, i);
            boolean[] zArr = new boolean[i];
            System.arraycopy(this.dLW, 0, zArr, 0, length);
            this.dLW = zArr;
        }
        this.dLS[this.k] = burVar;
        this.m[this.k] = f;
        this.dLT[this.k] = f;
        this.dLU[this.k] = f2;
        this.dLV[this.k] = f3;
        this.dLW[this.k] = true;
        int i2 = this.k;
        this.k = i2 + 1;
        return i2;
    }

    public int a(bus busVar) {
        for (int size = this.dLZ.size() - 1; size >= 0; size--) {
            if (this.dLZ.get(size) != null && ((bux) this.dLZ.get(size)).getPartsDataID() == busVar) {
                return size;
            }
        }
        return -1;
    }

    public void a(int i, buc bucVar) {
        this.dLX.set(i, bucVar);
    }

    public void a(bun bunVar) {
        if (this.dMc == null) {
            bvi.error("model.draw() 前に model.update() が呼ばれていない可能性があります", new Object[0]);
            return;
        }
        int length = this.dMc.length;
        bunVar.aLw();
        for (int i = 0; i < length; i++) {
            short s = this.dMc[i];
            if (s != -1) {
                while (true) {
                    buk bukVar = (buk) this.dLY.get(s);
                    buj bujVar = (buj) this.dMb.get(s);
                    if (bujVar.c()) {
                        bujVar.bEG = ((bux.a) this.y.get(bujVar.f)).aLP();
                        bukVar.a(bunVar, this, bujVar);
                    }
                    short s2 = this.dMe[s];
                    if (s2 > s && s2 != -1) {
                        s = s2;
                    }
                }
            }
        }
    }

    public void aLe() {
        int length = this.m.length;
        if (length > this.q.length) {
            length = this.q.length;
        }
        System.arraycopy(this.q, 0, this.m, 0, length);
    }

    public void aLf() {
        int length = this.m.length;
        if (length > this.q.length) {
            this.q = new float[length];
        }
        System.arraycopy(this.m, 0, this.q, 0, length);
    }

    public int aLr() {
        return this.j;
    }

    public boolean aLs() {
        return this.h;
    }

    public short[] aLt() {
        return this.dMf;
    }

    public float[] aLu() {
        return this.dMg;
    }

    public Boolean aLv() {
        Live2D.DrawMethodVersion aLq = Live2D.aLq();
        if (aLq == Live2D.DrawMethodVersion.DEFAULT_2_1) {
            return this.dLR.aLn() == ALive2DModel.ModelDrawMethodVersion.DRAW_2_0;
        }
        if (aLq == Live2D.DrawMethodVersion.DEFAULT_2_0) {
            return this.dLR.aLn() != ALive2DModel.ModelDrawMethodVersion.DRAW_2_1;
        }
        if (aLq == Live2D.DrawMethodVersion.FORCE_2_0) {
            return true;
        }
        return aLq == Live2D.DrawMethodVersion.FORCE_2_1 ? false : false;
    }

    public int b(bur burVar) {
        for (int length = this.dLS.length - 1; length >= 0; length--) {
            if (this.dLS[length] == burVar) {
                return length;
            }
        }
        return a(burVar, 0.0f, dLQ, g);
    }

    @Deprecated
    public int c(buo buoVar) {
        return d(buoVar);
    }

    public int c(bup bupVar) {
        for (int size = this.dLY.size() - 1; size >= 0; size--) {
            if (this.dLY.get(size) != null && ((buk) this.dLY.get(size)).i() == bupVar) {
                return size;
            }
        }
        return -1;
    }

    public int d(buo buoVar) {
        for (int size = this.dLX.size() - 1; size >= 0; size--) {
            if (this.dLX.get(size) != null && ((buc) this.dLX.get(size)).e() == buoVar) {
                return size;
            }
        }
        return -1;
    }

    public buk d(bup bupVar) {
        if (this.u == null) {
            this.u = new HashMap();
            int size = this.dLY.size();
            for (int i = 0; i < size; i++) {
                buk bukVar = (buk) this.dLY.get(i);
                bup i2 = bukVar.i();
                if (i2 != null) {
                    this.u.put(i2, bukVar);
                }
            }
        }
        return (buk) this.u.get(bupVar);
    }

    float[] d(float[] fArr, int i) {
        float[] fArr2 = new float[i];
        System.arraycopy(fArr, 0, fArr2, 0, fArr.length);
        return fArr2;
    }

    public void init() {
        boolean z;
        ArrayList paramDefFloatList;
        buo d2;
        this.j++;
        if (this.dLZ.size() > 0) {
            a();
        }
        buw aLd = this.dLR.aLd();
        ArrayList partsDataList = aLd.getPartsDataList();
        int size = partsDataList.size();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (int i = 0; i < size; i++) {
            bux buxVar = (bux) partsDataList.get(i);
            this.dLZ.add(buxVar);
            this.y.add(buxVar.init(this));
            ArrayList baseData = buxVar.getBaseData();
            int size2 = baseData.size();
            for (int i2 = 0; i2 < size2; i2++) {
                arrayList.add((buc) baseData.get(i2));
            }
            for (int i3 = 0; i3 < size2; i3++) {
                buh a2 = ((buc) baseData.get(i3)).a(this);
                a2.a(i);
                arrayList2.add(a2);
            }
            ArrayList drawData = buxVar.getDrawData();
            int size3 = drawData.size();
            for (int i4 = 0; i4 < size3; i4++) {
                buk bukVar = (buk) drawData.get(i4);
                buj a3 = bukVar.a(this);
                a3.f = i;
                this.dLY.add(bukVar);
                this.dMb.add(a3);
            }
        }
        int size4 = arrayList.size();
        buo aLC = buo.aLC();
        do {
            z = false;
            for (int i5 = 0; i5 < size4; i5++) {
                buc bucVar = (buc) arrayList.get(i5);
                if (bucVar != null && ((d2 = bucVar.d()) == null || d2 == aLC || d(d2) >= 0)) {
                    this.dLX.add(bucVar);
                    this.dMa.add((buh) arrayList2.get(i5));
                    arrayList.set(i5, null);
                    z = true;
                }
            }
        } while (z);
        buz paramDefSet = aLd.getParamDefSet();
        if (paramDefSet != null && (paramDefFloatList = paramDefSet.getParamDefFloatList()) != null) {
            int size5 = paramDefFloatList.size();
            for (int i6 = 0; i6 < size5; i6++) {
                buy buyVar = (buy) paramDefFloatList.get(i6);
                if (buyVar != null) {
                    a(buyVar.getParamID(), buyVar.getDefaultValue(), buyVar.getMinValue(), buyVar.getMaxValue());
                }
            }
        }
        this.h = true;
    }

    public void o(int i, float f) {
        if (Float.isNaN(f)) {
            f = 0.0f;
        }
        if (f < this.dLU[i]) {
            f = this.dLU[i];
        }
        if (f > this.dLV[i]) {
            f = this.dLV[i];
        }
        this.m[i] = f;
    }

    public float qQ(int i) {
        return this.m[i];
    }

    public float qR(int i) {
        return ((bux.a) this.y.get(i)).aLP();
    }

    public buk qS(int i) {
        if (i < this.dLY.size()) {
            return (buk) this.dLY.get(i);
        }
        return null;
    }

    public boolean qW(int i) {
        return this.dLW[i];
    }

    public buc qX(int i) {
        return (buc) this.dLX.get(i);
    }

    public float qY(int i) {
        return this.dLV[i];
    }

    public float qZ(int i) {
        return this.dLU[i];
    }

    public void r(int i, float f) {
        ((bux.a) this.y.get(i)).bA(f);
    }

    public buh ra(int i) {
        return (buh) this.dMa.get(i);
    }

    public buj rb(int i) {
        return (buj) this.dMb.get(i);
    }

    public bux.a rc(int i) {
        return (bux.a) this.y.get(i);
    }

    public boolean update() {
        int length = this.m.length;
        for (int i = 0; i < length; i++) {
            if (this.m[i] != this.dLT[i]) {
                this.dLW[i] = true;
                this.dLT[i] = this.m[i];
            }
        }
        int size = this.dLX.size();
        int size2 = this.dLY.size();
        int l = buk.l();
        int m = (buk.m() - l) + 1;
        if (this.dMc == null || this.dMc.length < m) {
            this.dMc = new short[m];
            this.dMd = new short[m];
        }
        for (int i2 = 0; i2 < m; i2++) {
            this.dMc[i2] = -1;
            this.dMd[i2] = -1;
        }
        if (this.dMe == null || this.dMe.length < size2) {
            this.dMe = new short[size2];
        }
        for (int i3 = 0; i3 < size2; i3++) {
            this.dMe[i3] = -1;
        }
        Exception exc = null;
        Exception exc2 = null;
        for (int i4 = 0; i4 < size; i4++) {
            buc bucVar = (buc) this.dLX.get(i4);
            buh buhVar = (buh) this.dMa.get(i4);
            try {
                bucVar.a(this, buhVar);
                bucVar.b(this, buhVar);
            } catch (Exception e2) {
                if (exc2 == null) {
                    exc2 = e2;
                }
            }
        }
        if (exc2 != null && a) {
            exc2.printStackTrace();
        }
        for (int i5 = 0; i5 < size2; i5++) {
            buk bukVar = (buk) this.dLY.get(i5);
            buj bujVar = (buj) this.dMb.get(i5);
            try {
                bukVar.a(this, bujVar);
                if (!bujVar.b()) {
                    bukVar.b(this, bujVar);
                    int d2 = bukVar.d(this, bujVar) - l;
                    try {
                        short s = this.dMd[d2];
                        if (s == -1) {
                            this.dMc[d2] = (short) i5;
                        } else {
                            this.dMe[s] = (short) i5;
                        }
                        this.dMd[d2] = (short) i5;
                    } catch (Exception e3) {
                        System.out.printf("error :: %s / %s \t\t\t\t@@ModelContext\n", e3.toString(), bukVar.i().toString());
                        bukVar.d(this, bujVar);
                    }
                }
            } catch (Exception e4) {
                if (exc == null) {
                    Live2D.qV(Live2D.dLN);
                    exc = e4;
                }
            }
        }
        if (exc != null && a) {
            exc.printStackTrace();
        }
        for (int length2 = this.dLW.length - 1; length2 >= 0; length2--) {
            this.dLW[length2] = false;
        }
        this.h = false;
        return false;
    }
}
