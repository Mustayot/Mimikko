/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvh
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvh.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* loaded from: classes3.dex */
public class bvh {
    byte[] a;
    int b;
    int c = 0;
    a dMV;

    public static final class a {
        Object a;

        public a(Object obj) {
            this.a = obj;
        }

        public ArrayList H(ArrayList arrayList) {
            return this.a instanceof ArrayList ? (ArrayList) this.a : arrayList;
        }

        public boolean HS() {
            return this.a instanceof String;
        }

        public float aMi() {
            return bD(0.0f);
        }

        public double aMj() {
            return y(0.0d);
        }

        public boolean aMk() {
            return this.a == null;
        }

        public boolean aMl() {
            return this.a instanceof Boolean;
        }

        public boolean aMm() {
            return this.a instanceof Double;
        }

        public boolean aMn() {
            return this.a instanceof Map;
        }

        public float bD(float f) {
            return this.a instanceof Double ? ((Double) this.a).floatValue() : f;
        }

        public boolean isArray() {
            return this.a instanceof ArrayList;
        }

        public Set keySet() {
            if (this.a instanceof Map) {
                return ((Map) this.a).keySet();
            }
            return null;
        }

        public a mT(String str) {
            if (this.a instanceof Map) {
                return (a) ((Map) this.a).get(str);
            }
            return null;
        }

        public int rk(int i) {
            return this.a instanceof Double ? ((Double) this.a).intValue() : i;
        }

        public a rl(int i) {
            if (this.a instanceof ArrayList) {
                return (a) ((ArrayList) this.a).get(i);
            }
            return null;
        }

        public int toInt() {
            return rk(0);
        }

        public String toString() {
            return toString("");
        }

        public String toString(String str) {
            if (this.a instanceof String) {
                return (String) this.a;
            }
            if (this.a instanceof ArrayList) {
                String str2 = String.valueOf(str) + "[\n";
                Iterator it = ((ArrayList) this.a).iterator();
                while (it.hasNext()) {
                    a aVar = (a) it.next();
                    StringBuilder sb = new StringBuilder(String.valueOf(str2));
                    sb.append(str);
                    sb.append("\t");
                    sb.append(aVar.toString(String.valueOf(str) + "\t"));
                    sb.append("\n");
                    str2 = sb.toString();
                }
                return String.valueOf(str2) + str + "]\n";
            }
            if (!(this.a instanceof Map)) {
                StringBuilder sb2 = new StringBuilder();
                sb2.append(this.a);
                return sb2.toString();
            }
            String str3 = String.valueOf(str) + "{\n";
            Map map = (Map) this.a;
            for (String str4 : map.keySet()) {
                a aVar2 = (a) map.get(str4);
                StringBuilder sb3 = new StringBuilder(String.valueOf(str3));
                sb3.append(str);
                sb3.append("\t");
                sb3.append(str4);
                sb3.append(" : ");
                sb3.append(aVar2.toString(String.valueOf(str) + "\t"));
                sb3.append("\n");
                str3 = sb3.toString();
            }
            return String.valueOf(str3) + str + "}\n";
        }

        public Map w(Map map) {
            return this.a instanceof Map ? (Map) this.a : map;
        }

        public double y(double d) {
            return this.a instanceof Double ? ((Double) this.a).doubleValue() : d;
        }
    }

    public bvh(byte[] bArr) {
        this.a = bArr;
        this.b = bArr.length;
    }

    private static String a(byte[] bArr, int i, int i2, int[] iArr) {
        char c;
        int i3 = i2;
        StringBuffer stringBuffer = null;
        int i4 = i3;
        while (i4 < i) {
            char c2 = (char) (bArr[i4] & com.liulishuo.filedownloader.model.b.bAr);
            if (c2 == '\"') {
                iArr[0] = i4 + 1;
                if (stringBuffer == null) {
                    return new String(bArr, i2, i4 - i2);
                }
                int i5 = i4 - 1;
                if (i5 > i3) {
                    stringBuffer.append(new String(bArr, i3, i5 - i3));
                }
                return stringBuffer.toString();
            }
            if (c2 == '\\') {
                if (stringBuffer == null) {
                    stringBuffer = new StringBuffer();
                }
                if (i4 > i3) {
                    stringBuffer.append(new String(bArr, i3, i4 - i3));
                }
                i4++;
                if (i4 >= i) {
                    throw new Exception("parse string/escape error");
                }
                char c3 = (char) (bArr[i4] & com.liulishuo.filedownloader.model.b.bAr);
                if (c3 == '\"') {
                    stringBuffer.append(kotlin.text.aa.dRP);
                } else if (c3 == '/') {
                    stringBuffer.append('/');
                } else if (c3 != '\\') {
                    if (c3 == 'b') {
                        c = '\b';
                    } else if (c3 == 'f') {
                        c = '\f';
                    } else if (c3 == 'n') {
                        c = '\n';
                    } else if (c3 != 'r') {
                        switch (c3) {
                            case 't':
                                c = '\t';
                                break;
                            case 'u':
                                throw new Exception("parse string/unicode escape not supported");
                        }
                    } else {
                        c = '\r';
                    }
                    stringBuffer.append(c);
                } else {
                    stringBuffer.append('\\');
                }
                i3 = i4 + 1;
                continue;
            }
            i4++;
        }
        throw new Exception("parse string/illegal end");
    }

    public static a aj(byte[] bArr) {
        return new bvh(bArr).aMh();
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x0041, code lost:
    
        if (r4 == false) goto L52;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0045, code lost:
    
        if (r14 < r13) goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x004a, code lost:
    
        r8 = (char) (r12[r14] & com.liulishuo.filedownloader.model.b.bAr);
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x004f, code lost:
    
        if (r8 == '\n') goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x0051, code lost:
    
        if (r8 == ':') goto L63;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0053, code lost:
    
        if (r8 == '}') goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x005d, code lost:
    
        throw new java.lang.Exception("illegal '}' position");
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00a3, code lost:
    
        r14 = r14 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x005e, code lost:
    
        r6 = r14 + 1;
        r14 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0062, code lost:
    
        if (r14 == false) goto L57;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0064, code lost:
    
        r6 = d(r12, r13, r6, r2);
        r8 = r2[0];
        r0.put(r5, r6);
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x006d, code lost:
    
        if (r8 < r13) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x0070, code lost:
    
        r6 = (char) (r12[r8] & com.liulishuo.filedownloader.model.b.bAr);
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x0075, code lost:
    
        if (r6 == '\n') goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0079, code lost:
    
        if (r6 == ',') goto L59;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x007b, code lost:
    
        if (r6 == '}') goto L58;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x007e, code lost:
    
        r15[0] = r8 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x0086, code lost:
    
        return new def.bvh.a(r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x0093, code lost:
    
        r8 = r8 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x0087, code lost:
    
        continue;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0087, code lost:
    
        r4 = r14;
        r14 = r8 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x008e, code lost:
    
        r11.c++;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x009d, code lost:
    
        throw new java.lang.Exception("':' not found");
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x009e, code lost:
    
        r11.c++;
     */
    /* JADX WARN: Code restructure failed: missing block: B:57:0x0047, code lost:
    
        r6 = r14;
        r14 = false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x00ad, code lost:
    
        throw new java.lang.Exception("key not found");
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private a b(byte[] bArr, int i, int i2, int[] iArr) {
        HashMap hashMap = new HashMap();
        int[] iArr2 = new int[1];
        String str = null;
        boolean z = false;
        while (i2 < i) {
            while (true) {
                if (i2 >= i) {
                    break;
                }
                char c = (char) (bArr[i2] & com.liulishuo.filedownloader.model.b.bAr);
                if (c == '\"') {
                    str = a(bArr, i, i2 + 1, iArr2);
                    i2 = iArr2[0];
                    z = true;
                    break;
                }
                if (c == ':') {
                    throw new Exception("illegal ':' position");
                }
                if (c == '}') {
                    iArr[0] = i2 + 1;
                    return new a(hashMap);
                }
                i2++;
            }
        }
        throw new Exception("illegal end of parseObject");
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0032, code lost:
    
        continue;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private a c(byte[] bArr, int i, int i2, int[] iArr) {
        ArrayList arrayList = new ArrayList();
        int[] iArr2 = new int[1];
        while (i2 < i) {
            a d = d(bArr, i, i2, iArr2);
            int i3 = iArr2[0];
            arrayList.add(d);
            while (i3 < i) {
                char c = (char) (bArr[i3] & com.liulishuo.filedownloader.model.b.bAr);
                if (c == '\n') {
                    this.c++;
                } else if (c != ',') {
                    if (c == ']') {
                        iArr[0] = i3 + 1;
                        return new a(arrayList);
                    }
                }
                i3++;
            }
            i2 = i3 + 1;
        }
        throw new Exception("illegal end of parseObject");
    }

    private a d(byte[] bArr, int i, int i2, int[] iArr) {
        while (i2 < i) {
            char c = (char) (bArr[i2] & com.liulishuo.filedownloader.model.b.bAr);
            if (c != '\n') {
                if (c == '\"') {
                    return new a(a(bArr, i, i2 + 1, iArr));
                }
                if (c == '[') {
                    return c(bArr, i, i2 + 1, iArr);
                }
                if (c == 'f') {
                    if (i2 + 4 < i) {
                        return new a(Boolean.FALSE);
                    }
                    throw new Exception("parse false / " + i(bArr, i, i2));
                }
                if (c == 'n') {
                    if (i2 + 3 < i) {
                        return null;
                    }
                    throw new Exception("parse null / " + i(bArr, i, i2));
                }
                if (c == 't') {
                    if (i2 + 3 < i) {
                        return new a(Boolean.TRUE);
                    }
                    throw new Exception("parse true / " + i(bArr, i, i2));
                }
                if (c == '{') {
                    return b(bArr, i, i2 + 1, iArr);
                }
                switch (c) {
                    case ',':
                        throw new Exception("illegal ',' position / " + i(bArr, i, i2));
                    case '-':
                    case '.':
                        return new a(new Double(bvp.e(bArr, i, i2, iArr)));
                    default:
                        switch (c) {
                            case '0':
                            case '1':
                            case '2':
                            case '3':
                            case '4':
                            case '5':
                            case '6':
                            case '7':
                            case '8':
                            case '9':
                                return new a(new Double(bvp.e(bArr, i, i2, iArr)));
                        }
                }
            }
            this.c++;
            i2++;
        }
        throw new Exception("illegal end of value / " + i(bArr, i, i2));
    }

    private String i(byte[] bArr, int i, int i2) {
        int i3 = 0;
        int i4 = 0;
        for (int i5 = 0; i5 < bArr.length; i5++) {
            if (bArr[i5] == 10) {
                i3++;
                i4 = i5 + 1;
            }
            if (i5 == i2) {
                break;
            }
        }
        int i6 = i3;
        int i7 = i4;
        int i8 = i7;
        while (true) {
            if (i8 >= bArr.length) {
                i8 = i7;
                break;
            }
            if (bArr[i8] == 10) {
                break;
            }
            i8++;
        }
        return "line : " + i6 + " (" + new String(bArr, i7, i8 - i7) + ")";
    }

    public static a mS(String str) {
        return new bvh(str.getBytes()).aMh();
    }

    public a aMh() {
        try {
            this.dMV = d(this.a, this.b, 0, new int[1]);
            return this.dMV;
        } catch (Throwable th) {
            throw new Exception("JSON error @line:" + this.c + " / " + th.getMessage(), th);
        }
    }
}
