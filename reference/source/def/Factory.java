/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chf
 * 原始类名 : Factory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import def.JoinPointImpl;
import java.lang.reflect.Constructor;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.util.Hashtable;
import java.util.StringTokenizer;

/* compiled from: Factory.java */
/* loaded from: classes3.dex */
public final class Factory {
    private static Object[] ebA;
    static Class ebB;
    static Hashtable ebz = new Hashtable();
    int count = 0;
    Class ebx;
    ClassLoader eby;
    String filename;

    static {
        ebz.put("void", Void.TYPE);
        ebz.put("boolean", Boolean.TYPE);
        ebz.put("byte", Byte.TYPE);
        ebz.put("char", Character.TYPE);
        ebz.put("short", Short.TYPE);
        ebz.put("int", Integer.TYPE);
        ebz.put("long", Long.TYPE);
        ebz.put("float", Float.TYPE);
        ebz.put("double", Double.TYPE);
        ebA = new Object[0];
    }

    static Class a(String str, ClassLoader classLoader) {
        if (str.equals(ckn.ANY_MARKER)) {
            return null;
        }
        Class cls = (Class) ebz.get(str);
        if (cls != null) {
            return cls;
        }
        try {
            if (classLoader == null) {
                return Class.forName(str);
            }
            return Class.forName(str, false, classLoader);
        } catch (ClassNotFoundException unused) {
            if (ebB != null) {
                return ebB;
            }
            Class ph = ph("java.lang.ClassNotFoundException");
            ebB = ph;
            return ph;
        }
    }

    static Class ph(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError(e.getMessage());
        }
    }

    public chf(String str, Class cls) {
        this.filename = str;
        this.ebx = cls;
        this.eby = cls.getClassLoader();
    }

    public cfr.b a(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, int i) {
        org.aspectj.lang.reflect.t b = b(str2, str3, str4, str5, str6, str7, str8);
        int i2 = this.count;
        this.count = i2 + 1;
        return new JoinPointImpl.b(i2, str, b, cD(i, -1));
    }

    public cfr.b a(String str, String str2, String str3, String str4, String str5, String str6, String str7, int i) {
        org.aspectj.lang.reflect.t b = b(str2, str3, str4, str5, str6, "", str7);
        int i2 = this.count;
        this.count = i2 + 1;
        return new JoinPointImpl.b(i2, str, b, cD(i, -1));
    }

    public cfr.b a(String str, cfu cfuVar, org.aspectj.lang.reflect.ab abVar) {
        int i = this.count;
        this.count = i + 1;
        return new JoinPointImpl.b(i, str, cfuVar, abVar);
    }

    public cfr.b a(String str, cfu cfuVar, int i, int i2) {
        int i3 = this.count;
        this.count = i3 + 1;
        return new JoinPointImpl.b(i3, str, cfuVar, cD(i, i2));
    }

    public cfr.b a(String str, cfu cfuVar, int i) {
        int i2 = this.count;
        this.count = i2 + 1;
        return new JoinPointImpl.b(i2, str, cfuVar, cD(i, -1));
    }

    public cfr.a b(String str, cfu cfuVar, org.aspectj.lang.reflect.ab abVar) {
        int i = this.count;
        this.count = i + 1;
        return new JoinPointImpl.a(i, str, cfuVar, abVar);
    }

    public cfr.a b(String str, cfu cfuVar, int i, int i2) {
        int i3 = this.count;
        this.count = i3 + 1;
        return new JoinPointImpl.a(i3, str, cfuVar, cD(i, i2));
    }

    public cfr.a b(String str, cfu cfuVar, int i) {
        int i2 = this.count;
        this.count = i2 + 1;
        return new JoinPointImpl.a(i2, str, cfuVar, cD(i, -1));
    }

    public static cfr.b a(Member member) {
        chk cheVar;
        String str;
        if (member instanceof Method) {
            Method method = (Method) member;
            chk chlVar = new MethodSignatureImpl(method.getModifiers(), method.getName(), method.getDeclaringClass(), method.getParameterTypes(), new String[method.getParameterTypes().length], method.getExceptionTypes(), method.getReturnType());
            str = cfr.eaL;
            cheVar = chlVar;
        } else if (member instanceof Constructor) {
            Constructor constructor = (Constructor) member;
            cheVar = new ConstructorSignatureImpl(constructor.getModifiers(), constructor.getDeclaringClass(), constructor.getParameterTypes(), new String[constructor.getParameterTypes().length], constructor.getExceptionTypes());
            str = cfr.eaN;
        } else {
            throw new IllegalArgumentException("member must be either a method or constructor");
        }
        return new JoinPointImpl.a(-1, str, cheVar, null);
    }

    public static cfr a(cfr.b bVar, Object obj, Object obj2) {
        return new JoinPointImpl(bVar, obj, obj2, ebA);
    }

    public static cfr a(cfr.b bVar, Object obj, Object obj2, Object obj3) {
        return new JoinPointImpl(bVar, obj, obj2, new Object[]{obj3});
    }

    public static cfr a(cfr.b bVar, Object obj, Object obj2, Object obj3, Object obj4) {
        return new JoinPointImpl(bVar, obj, obj2, new Object[]{obj3, obj4});
    }

    public static cfr a(cfr.b bVar, Object obj, Object obj2, Object[] objArr) {
        return new JoinPointImpl(bVar, obj, obj2, objArr);
    }

    public org.aspectj.lang.reflect.t pj(String str) {
        chl chlVar = new MethodSignatureImpl(str);
        chlVar.a(this.eby);
        return chlVar;
    }

    public org.aspectj.lang.reflect.t b(String str, String str2, String str3, String str4, String str5, String str6, String str7) {
        int parseInt = Integer.parseInt(str, 16);
        Class a = a(str3, this.eby);
        StringTokenizer stringTokenizer = new StringTokenizer(str4, ":");
        int countTokens = stringTokenizer.countTokens();
        Class[] clsArr = new Class[countTokens];
        for (int i = 0; i < countTokens; i++) {
            clsArr[i] = a(stringTokenizer.nextToken(), this.eby);
        }
        StringTokenizer stringTokenizer2 = new StringTokenizer(str5, ":");
        int countTokens2 = stringTokenizer2.countTokens();
        String[] strArr = new String[countTokens2];
        for (int i2 = 0; i2 < countTokens2; i2++) {
            strArr[i2] = stringTokenizer2.nextToken();
        }
        StringTokenizer stringTokenizer3 = new StringTokenizer(str6, ":");
        int countTokens3 = stringTokenizer3.countTokens();
        Class[] clsArr2 = new Class[countTokens3];
        for (int i3 = 0; i3 < countTokens3; i3++) {
            clsArr2[i3] = a(stringTokenizer3.nextToken(), this.eby);
        }
        return new MethodSignatureImpl(parseInt, str2, a, clsArr, strArr, clsArr2, a(str7, this.eby));
    }

    public org.aspectj.lang.reflect.t a(int i, String str, Class cls, Class[] clsArr, String[] strArr, Class[] clsArr2, Class cls2) {
        chl chlVar = new MethodSignatureImpl(i, str, cls, clsArr, strArr, clsArr2, cls2);
        chlVar.a(this.eby);
        return chlVar;
    }

    public org.aspectj.lang.reflect.g pk(String str) {
        che cheVar = new ConstructorSignatureImpl(str);
        cheVar.a(this.eby);
        return cheVar;
    }

    public org.aspectj.lang.reflect.g a(String str, String str2, String str3, String str4, String str5) {
        int parseInt = Integer.parseInt(str, 16);
        Class a = a(str2, this.eby);
        StringTokenizer stringTokenizer = new StringTokenizer(str3, ":");
        int countTokens = stringTokenizer.countTokens();
        Class[] clsArr = new Class[countTokens];
        for (int i = 0; i < countTokens; i++) {
            clsArr[i] = a(stringTokenizer.nextToken(), this.eby);
        }
        StringTokenizer stringTokenizer2 = new StringTokenizer(str4, ":");
        int countTokens2 = stringTokenizer2.countTokens();
        String[] strArr = new String[countTokens2];
        for (int i2 = 0; i2 < countTokens2; i2++) {
            strArr[i2] = stringTokenizer2.nextToken();
        }
        StringTokenizer stringTokenizer3 = new StringTokenizer(str5, ":");
        int countTokens3 = stringTokenizer3.countTokens();
        Class[] clsArr2 = new Class[countTokens3];
        for (int i3 = 0; i3 < countTokens3; i3++) {
            clsArr2[i3] = a(stringTokenizer3.nextToken(), this.eby);
        }
        che cheVar = new ConstructorSignatureImpl(parseInt, a, clsArr, strArr, clsArr2);
        cheVar.a(this.eby);
        return cheVar;
    }

    public org.aspectj.lang.reflect.g a(int i, Class cls, Class[] clsArr, String[] strArr, Class[] clsArr2) {
        che cheVar = new ConstructorSignatureImpl(i, cls, clsArr, strArr, clsArr2);
        cheVar.a(this.eby);
        return cheVar;
    }

    public org.aspectj.lang.reflect.l pl(String str) {
        chg chgVar = new FieldSignatureImpl(str);
        chgVar.a(this.eby);
        return chgVar;
    }

    public org.aspectj.lang.reflect.l h(String str, String str2, String str3, String str4) {
        chg chgVar = new FieldSignatureImpl(Integer.parseInt(str, 16), str2, a(str3, this.eby), a(str4, this.eby));
        chgVar.a(this.eby);
        return chgVar;
    }

    public org.aspectj.lang.reflect.l a(int i, String str, Class cls, Class cls2) {
        chg chgVar = new FieldSignatureImpl(i, str, cls, cls2);
        chgVar.a(this.eby);
        return chgVar;
    }

    public org.aspectj.lang.reflect.b pm(String str) {
        chb chbVar = new AdviceSignatureImpl(str);
        chbVar.a(this.eby);
        return chbVar;
    }

    public org.aspectj.lang.reflect.b c(String str, String str2, String str3, String str4, String str5, String str6, String str7) {
        int parseInt = Integer.parseInt(str, 16);
        Class a = a(str3, this.eby);
        StringTokenizer stringTokenizer = new StringTokenizer(str4, ":");
        int countTokens = stringTokenizer.countTokens();
        Class[] clsArr = new Class[countTokens];
        for (int i = 0; i < countTokens; i++) {
            clsArr[i] = a(stringTokenizer.nextToken(), this.eby);
        }
        StringTokenizer stringTokenizer2 = new StringTokenizer(str5, ":");
        int countTokens2 = stringTokenizer2.countTokens();
        String[] strArr = new String[countTokens2];
        for (int i2 = 0; i2 < countTokens2; i2++) {
            strArr[i2] = stringTokenizer2.nextToken();
        }
        StringTokenizer stringTokenizer3 = new StringTokenizer(str6, ":");
        int countTokens3 = stringTokenizer3.countTokens();
        Class[] clsArr2 = new Class[countTokens3];
        for (int i3 = 0; i3 < countTokens3; i3++) {
            clsArr2[i3] = a(stringTokenizer3.nextToken(), this.eby);
        }
        chb chbVar = new AdviceSignatureImpl(parseInt, str2, a, clsArr, strArr, clsArr2, a(str7, this.eby));
        chbVar.a(this.eby);
        return chbVar;
    }

    public org.aspectj.lang.reflect.b b(int i, String str, Class cls, Class[] clsArr, String[] strArr, Class[] clsArr2, Class cls2) {
        chb chbVar = new AdviceSignatureImpl(i, str, cls, clsArr, strArr, clsArr2, cls2);
        chbVar.a(this.eby);
        return chbVar;
    }

    public org.aspectj.lang.reflect.m pn(String str) {
        chh chhVar = new InitializerSignatureImpl(str);
        chhVar.a(this.eby);
        return chhVar;
    }

    public org.aspectj.lang.reflect.m aV(String str, String str2) {
        chh chhVar = new InitializerSignatureImpl(Integer.parseInt(str, 16), a(str2, this.eby));
        chhVar.a(this.eby);
        return chhVar;
    }

    public org.aspectj.lang.reflect.m i(int i, Class cls) {
        chh chhVar = new InitializerSignatureImpl(i, cls);
        chhVar.a(this.eby);
        return chhVar;
    }

    public org.aspectj.lang.reflect.e po(String str) {
        chc chcVar = new CatchClauseSignatureImpl(str);
        chcVar.a(this.eby);
        return chcVar;
    }

    public org.aspectj.lang.reflect.e t(String str, String str2, String str3) {
        chc chcVar = new CatchClauseSignatureImpl(a(str, this.eby), a(new StringTokenizer(str2, ":").nextToken(), this.eby), new StringTokenizer(str3, ":").nextToken());
        chcVar.a(this.eby);
        return chcVar;
    }

    public org.aspectj.lang.reflect.e a(Class cls, Class cls2, String str) {
        chc chcVar = new CatchClauseSignatureImpl(cls, cls2, str);
        chcVar.a(this.eby);
        return chcVar;
    }

    public org.aspectj.lang.reflect.r pp(String str) {
        chj chjVar = new LockSignatureImpl(str);
        chjVar.a(this.eby);
        return chjVar;
    }

    public org.aspectj.lang.reflect.r aXg() {
        chj chjVar = new LockSignatureImpl(a("Ljava/lang/Object;", this.eby));
        chjVar.a(this.eby);
        return chjVar;
    }

    public org.aspectj.lang.reflect.r aR(Class cls) {
        chj chjVar = new LockSignatureImpl(cls);
        chjVar.a(this.eby);
        return chjVar;
    }

    public org.aspectj.lang.reflect.ae pq(String str) {
        chp chpVar = new UnlockSignatureImpl(str);
        chpVar.a(this.eby);
        return chpVar;
    }

    public org.aspectj.lang.reflect.ae aXh() {
        chp chpVar = new UnlockSignatureImpl(a("Ljava/lang/Object;", this.eby));
        chpVar.a(this.eby);
        return chpVar;
    }

    public org.aspectj.lang.reflect.ae aS(Class cls) {
        chp chpVar = new UnlockSignatureImpl(cls);
        chpVar.a(this.eby);
        return chpVar;
    }

    public org.aspectj.lang.reflect.ab cD(int i, int i2) {
        return new SourceLocationImpl(this.ebx, this.filename, i);
    }
}
