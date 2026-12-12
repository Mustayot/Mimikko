/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ary
 * 原始类名 : Req
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ary.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.net.wifi.ScanResult;
import android.text.TextUtils;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.APS;
import java.util.ArrayList;
import java.util.zip.CRC32;

/* compiled from: Req.java */
@SuppressLint({"NewApi"})
/* loaded from: classes3.dex */
public final class Req {
    private String G = "1";
    public short a = 0;
    public String b = null;
    public String c = null;
    private String H = null;
    public String d = null;
    public String e = null;
    public String f = null;
    public String g = null;
    public String h = null;
    public String i = null;
    public String j = null;
    public String k = null;
    public String l = null;
    public String m = null;
    public String n = null;
    public String o = null;
    private String I = null;
    public String p = null;
    public String q = null;
    public String r = null;
    public String s = null;
    public String t = null;
    public String u = null;
    public String v = null;
    public int w = 0;
    public String x = null;
    public String y = null;
    public ArrayList<ark> z = new ArrayList<>();
    public String A = null;
    public String B = null;
    public ArrayList<ScanResult> bFc = new ArrayList<>();
    public ArrayList<arc.a> bFd = new ArrayList<>();
    public String E = null;
    private String J = null;
    private byte[] bFe = null;
    private byte[] bFf = null;
    private int M = 0;
    public String F = null;

    /* JADX WARN: Removed duplicated region for block: B:11:0x0023 A[Catch: Throwable -> 0x0010, TryCatch #0 {Throwable -> 0x0010, blocks: (B:25:0x000c, B:9:0x0020, B:11:0x0023, B:13:0x002c, B:14:0x0034, B:3:0x0012, B:4:0x0015, B:6:0x0018), top: B:24:0x000c }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private byte[] a(String str) {
        int i;
        String[] split = str.split(":");
        byte[] bArr = new byte[6];
        if (split != null) {
            try {
                if (split.length != 6) {
                }
                for (i = 0; i < split.length; i++) {
                    if (split[i].length() > 2) {
                        split[i] = split[i].substring(0, 2);
                    }
                    bArr[i] = (byte) Integer.parseInt(split[i], 16);
                }
                return bArr;
            } catch (Throwable th) {
                asj.b(th, "Req", "getMacBa " + str);
                return a("00:00:00:00:00:00");
            }
        }
        split = new String[6];
        for (int i2 = 0; i2 < split.length; i2++) {
            split[i2] = "0";
        }
        while (i < split.length) {
        }
        return bArr;
    }

    private String b(String str) {
        if (!this.x.contains(str + ">")) {
            return "0";
        }
        return this.x.substring(this.x.indexOf(str + ">") + str.length() + 1, this.x.indexOf("</" + str));
    }

    private String o(String str, int i) {
        String[] split = this.y.split("\\*")[i].split(",");
        if (str.equals("lac")) {
            return split[0];
        }
        if (str.equals("cellid")) {
            return split[1];
        }
        if (str.equals("signal")) {
            return split[2];
        }
        return null;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(21:153|154|(3:155|156|157)|158|(4:160|(1:162)|163|(2:165|166)(4:382|(3:384|(1:390)(2:386|387)|388)|391|392))(1:(4:395|(1:397)|398|166))|167|(15:171|172|173|174|(1:378)(6:177|(1:179)|180|(3:182|(1:212)(4:184|(5:204|(1:206)|207|(1:209)|210)(2:190|(5:192|(1:194)|195|(1:197)|198)(1:203))|199|200)|201)|213|214)|215|(1:217)(12:358|359|360|361|362|363|364|365|(3:(1:372)|368|369)|367|368|369)|218|219|(1:221)(8:329|(1:331)(1:357)|332|(1:334)|335|(9:337|338|339|340|341|(1:343)|344|(2:350|351)(1:348)|349)|355|356)|222|223|224|(1:226)|(18:228|229|230|231|232|(1:234)|235|236|(3:319|320|321)|238|239|(3:314|315|316)(5:241|242|243|(28:245|246|247|248|249|250|(1:252)(1:296)|253|254|255|256|257|258|259|260|261|262|263|(2:285|286)(3:265|266|(2:283|284))|268|269|270|271|272|273|274|276|277)|301)|302|(1:304)(1:311)|305|(1:307)|308|309)(18:326|327|230|231|232|(0)|235|236|(0)|238|239|(0)(0)|302|(0)(0)|305|(0)|308|309))|381|174|(0)|378|215|(0)(0)|218|219|(0)(0)|222|223|224|(0)|(0)(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:328:0x07e7, code lost:
    
        r9[r12] = 0;
        r2 = 1;
     */
    /* JADX WARN: Removed duplicated region for block: B:153:0x03b1 A[Catch: Throwable -> 0x03c9, TryCatch #22 {Throwable -> 0x03c9, blocks: (B:151:0x03a9, B:153:0x03b1, B:403:0x03b4), top: B:150:0x03a9 }] */
    /* JADX WARN: Removed duplicated region for block: B:160:0x0416  */
    /* JADX WARN: Removed duplicated region for block: B:176:0x0584 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:217:0x0698  */
    /* JADX WARN: Removed duplicated region for block: B:221:0x071e  */
    /* JADX WARN: Removed duplicated region for block: B:226:0x07d3  */
    /* JADX WARN: Removed duplicated region for block: B:228:0x07d6 A[Catch: Throwable -> 0x07e7, TryCatch #5 {Throwable -> 0x07e7, blocks: (B:224:0x07c6, B:228:0x07d6, B:326:0x07da), top: B:223:0x07c6 }] */
    /* JADX WARN: Removed duplicated region for block: B:234:0x07f9 A[Catch: Throwable -> 0x081a, TryCatch #0 {Throwable -> 0x081a, blocks: (B:232:0x07f1, B:234:0x07f9, B:235:0x0803), top: B:231:0x07f1 }] */
    /* JADX WARN: Removed duplicated region for block: B:241:0x0839 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:304:0x08d4  */
    /* JADX WARN: Removed duplicated region for block: B:307:0x08e6  */
    /* JADX WARN: Removed duplicated region for block: B:311:0x08d8  */
    /* JADX WARN: Removed duplicated region for block: B:314:0x082f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:319:0x080a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:326:0x07da A[Catch: Throwable -> 0x07e7, TRY_LEAVE, TryCatch #5 {Throwable -> 0x07e7, blocks: (B:224:0x07c6, B:228:0x07d6, B:326:0x07da), top: B:223:0x07c6 }] */
    /* JADX WARN: Removed duplicated region for block: B:329:0x0723  */
    /* JADX WARN: Removed duplicated region for block: B:358:0x069d  */
    /* JADX WARN: Removed duplicated region for block: B:394:0x04d0  */
    /* JADX WARN: Removed duplicated region for block: B:403:0x03b4 A[Catch: Throwable -> 0x03c9, TRY_LEAVE, TryCatch #22 {Throwable -> 0x03c9, blocks: (B:151:0x03a9, B:153:0x03b1, B:403:0x03b4), top: B:150:0x03a9 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final byte[] a() {
        byte[] bArr;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        String str;
        int i19;
        byte b;
        int i20;
        int min;
        int length;
        int i21;
        int i22;
        int i23;
        int i24;
        byte[] bArr2;
        int i25;
        int i26;
        int min2;
        int i27;
        int length2;
        int i28;
        boolean isEmpty;
        byte[] bytes;
        int i29;
        int length3;
        if (TextUtils.isEmpty(this.G)) {
            this.G = "";
        }
        if (TextUtils.isEmpty(this.b)) {
            this.b = "";
        }
        if (TextUtils.isEmpty(this.c)) {
            this.c = "";
        }
        if (TextUtils.isEmpty(this.H)) {
            this.H = "";
        }
        if (TextUtils.isEmpty(this.d)) {
            this.d = "";
        }
        if (TextUtils.isEmpty(this.e)) {
            this.e = "";
        }
        if (TextUtils.isEmpty(this.f)) {
            this.f = "";
        }
        if (TextUtils.isEmpty(this.g)) {
            this.g = "";
        }
        if (TextUtils.isEmpty(this.h) || (!this.h.equals("1") && !this.h.equals("2"))) {
            this.h = "0";
        }
        if (TextUtils.isEmpty(this.i) || (!this.i.equals("0") && !this.i.equals("1"))) {
            this.i = "0";
        }
        if (TextUtils.isEmpty(this.j)) {
            this.j = "";
        }
        if (TextUtils.isEmpty(this.k)) {
            this.k = "";
        }
        if (TextUtils.isEmpty(this.l)) {
            this.l = "";
        }
        if (TextUtils.isEmpty(this.m)) {
            this.m = "";
        }
        if (TextUtils.isEmpty(this.n)) {
            this.n = "";
        }
        if (TextUtils.isEmpty(this.o)) {
            this.o = "";
        }
        if (TextUtils.isEmpty(this.I)) {
            this.I = "";
        }
        if (TextUtils.isEmpty(this.p)) {
            this.p = "";
        }
        if (TextUtils.isEmpty(this.q)) {
            this.q = "";
        }
        if (TextUtils.isEmpty(this.r)) {
            this.r = "";
        }
        if (TextUtils.isEmpty(this.s)) {
            this.s = "";
        }
        if (TextUtils.isEmpty(this.t)) {
            this.t = "";
        }
        if (TextUtils.isEmpty(this.u)) {
            this.u = "";
        }
        if (TextUtils.isEmpty(this.v) || (!this.v.equals("1") && !this.v.equals("2"))) {
            this.v = "0";
        }
        int i30 = this.w;
        int i31 = 1;
        if (!(i30 > 0 && i30 <= 15)) {
            this.w = 0;
        }
        if (TextUtils.isEmpty(this.x)) {
            this.x = "";
        }
        if (TextUtils.isEmpty(this.y)) {
            this.y = "";
        }
        if (TextUtils.isEmpty(this.B)) {
            this.B = "";
        }
        if (TextUtils.isEmpty(this.E)) {
            this.E = "";
        }
        if (TextUtils.isEmpty(this.J)) {
            this.J = "";
        }
        if (TextUtils.isEmpty(this.F)) {
            this.F = "";
        }
        if (this.bFe == null) {
            this.bFe = new byte[0];
        }
        byte[] bArr3 = new byte[2];
        byte[] bArr4 = new byte[4];
        int length4 = this.bFe != null ? 4096 + this.bFe.length + 1 : 4096;
        if (this.bFf == null || length4 > this.M) {
            bArr = new byte[length4];
            this.bFf = bArr;
            this.M = length4;
        } else {
            bArr = this.bFf;
        }
        byte[] bArr5 = bArr;
        bArr5[0] = Byte.parseByte(this.G);
        byte[] d = asf.d(this.a, (byte[]) null);
        System.arraycopy(d, 0, bArr5, 1, d.length);
        int length5 = d.length + 1;
        try {
            byte[] bytes2 = this.b.getBytes("GBK");
            bArr5[length5] = (byte) bytes2.length;
            length5++;
            System.arraycopy(bytes2, 0, bArr5, length5, bytes2.length);
            i = length5 + bytes2.length;
        } catch (Throwable th) {
            asj.b(th, "Req", "buildV4Dot2");
            bArr5[length5] = 0;
            i = length5 + 1;
        }
        try {
            byte[] bytes3 = this.c.getBytes("GBK");
            bArr5[i] = (byte) bytes3.length;
            i++;
            System.arraycopy(bytes3, 0, bArr5, i, bytes3.length);
            i2 = i + bytes3.length;
        } catch (Throwable th2) {
            asj.b(th2, "Req", "buildV4Dot21");
            bArr5[i] = 0;
            i2 = i + 1;
        }
        try {
            byte[] bytes4 = this.m.getBytes("GBK");
            bArr5[i2] = (byte) bytes4.length;
            i2++;
            System.arraycopy(bytes4, 0, bArr5, i2, bytes4.length);
            i3 = i2 + bytes4.length;
        } catch (Throwable th3) {
            asj.b(th3, "Req", "buildV4Dot22");
            bArr5[i2] = 0;
            i3 = i2 + 1;
        }
        try {
            byte[] bytes5 = this.H.getBytes("GBK");
            bArr5[i3] = (byte) bytes5.length;
            i3++;
            System.arraycopy(bytes5, 0, bArr5, i3, bytes5.length);
            i4 = i3 + bytes5.length;
        } catch (Throwable th4) {
            asj.b(th4, "Req", "buildV4Dot23");
            bArr5[i3] = 0;
            i4 = i3 + 1;
        }
        try {
            byte[] bytes6 = this.d.getBytes("GBK");
            bArr5[i4] = (byte) bytes6.length;
            i4++;
            System.arraycopy(bytes6, 0, bArr5, i4, bytes6.length);
            i5 = i4 + bytes6.length;
        } catch (Throwable th5) {
            asj.b(th5, "Req", "buildV4Dot24");
            bArr5[i4] = 0;
            i5 = i4 + 1;
        }
        try {
            byte[] bytes7 = this.e.getBytes("GBK");
            bArr5[i5] = (byte) bytes7.length;
            i5++;
            System.arraycopy(bytes7, 0, bArr5, i5, bytes7.length);
            i6 = i5 + bytes7.length;
        } catch (Throwable th6) {
            asj.b(th6, "Req", "buildV4Dot25");
            bArr5[i5] = 0;
            i6 = i5 + 1;
        }
        try {
            byte[] bytes8 = this.r.getBytes("GBK");
            bArr5[i6] = (byte) bytes8.length;
            i6++;
            System.arraycopy(bytes8, 0, bArr5, i6, bytes8.length);
            i7 = i6 + bytes8.length;
        } catch (Throwable th7) {
            asj.b(th7, "Req", "buildV4Dot26");
            bArr5[i6] = 0;
            i7 = i6 + 1;
        }
        try {
            byte[] bytes9 = this.f.getBytes("GBK");
            bArr5[i7] = (byte) bytes9.length;
            i7++;
            System.arraycopy(bytes9, 0, bArr5, i7, bytes9.length);
            i8 = i7 + bytes9.length;
        } catch (Throwable th8) {
            asj.b(th8, "Req", "buildV4Dot27");
            bArr5[i7] = 0;
            i8 = i7 + 1;
        }
        try {
            byte[] bytes10 = this.n.getBytes("GBK");
            bArr5[i8] = (byte) bytes10.length;
            i8++;
            System.arraycopy(bytes10, 0, bArr5, i8, bytes10.length);
            i9 = i8 + bytes10.length;
        } catch (Throwable th9) {
            asj.b(th9, "Req", "buildV4Dot28");
            bArr5[i8] = 0;
            i9 = i8 + 1;
        }
        try {
            byte[] bytes11 = this.o.getBytes("GBK");
            bArr5[i9] = (byte) bytes11.length;
            i9++;
            System.arraycopy(bytes11, 0, bArr5, i9, bytes11.length);
            i10 = i9 + bytes11.length;
        } catch (Throwable th10) {
            asj.b(th10, "Req", "buildV4Dot29");
            bArr5[i9] = 0;
            i10 = i9 + 1;
        }
        try {
        } catch (Throwable th11) {
            asj.b(th11, "Req", "buildV4Dot219");
            bArr5[i10] = 0;
        }
        if (TextUtils.isEmpty(this.q)) {
            bArr5[i10] = 0;
            i11 = i10 + 1;
            try {
                byte[] bytes12 = this.s.getBytes("GBK");
                bArr5[i11] = (byte) bytes12.length;
                i11++;
                System.arraycopy(bytes12, 0, bArr5, i11, bytes12.length);
                i12 = i11 + bytes12.length;
            } catch (Throwable th12) {
                asj.b(th12, "Req", "buildV4Dot211");
                bArr5[i11] = 0;
                i12 = i11 + 1;
            }
            try {
                byte[] bytes13 = this.t.getBytes("GBK");
                bArr5[i12] = (byte) bytes13.length;
                i12++;
                System.arraycopy(bytes13, 0, bArr5, i12, bytes13.length);
                i13 = i12 + bytes13.length;
            } catch (Throwable th13) {
                asj.b(th13, "Req", "buildV4Dot212");
                bArr5[i12] = 0;
                i13 = i12 + 1;
            }
            try {
            } catch (Throwable th14) {
                asj.b(th14, "Req", "buildV4Dot212");
                bArr5[i13] = 0;
            }
            if (TextUtils.isEmpty(this.F)) {
                byte[] bytes14 = this.F.getBytes("GBK");
                bArr5[i13] = (byte) bytes14.length;
                int i32 = i13 + 1;
                System.arraycopy(bytes14, 0, bArr5, i32, bytes14.length);
                i14 = i32 + bytes14.length;
                byte[] bytes15 = this.u.getBytes("GBK");
                bArr5[i14] = (byte) bytes15.length;
                i14++;
                System.arraycopy(bytes15, 0, bArr5, i14, bytes15.length);
                i15 = i14 + bytes15.length;
                bArr5[i15] = Byte.parseByte(this.v);
                int i33 = i15 + 1;
                bArr5[i33] = Byte.parseByte(this.h);
                int i34 = i33 + 1;
                i16 = this.w & 3;
                bArr5[i34] = (byte) this.w;
                i17 = i34 + 1;
                int i35 = -128;
                int i36 = 127;
                if (i16 != 1) {
                }
                str = this.A;
                if (str != null) {
                    byte[] bytes16 = str.getBytes("GBK");
                    int min3 = Math.min(bytes16.length, 60);
                    bArr5[i17] = (byte) min3;
                    i17++;
                    System.arraycopy(bytes16, 0, bArr5, i17, min3);
                    i19 = i17 + min3;
                    ArrayList<ark> arrayList = this.z;
                    int size = arrayList.size();
                    if ((this.w & 4) == 4) {
                    }
                    bArr5[i19] = 0;
                    b = 1;
                    i20 = i19 + 1;
                    if (this.B.length() != 0) {
                    }
                    int i37 = i20 + b;
                    ArrayList<ScanResult> arrayList2 = this.bFc;
                    min = Math.min(arrayList2.size(), 15);
                    if (min != 0) {
                    }
                    bArr5[length] = 0;
                    int i38 = length + 1;
                    bytes = this.J.getBytes("GBK");
                    if (bytes.length > 127) {
                    }
                    if (bytes == null) {
                    }
                }
                bArr5[i17] = 0;
                i19 = i17 + 1;
                ArrayList<ark> arrayList3 = this.z;
                int size2 = arrayList3.size();
                if ((this.w & 4) == 4) {
                }
                bArr5[i19] = 0;
                b = 1;
                i20 = i19 + 1;
                if (this.B.length() != 0) {
                }
                int i372 = i20 + b;
                ArrayList<ScanResult> arrayList22 = this.bFc;
                min = Math.min(arrayList22.size(), 15);
                if (min != 0) {
                }
                bArr5[length] = 0;
                int i382 = length + 1;
                bytes = this.J.getBytes("GBK");
                if (bytes.length > 127) {
                }
                if (bytes == null) {
                }
            } else {
                bArr5[i13] = 0;
                i14 = i13 + 1;
                try {
                    byte[] bytes152 = this.u.getBytes("GBK");
                    bArr5[i14] = (byte) bytes152.length;
                    i14++;
                    System.arraycopy(bytes152, 0, bArr5, i14, bytes152.length);
                    i15 = i14 + bytes152.length;
                } catch (Throwable th15) {
                    asj.b(th15, "Req", "buildV4Dot213");
                    bArr5[i14] = 0;
                    i15 = i14 + 1;
                }
                bArr5[i15] = Byte.parseByte(this.v);
                int i332 = i15 + 1;
                bArr5[i332] = Byte.parseByte(this.h);
                int i342 = i332 + 1;
                i16 = this.w & 3;
                bArr5[i342] = (byte) this.w;
                i17 = i342 + 1;
                int i352 = -128;
                int i362 = 127;
                if (i16 != 1) {
                    byte[] c = asf.c(b("mcc"), (byte[]) null);
                    System.arraycopy(c, 0, bArr5, i17, c.length);
                    int length6 = i17 + c.length;
                    byte[] c2 = asf.c(b("mnc"), (byte[]) null);
                    System.arraycopy(c2, 0, bArr5, length6, c2.length);
                    int length7 = length6 + c2.length;
                    byte[] c3 = asf.c(b("lac"), (byte[]) null);
                    System.arraycopy(c3, 0, bArr5, length7, c3.length);
                    int length8 = length7 + c3.length;
                    byte[] d2 = asf.d(b("cellid"), (byte[]) null);
                    System.arraycopy(d2, 0, bArr5, length8, d2.length);
                    int length9 = length8 + d2.length;
                    int parseInt = Integer.parseInt(b("signal"));
                    if (parseInt > 127 || parseInt < -128) {
                        parseInt = 0;
                    }
                    bArr5[length9] = (byte) parseInt;
                    int i39 = length9 + 1;
                    byte[] d3 = asf.d(0, bArr3);
                    System.arraycopy(d3, 0, bArr5, i39, d3.length);
                    i18 = i39 + 2;
                    if (this.y.length() == 0) {
                        bArr5[i18] = 0;
                        i17 = i18 + 1;
                    } else {
                        int length10 = this.y.split("\\*").length;
                        bArr5[i18] = (byte) length10;
                        int i40 = i18 + 1;
                        for (int i41 = 0; i41 < length10; i41++) {
                            byte[] c4 = asf.c(o("lac", i41), (byte[]) null);
                            System.arraycopy(c4, 0, bArr5, i40, c4.length);
                            int length11 = i40 + c4.length;
                            byte[] d4 = asf.d(o("cellid", i41), (byte[]) null);
                            System.arraycopy(d4, 0, bArr5, length11, d4.length);
                            int length12 = length11 + d4.length;
                            int parseInt2 = Integer.parseInt(o("signal", i41));
                            if (parseInt2 > 127 || parseInt2 < -128) {
                                parseInt2 = 0;
                            }
                            bArr5[length12] = (byte) parseInt2;
                            i40 = length12 + 1;
                        }
                        i17 = i40;
                    }
                } else if (i16 == 2) {
                    byte[] c5 = asf.c(b("mcc"), (byte[]) null);
                    System.arraycopy(c5, 0, bArr5, i17, c5.length);
                    int length13 = i17 + c5.length;
                    byte[] c6 = asf.c(b(SocializeProtocolConstants.PROTOCOL_KEY_SID), (byte[]) null);
                    System.arraycopy(c6, 0, bArr5, length13, c6.length);
                    int length14 = length13 + c6.length;
                    byte[] c7 = asf.c(b("nid"), (byte[]) null);
                    System.arraycopy(c7, 0, bArr5, length14, c7.length);
                    int length15 = length14 + c7.length;
                    byte[] c8 = asf.c(b("bid"), (byte[]) null);
                    System.arraycopy(c8, 0, bArr5, length15, c8.length);
                    int length16 = length15 + c8.length;
                    byte[] d5 = asf.d(b("lon"), (byte[]) null);
                    System.arraycopy(d5, 0, bArr5, length16, d5.length);
                    int length17 = length16 + d5.length;
                    byte[] d6 = asf.d(b("lat"), (byte[]) null);
                    System.arraycopy(d6, 0, bArr5, length17, d6.length);
                    int length18 = length17 + d6.length;
                    int parseInt3 = Integer.parseInt(b("signal"));
                    if (parseInt3 > 127 || parseInt3 < -128) {
                        parseInt3 = 0;
                    }
                    bArr5[length18] = (byte) parseInt3;
                    int i42 = length18 + 1;
                    byte[] d7 = asf.d(0, bArr3);
                    System.arraycopy(d7, 0, bArr5, i42, d7.length);
                    i18 = i42 + 2;
                    bArr5[i18] = 0;
                    i17 = i18 + 1;
                }
                str = this.A;
                if (str != null && (this.w & 8) == 8) {
                    try {
                        byte[] bytes162 = str.getBytes("GBK");
                        int min32 = Math.min(bytes162.length, 60);
                        bArr5[i17] = (byte) min32;
                        i17++;
                        System.arraycopy(bytes162, 0, bArr5, i17, min32);
                        i19 = i17 + min32;
                    } catch (Exception unused) {
                    }
                    ArrayList<ark> arrayList32 = this.z;
                    int size22 = arrayList32.size();
                    if ((this.w & 4) == 4 || size22 <= 0) {
                        bArr5[i19] = 0;
                        b = 1;
                        i20 = i19 + 1;
                    } else {
                        if (!arrayList32.get(0).o) {
                            size22--;
                        }
                        bArr5[i19] = (byte) size22;
                        i20 = i19 + 1;
                        int i43 = 0;
                        while (i43 < size22) {
                            ark arkVar = arrayList32.get(i43);
                            if (arkVar.o) {
                                if (arkVar.k == i31 || arkVar.k == 3 || arkVar.k == 4) {
                                    byte b2 = (byte) arkVar.k;
                                    if (arkVar.n) {
                                        b2 = (byte) (b2 | 8);
                                    }
                                    bArr5[i20] = b2;
                                    int i44 = i20 + 1;
                                    byte[] d8 = asf.d(arkVar.a, bArr3);
                                    System.arraycopy(d8, 0, bArr5, i44, d8.length);
                                    int length19 = i44 + d8.length;
                                    byte[] d9 = asf.d(arkVar.b, bArr3);
                                    System.arraycopy(d9, 0, bArr5, length19, d9.length);
                                    int length20 = length19 + d9.length;
                                    byte[] d10 = asf.d(arkVar.c, bArr3);
                                    System.arraycopy(d10, 0, bArr5, length20, d10.length);
                                    int length21 = length20 + d10.length;
                                    byte[] d11 = asf.d(arkVar.d, bArr4);
                                    System.arraycopy(d11, 0, bArr5, length21, d11.length);
                                    int length22 = length21 + d11.length;
                                    int i45 = arkVar.j;
                                    if (i45 > 127 || i45 < -128) {
                                        i45 = 99;
                                    }
                                    bArr5[length22] = (byte) i45;
                                    i29 = length22 + 1;
                                    byte[] d12 = asf.d(arkVar.l, bArr3);
                                    System.arraycopy(d12, 0, bArr5, i29, d12.length);
                                    length3 = d12.length;
                                } else if (arkVar.k == 2) {
                                    byte b3 = (byte) arkVar.k;
                                    if (arkVar.n) {
                                        b3 = (byte) (b3 | 8);
                                    }
                                    bArr5[i20] = b3;
                                    int i46 = i20 + 1;
                                    byte[] d13 = asf.d(arkVar.a, bArr3);
                                    System.arraycopy(d13, 0, bArr5, i46, d13.length);
                                    int length23 = i46 + d13.length;
                                    byte[] d14 = asf.d(arkVar.g, bArr3);
                                    System.arraycopy(d14, 0, bArr5, length23, d14.length);
                                    int length24 = length23 + d14.length;
                                    byte[] d15 = asf.d(arkVar.h, bArr3);
                                    System.arraycopy(d15, 0, bArr5, length24, d15.length);
                                    int length25 = length24 + d15.length;
                                    byte[] d16 = asf.d(arkVar.i, bArr3);
                                    System.arraycopy(d16, 0, bArr5, length25, d16.length);
                                    int length26 = length25 + d16.length;
                                    byte[] e = asf.e(arkVar.f, bArr4);
                                    System.arraycopy(e, 0, bArr5, length26, e.length);
                                    int length27 = length26 + e.length;
                                    byte[] e2 = asf.e(arkVar.e, bArr4);
                                    System.arraycopy(e2, 0, bArr5, length27, e2.length);
                                    int length28 = length27 + e2.length;
                                    int i47 = arkVar.j;
                                    if (i47 > 127 || i47 < -128) {
                                        i47 = 99;
                                    }
                                    bArr5[length28] = (byte) i47;
                                    i29 = length28 + 1;
                                    byte[] d17 = asf.d(arkVar.l, bArr3);
                                    System.arraycopy(d17, 0, bArr5, i29, d17.length);
                                    length3 = d17.length;
                                }
                                i20 = i29 + length3;
                            }
                            i43++;
                            i31 = 1;
                        }
                        b = 1;
                    }
                    if (this.B.length() != 0) {
                        bArr5[i20] = 0;
                    } else {
                        bArr5[i20] = b;
                        i20 += b;
                        try {
                            String[] split = this.B.split(",");
                            byte[] a = a(split[0]);
                            System.arraycopy(a, 0, bArr5, i20, a.length);
                            i20 += a.length;
                            try {
                                byte[] bytes17 = split[2].getBytes("GBK");
                                bArr5[i20] = (byte) bytes17.length;
                                i20++;
                                System.arraycopy(bytes17, 0, bArr5, i20, bytes17.length);
                                i20 += bytes17.length;
                            } catch (Throwable th16) {
                                asj.b(th16, "Req", "buildV4Dot214");
                                bArr5[i20] = 0;
                                i20++;
                            }
                            int parseInt4 = Integer.parseInt(split[1]);
                            if (parseInt4 <= 127) {
                                if (parseInt4 < -128) {
                                }
                                bArr5[i20] = Byte.parseByte(String.valueOf(parseInt4));
                                b = 1;
                            }
                            parseInt4 = 0;
                            bArr5[i20] = Byte.parseByte(String.valueOf(parseInt4));
                            b = 1;
                        } catch (Throwable th17) {
                            asj.b(th17, "Req", "buildV4Dot216");
                            byte[] a2 = a("00:00:00:00:00:00");
                            System.arraycopy(a2, 0, bArr5, i20, a2.length);
                            int length29 = i20 + a2.length;
                            bArr5[length29] = 0;
                            b = 1;
                            i20 = length29 + 1;
                            bArr5[i20] = Byte.parseByte("0");
                        }
                    }
                    int i3722 = i20 + b;
                    ArrayList<ScanResult> arrayList222 = this.bFc;
                    min = Math.min(arrayList222.size(), 15);
                    if (min != 0) {
                        bArr5[i3722] = 0;
                        length = i3722 + b;
                    } else {
                        bArr5[i3722] = (byte) min;
                        int i48 = i3722 + b;
                        boolean z = asf.c() >= 17;
                        long b4 = z ? asf.b() / 1000 : 0L;
                        int i49 = 0;
                        while (i49 < min) {
                            ScanResult scanResult = arrayList222.get(i49);
                            byte[] a3 = a(scanResult.BSSID);
                            System.arraycopy(a3, 0, bArr5, i48, a3.length);
                            int length30 = i48 + a3.length;
                            try {
                                byte[] bytes18 = scanResult.SSID.getBytes("GBK");
                                bArr5[length30] = (byte) bytes18.length;
                                length30++;
                                System.arraycopy(bytes18, 0, bArr5, length30, bytes18.length);
                                i22 = length30 + bytes18.length;
                                i21 = 1;
                            } catch (Exception unused2) {
                                bArr5[length30] = 0;
                                i21 = 1;
                                i22 = length30 + 1;
                            }
                            int i50 = scanResult.level;
                            if (i50 > i362 || i50 < i352) {
                                i50 = 0;
                            }
                            bArr5[i22] = Byte.parseByte(String.valueOf(i50));
                            int i51 = i22 + i21;
                            if (!z || (i23 = (int) (((b4 - scanResult.timestamp) / 1000000) + 1)) < 0) {
                                i23 = 0;
                            }
                            byte[] d18 = asf.d(i23, bArr3);
                            System.arraycopy(d18, 0, bArr5, i51, d18.length);
                            int length31 = i51 + d18.length;
                            byte[] d19 = asf.d(scanResult.frequency, bArr3);
                            System.arraycopy(d19, 0, bArr5, length31, d19.length);
                            i48 = length31 + d19.length;
                            i49++;
                            i352 = -128;
                            i362 = 127;
                        }
                        byte[] d20 = asf.d(Integer.parseInt(this.E), bArr3);
                        System.arraycopy(d20, 0, bArr5, i48, d20.length);
                        length = i48 + d20.length;
                    }
                    bArr5[length] = 0;
                    int i3822 = length + 1;
                    bytes = this.J.getBytes("GBK");
                    if (bytes.length > 127) {
                        bytes = null;
                    }
                    if (bytes == null) {
                        bArr5[i3822] = (byte) bytes.length;
                        int i52 = i3822 + 1;
                        System.arraycopy(bytes, 0, bArr5, i52, bytes.length);
                        i24 = i52 + bytes.length;
                        bArr2 = new byte[]{0, 0};
                        isEmpty = TextUtils.isEmpty(AMapLocationServer.d);
                        if (!isEmpty) {
                        }
                        System.arraycopy(bArr2, 0, bArr5, i24, 2);
                        i26 = i24 + 2;
                        if (!isEmpty) {
                        }
                        i25 = 2;
                        ArrayList<arc.a> arrayList4 = this.bFd;
                        min2 = Math.min(arrayList4.size(), 65536);
                        // fill-array-data instruction
                        new byte[i25][0] = 0;
                        new byte[i25][1] = 0;
                        if (min2 != 0) {
                        }
                        if (this.bFe == null) {
                        }
                        byte[] d21 = asf.d(length2, (byte[]) null);
                        System.arraycopy(d21, 0, bArr5, i27, d21.length);
                        int length32 = i27 + d21.length;
                        if (length2 > 0) {
                        }
                        byte[] bArr6 = new byte[length32];
                        System.arraycopy(bArr5, 0, bArr6, 0, length32);
                        CRC32 crc32 = new CRC32();
                        crc32.update(bArr6);
                        byte[] bU = asf.bU(crc32.getValue());
                        byte[] bArr7 = new byte[bU.length + length32];
                        System.arraycopy(bArr6, 0, bArr7, 0, length32);
                        System.arraycopy(bU, 0, bArr7, length32, bU.length);
                        return bArr7;
                    }
                    bArr5[i3822] = 0;
                    int i53 = 1;
                    i24 = i3822 + i53;
                    bArr2 = new byte[]{0, 0};
                    try {
                        isEmpty = TextUtils.isEmpty(AMapLocationServer.d);
                        if (!isEmpty) {
                            bArr2 = asf.d(AMapLocationServer.d.length(), bArr3);
                        }
                        System.arraycopy(bArr2, 0, bArr5, i24, 2);
                        i26 = i24 + 2;
                        if (!isEmpty) {
                            try {
                                byte[] bytes19 = AMapLocationServer.d.getBytes("GBK");
                                System.arraycopy(bytes19, 0, bArr5, i26, bytes19.length);
                                i26 += bytes19.length;
                            } catch (Throwable unused3) {
                            }
                        }
                        i25 = 2;
                    } catch (Throwable unused4) {
                        i25 = 2;
                        i26 = i24 + 2;
                    }
                    ArrayList<arc.a> arrayList42 = this.bFd;
                    min2 = Math.min(arrayList42.size(), 65536);
                    // fill-array-data instruction
                    new byte[i25][0] = 0;
                    new byte[i25][1] = 0;
                    if (min2 != 0) {
                        try {
                            System.arraycopy(asf.d(0, bArr3), 0, bArr5, i26, i25);
                        } catch (Throwable unused5) {
                        }
                        i27 = i26 + i25;
                    } else {
                        try {
                            System.arraycopy(asf.d(min2, bArr3), 0, bArr5, i26, i25);
                        } catch (Throwable unused6) {
                        }
                        i27 = i26 + i25;
                        for (int i54 = 0; i54 < min2; i54++) {
                            arc.a aVar = arrayList42.get(i54);
                            try {
                                byte[] bArr8 = aVar.b;
                                System.arraycopy(bArr8, 0, bArr5, i27, bArr8.length);
                                i28 = i27 + bArr8.length;
                            } catch (Throwable unused7) {
                                i28 = i27 + 6;
                            }
                            try {
                                byte[] bytes20 = aVar.a.getBytes("GBK");
                                int i55 = 32;
                                if (bytes20.length <= 32) {
                                    i55 = bytes20.length;
                                }
                                System.arraycopy(bytes20, 0, bArr5, i28, i55);
                            } catch (Throwable unused8) {
                            }
                            int i56 = i28 + 32;
                            try {
                                byte[] bArr9 = {0, 0, 0, 0};
                                byte[] bytes21 = aVar.c.getBytes("GBK");
                                System.arraycopy(bytes21, 0, bArr5, i56, bytes21.length);
                            } catch (Throwable unused9) {
                            }
                            int i57 = i56 + 4;
                            try {
                                byte[] bArr10 = {0, 0, 0, 0};
                                byte[] bytes22 = aVar.d.getBytes("GBK");
                                System.arraycopy(bytes22, 0, bArr5, i57, bytes22.length);
                            } catch (Throwable unused10) {
                            }
                            int i58 = i57 + 4;
                            try {
                                if (aVar.f > 127) {
                                    try {
                                        aVar.f = 0;
                                    } catch (Throwable unused11) {
                                        int i59 = i58 + 1;
                                        byte[] e3 = asf.e(aVar.e, new byte[4]);
                                        System.arraycopy(e3, 0, bArr5, i59, e3.length);
                                        int i60 = i59 + 4;
                                        byte[] e4 = asf.e(0, new byte[4]);
                                        System.arraycopy(e4, 0, bArr5, i60, e4.length);
                                        i27 = i60 + 4;
                                    }
                                } else if (aVar.f < -128) {
                                    try {
                                        aVar.f = 0;
                                    } catch (Throwable unused12) {
                                    }
                                }
                                bArr5[i58] = (byte) aVar.f;
                            } catch (Throwable unused13) {
                            }
                            int i592 = i58 + 1;
                            try {
                                byte[] e32 = asf.e(aVar.e, new byte[4]);
                                System.arraycopy(e32, 0, bArr5, i592, e32.length);
                            } catch (Throwable unused14) {
                            }
                            int i602 = i592 + 4;
                            try {
                                byte[] e42 = asf.e(0, new byte[4]);
                                System.arraycopy(e42, 0, bArr5, i602, e42.length);
                            } catch (Throwable unused15) {
                            }
                            i27 = i602 + 4;
                        }
                    }
                    length2 = this.bFe == null ? this.bFe.length : 0;
                    byte[] d212 = asf.d(length2, (byte[]) null);
                    System.arraycopy(d212, 0, bArr5, i27, d212.length);
                    int length322 = i27 + d212.length;
                    if (length2 > 0) {
                        System.arraycopy(this.bFe, 0, bArr5, length322, this.bFe.length);
                        length322 += this.bFe.length;
                    }
                    byte[] bArr62 = new byte[length322];
                    System.arraycopy(bArr5, 0, bArr62, 0, length322);
                    CRC32 crc322 = new CRC32();
                    crc322.update(bArr62);
                    byte[] bU2 = asf.bU(crc322.getValue());
                    byte[] bArr72 = new byte[bU2.length + length322];
                    System.arraycopy(bArr62, 0, bArr72, 0, length322);
                    System.arraycopy(bU2, 0, bArr72, length322, bU2.length);
                    return bArr72;
                }
                bArr5[i17] = 0;
                i19 = i17 + 1;
                ArrayList<ark> arrayList322 = this.z;
                int size222 = arrayList322.size();
                if ((this.w & 4) == 4) {
                }
                bArr5[i19] = 0;
                b = 1;
                i20 = i19 + 1;
                if (this.B.length() != 0) {
                }
                int i37222 = i20 + b;
                ArrayList<ScanResult> arrayList2222 = this.bFc;
                min = Math.min(arrayList2222.size(), 15);
                if (min != 0) {
                }
                bArr5[length] = 0;
                int i38222 = length + 1;
                bytes = this.J.getBytes("GBK");
                if (bytes.length > 127) {
                }
                if (bytes == null) {
                }
            }
        } else {
            byte[] a4 = a(this.q);
            bArr5[i10] = (byte) a4.length;
            int i61 = i10 + 1;
            System.arraycopy(a4, 0, bArr5, i61, a4.length);
            i11 = i61 + a4.length;
            byte[] bytes122 = this.s.getBytes("GBK");
            bArr5[i11] = (byte) bytes122.length;
            i11++;
            System.arraycopy(bytes122, 0, bArr5, i11, bytes122.length);
            i12 = i11 + bytes122.length;
            byte[] bytes132 = this.t.getBytes("GBK");
            bArr5[i12] = (byte) bytes132.length;
            i12++;
            System.arraycopy(bytes132, 0, bArr5, i12, bytes132.length);
            i13 = i12 + bytes132.length;
            if (TextUtils.isEmpty(this.F)) {
            }
        }
    }
}
