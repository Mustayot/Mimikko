/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chm
 * 原始类名 : SignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.ref.SoftReference;
import java.util.StringTokenizer;

/* compiled from: SignatureImpl.java */
/* loaded from: classes3.dex */
abstract class SignatureImpl implements Signature {
    static String[] EMPTY_STRING_ARRAY = new String[0];
    static Class[] eaD = new Class[0];
    private static boolean ebK = true;
    static final char ebP = '-';
    static final String ebQ = ":";
    int aVm;
    String ebL;
    Class ebM;
    a ebN;
    private String ebO;
    ClassLoader eby;
    String name;

    /* compiled from: SignatureImpl.java */
    private interface R {
        void e(int i, String str);

        String jl(int i);
    }

    protected abstract String a(cho choVar);

    chm(int i, String str, Class cls) {
        this.aVm = -1;
        this.eby = null;
        this.aVm = i;
        this.name = str;
        this.ebM = cls;
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x0028  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0020  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    String b(cho choVar) {
        String str;
        if (ebK) {
            if (this.ebN == null) {
                try {
                    this.ebN = new ArchTaskExecutor();
                } catch (Throwable unused) {
                    ebK = false;
                }
            } else {
                str = this.ebN.jl(choVar.ecc);
                if (str == null) {
                    str = a(choVar);
                }
                if (ebK) {
                    this.ebN.e(choVar.ecc, str);
                }
                return str;
            }
        }
        str = null;
        if (str == null) {
        }
        if (ebK) {
        }
        return str;
    }

    @Override // def.cfu
    public final String toString() {
        return b(cho.ece);
    }

    @Override // def.cfu
    public final String toShortString() {
        return b(cho.ecd);
    }

    @Override // def.cfu
    public final String aWk() {
        return b(cho.ecf);
    }

    @Override // def.cfu
    public int getModifiers() {
        if (this.aVm == -1) {
            this.aVm = sN(0);
        }
        return this.aVm;
    }

    @Override // def.cfu
    public String getName() {
        if (this.name == null) {
            this.name = sM(1);
        }
        return this.name;
    }

    @Override // def.cfu
    public Class aWs() {
        if (this.ebM == null) {
            this.ebM = sO(2);
        }
        return this.ebM;
    }

    @Override // def.cfu
    public String aWt() {
        if (this.ebL == null) {
            this.ebL = aWs().getName();
        }
        return this.ebL;
    }

    String aT(Class cls) {
        if (cls == null) {
            return "ANONYMOUS";
        }
        if (!cls.isArray()) {
            return cls.getName().replace(kotlin.text.aa.dRQ, '.');
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(aT(cls.getComponentType()));
        stringBuffer.append("[]");
        return stringBuffer.toString();
    }

    String pr(String str) {
        int lastIndexOf = str.lastIndexOf(46);
        return lastIndexOf == -1 ? str : str.substring(lastIndexOf + 1);
    }

    String aU(Class cls) {
        if (cls == null) {
            return "ANONYMOUS";
        }
        if (!cls.isArray()) {
            return pr(cls.getName()).replace(kotlin.text.aa.dRQ, '.');
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(aU(cls.getComponentType()));
        stringBuffer.append("[]");
        return stringBuffer.toString();
    }

    void a(StringBuffer stringBuffer, Class[] clsArr) {
        for (int i = 0; i < clsArr.length; i++) {
            if (i > 0) {
                stringBuffer.append(", ");
            }
            stringBuffer.append(aT(clsArr[i]));
        }
    }

    void b(StringBuffer stringBuffer, Class[] clsArr) {
        for (int i = 0; i < clsArr.length; i++) {
            if (i > 0) {
                stringBuffer.append(", ");
            }
            stringBuffer.append(aU(clsArr[i]));
        }
    }

    void c(StringBuffer stringBuffer, Class[] clsArr) {
        a(stringBuffer, clsArr);
    }

    public void a(ClassLoader classLoader) {
        this.eby = classLoader;
    }

    private ClassLoader aXi() {
        if (this.eby == null) {
            this.eby = getClass().getClassLoader();
        }
        return this.eby;
    }

    public chm(String str) {
        this.aVm = -1;
        this.eby = null;
        this.ebO = str;
    }

    String sM(int i) {
        int indexOf = this.ebO.indexOf(45);
        int i2 = 0;
        while (true) {
            int i3 = i - 1;
            if (i <= 0) {
                break;
            }
            i2 = indexOf + 1;
            indexOf = this.ebO.indexOf(45, i2);
            i = i3;
        }
        if (indexOf == -1) {
            indexOf = this.ebO.length();
        }
        return this.ebO.substring(i2, indexOf);
    }

    int sN(int i) {
        return Integer.parseInt(sM(i), 16);
    }

    Class sO(int i) {
        return chf.a(sM(i), aXi());
    }

    String[] sP(int i) {
        StringTokenizer stringTokenizer = new StringTokenizer(sM(i), ebQ);
        int countTokens = stringTokenizer.countTokens();
        String[] strArr = new String[countTokens];
        for (int i2 = 0; i2 < countTokens; i2++) {
            strArr[i2] = stringTokenizer.nextToken();
        }
        return strArr;
    }

    Class[] sQ(int i) {
        StringTokenizer stringTokenizer = new StringTokenizer(sM(i), ebQ);
        int countTokens = stringTokenizer.countTokens();
        Class[] clsArr = new Class[countTokens];
        for (int i2 = 0; i2 < countTokens; i2++) {
            clsArr[i2] = chf.a(stringTokenizer.nextToken(), aXi());
        }
        return clsArr;
    }

    static void dk(boolean z) {
        ebK = z;
    }

    static boolean aXj() {
        return ebK;
    }

    /* compiled from: SignatureImpl.java */
    private static final class ArchTaskExecutor implements R {
        private SoftReference ebR;

        public b() {
            aXl();
        }

        @Override // def.chm.a
        public String jl(int i) {
            String[] aXk = aXk();
            if (aXk == null) {
                return null;
            }
            return aXk[i];
        }

        @Override // def.chm.a
        public void e(int i, String str) {
            String[] aXk = aXk();
            if (aXk == null) {
                aXk = aXl();
            }
            aXk[i] = str;
        }

        private String[] aXk() {
            return (String[]) this.ebR.get();
        }

        private String[] aXl() {
            String[] strArr = new String[3];
            this.ebR = new SoftReference(strArr);
            return strArr;
        }
    }
}
