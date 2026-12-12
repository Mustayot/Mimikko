/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.but
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/but.smali
 * ========================================================================= */
package def;

import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.ArrayList;

/* loaded from: classes3.dex */
public class but {
    InputStream a;
    byte[] b;
    byte[] d;
    ByteBuffer dMC;
    int e;
    int f;
    int g;
    ArrayList h;

    public but(InputStream inputStream) {
        this.b = new byte[8];
        this.dMC = ByteBuffer.wrap(this.b);
        this.d = new byte[1000];
        this.e = 0;
        this.f = 0;
        this.g = 0;
        this.h = new ArrayList();
        this.a = inputStream;
    }

    public but(InputStream inputStream, int i) {
        this.b = new byte[8];
        this.dMC = ByteBuffer.wrap(this.b);
        this.d = new byte[1000];
        this.e = 0;
        this.f = 0;
        this.g = 0;
        this.h = new ArrayList();
        this.g = i;
        this.a = inputStream;
    }

    public static int G(InputStream inputStream) {
        int read = inputStream.read();
        if ((read & 128) == 0) {
            return read & 255;
        }
        int read2 = inputStream.read();
        if ((read2 & 128) == 0) {
            return ((read & 127) << 7) | (read2 & 127);
        }
        int read3 = inputStream.read();
        if ((read3 & 128) == 0) {
            return ((read & 127) << 14) | ((read2 & 127) << 7) | (read3 & 255);
        }
        int read4 = inputStream.read();
        if ((read4 & 128) != 0) {
            throw new Exception("Not supported  _");
        }
        return (read4 & 255) | ((read & 127) << 21) | ((read2 & 127) << 14) | ((read3 & 127) << 7);
    }

    private void p() {
        if (this.e != 0) {
            this.e = 0;
        }
    }

    public float Wi() {
        p();
        this.a.read(this.b, 0, 4);
        this.dMC.position(0);
        return this.dMC.getFloat();
    }

    public boolean Wx() {
        if (this.e == 0) {
            this.f = this.a.read();
        } else if (this.e == 8) {
            this.f = this.a.read();
            this.e = 0;
        }
        int i = this.f;
        int i2 = this.e;
        this.e = i2 + 1;
        return ((i >> (7 - i2)) & 1) == 1;
    }

    public int a() {
        return this.g;
    }

    public void a(int i) {
        this.g = i;
    }

    public double aLI() {
        p();
        this.a.read(this.b, 0, 8);
        this.dMC.position(0);
        return this.dMC.getDouble();
    }

    public byte aLJ() {
        p();
        return (byte) this.a.read();
    }

    public short aLK() {
        p();
        this.a.read(this.b, 0, 2);
        this.dMC.position(0);
        return this.dMC.getShort();
    }

    public int[] aLL() {
        p();
        int b = b();
        int[] iArr = new int[b];
        for (int i = 0; i < b; i++) {
            iArr[i] = e();
        }
        return iArr;
    }

    public float[] aLM() {
        p();
        int b = b();
        float[] fArr = new float[b];
        for (int i = 0; i < b; i++) {
            fArr[i] = Wi();
        }
        return fArr;
    }

    public double[] aLN() {
        p();
        int b = b();
        double[] dArr = new double[b];
        for (int i = 0; i < b; i++) {
            dArr[i] = aLI();
        }
        return dArr;
    }

    public Object aLO() {
        return rf(-1);
    }

    public int b() {
        return G(this.a);
    }

    public int e() {
        p();
        this.a.read(this.b, 0, 4);
        this.dMC.position(0);
        return this.dMC.getInt();
    }

    public long h() {
        p();
        this.a.read(this.b, 0, 8);
        this.dMC.position(0);
        return this.dMC.getLong();
    }

    public boolean i() {
        p();
        return this.a.read() != 0;
    }

    public String j() {
        p();
        int b = b();
        if (this.d.length < b) {
            this.d = new byte[b];
        }
        this.a.read(this.d, 0, b);
        return new String(this.d, 0, b, "UTF-8");
    }

    public Object rf(int i) {
        p();
        if (i < 0) {
            i = b();
        }
        if (i != 33) {
            Object rg = rg(i);
            this.h.add(rg);
            return rg;
        }
        int e = e();
        if (e < 0 || e >= this.h.size()) {
            throw new Exception("illegal refNo @Breader");
        }
        return this.h.get(e);
    }

    public Object rg(int i) {
        if (i == 0) {
            return null;
        }
        if (i == 50) {
            return bup.mN(j());
        }
        if (i == 51) {
            return buo.mM(j());
        }
        if (i == 134) {
            return bus.mP(j());
        }
        if (i == 60) {
            return bur.mO(j());
        }
        if (i >= 48) {
            buv buvVar = (buv) buu.rf(i);
            if (buvVar == null) {
                return null;
            }
            buvVar.readV2(this);
            return buvVar;
        }
        switch (i) {
            case 1:
                return j();
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 18:
            case 19:
            case 20:
            case 24:
            case 28:
                throw new Exception("not impl : readObject() of 2-9 ,18,19,20,24,28");
            case 10:
                return new bvc(e(), true);
            case 11:
                return new bvg((float) aLI(), (float) aLI(), (float) aLI(), (float) aLI());
            case 12:
                return new bvg(Wi(), Wi(), Wi(), Wi());
            case 13:
                return new bve((float) aLI(), (float) aLI());
            case 14:
                return new bve(Wi(), Wi());
            case 15:
                int b = b();
                ArrayList arrayList = new ArrayList(b);
                for (int i2 = 0; i2 < b; i2++) {
                    arrayList.add(aLO());
                }
                return arrayList;
            case 16:
            case 25:
                return aLL();
            case 17:
                return new bug((float) aLI(), (float) aLI(), (float) aLI(), (float) aLI(), (float) aLI(), (float) aLI());
            case 21:
                return new bvf(e(), e(), e(), e());
            case 22:
                return new bvd(e(), e());
            case 23:
                throw new RuntimeException("Not Implemented ");
            case 26:
                return aLN();
            case 27:
                return aLM();
            default:
                throw new Exception("not impl : readObject() NO DEF");
        }
    }
}
