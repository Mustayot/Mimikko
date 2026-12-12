package kotlin.text;

import def.ber;
import def.bxp;
import def.bzs;
import def.cka;
import def.ckb;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.math.MathContext;
import kotlin.ad;

/* compiled from: StringNumberConversions.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\\\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0005\n\u0002\b\u0004\n\u0002\u0010\u0006\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0007\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0010\n\n\u0002\b\u0005\u001a4\u0010\u0000\u001a\u0004\u0018\u0001H\u0001\"\u0004\b\u0000\u0010\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u0002H\u00010\u0005H\u0083\b¢\u0006\u0004\b\u0006\u0010\u0007\u001a\r\u0010\b\u001a\u00020\t*\u00020\u0003H\u0087\b\u001a\u0015\u0010\b\u001a\u00020\t*\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0087\b\u001a\u000e\u0010\f\u001a\u0004\u0018\u00010\t*\u00020\u0003H\u0007\u001a\u0016\u0010\f\u001a\u0004\u0018\u00010\t*\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0007\u001a\r\u0010\r\u001a\u00020\u000e*\u00020\u0003H\u0087\b\u001a\u0015\u0010\r\u001a\u00020\u000e*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b\u001a\u000e\u0010\u0011\u001a\u0004\u0018\u00010\u000e*\u00020\u0003H\u0007\u001a\u0016\u0010\u0011\u001a\u0004\u0018\u00010\u000e*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0007\u001a\r\u0010\u0012\u001a\u00020\u0013*\u00020\u0003H\u0087\b\u001a\r\u0010\u0014\u001a\u00020\u0015*\u00020\u0003H\u0087\b\u001a\u0015\u0010\u0014\u001a\u00020\u0015*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b\u001a\u0013\u0010\u0016\u001a\u0004\u0018\u00010\u0015*\u00020\u0003H\u0007¢\u0006\u0002\u0010\u0017\u001a\u001b\u0010\u0016\u001a\u0004\u0018\u00010\u0015*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0007¢\u0006\u0002\u0010\u0018\u001a\r\u0010\u0019\u001a\u00020\u001a*\u00020\u0003H\u0087\b\u001a\u0013\u0010\u001b\u001a\u0004\u0018\u00010\u001a*\u00020\u0003H\u0007¢\u0006\u0002\u0010\u001c\u001a\r\u0010\u001d\u001a\u00020\u001e*\u00020\u0003H\u0087\b\u001a\u0013\u0010\u001f\u001a\u0004\u0018\u00010\u001e*\u00020\u0003H\u0007¢\u0006\u0002\u0010 \u001a\r\u0010!\u001a\u00020\u0010*\u00020\u0003H\u0087\b\u001a\u0015\u0010!\u001a\u00020\u0010*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b\u001a\u0013\u0010\"\u001a\u0004\u0018\u00010\u0010*\u00020\u0003H\u0007¢\u0006\u0002\u0010#\u001a\u001b\u0010\"\u001a\u0004\u0018\u00010\u0010*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0007¢\u0006\u0002\u0010$\u001a\r\u0010%\u001a\u00020&*\u00020\u0003H\u0087\b\u001a\u0015\u0010%\u001a\u00020&*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b\u001a\u0013\u0010'\u001a\u0004\u0018\u00010&*\u00020\u0003H\u0007¢\u0006\u0002\u0010(\u001a\u001b\u0010'\u001a\u0004\u0018\u00010&*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0007¢\u0006\u0002\u0010)\u001a\r\u0010*\u001a\u00020+*\u00020\u0003H\u0087\b\u001a\u0015\u0010*\u001a\u00020+*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b\u001a\u0013\u0010,\u001a\u0004\u0018\u00010+*\u00020\u0003H\u0007¢\u0006\u0002\u0010-\u001a\u001b\u0010,\u001a\u0004\u0018\u00010+*\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0007¢\u0006\u0002\u0010.\u001a\u0015\u0010/\u001a\u00020\u0003*\u00020\u00152\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b\u001a\u0015\u0010/\u001a\u00020\u0003*\u00020\u00102\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b\u001a\u0015\u0010/\u001a\u00020\u0003*\u00020&2\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b\u001a\u0015\u0010/\u001a\u00020\u0003*\u00020+2\u0006\u0010\u000f\u001a\u00020\u0010H\u0087\b¨\u00060"}, aMD = {"screenFloatValue", "T", "str", "", "parse", "Lkotlin/Function1;", "screenFloatValue$StringsKt__StringNumberConversionsKt", "(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;", "toBigDecimal", "Ljava/math/BigDecimal;", "mathContext", "Ljava/math/MathContext;", "toBigDecimalOrNull", "toBigInteger", "Ljava/math/BigInteger;", "radix", "", "toBigIntegerOrNull", "toBoolean", "", "toByte", "", "toByteOrNull", "(Ljava/lang/String;)Ljava/lang/Byte;", "(Ljava/lang/String;I)Ljava/lang/Byte;", "toDouble", "", "toDoubleOrNull", "(Ljava/lang/String;)Ljava/lang/Double;", "toFloat", "", "toFloatOrNull", "(Ljava/lang/String;)Ljava/lang/Float;", "toInt", "toIntOrNull", "(Ljava/lang/String;)Ljava/lang/Integer;", "(Ljava/lang/String;I)Ljava/lang/Integer;", "toLong", "", "toLongOrNull", "(Ljava/lang/String;)Ljava/lang/Long;", "(Ljava/lang/String;I)Ljava/lang/Long;", "toShort", "", "toShortOrNull", "(Ljava/lang/String;)Ljava/lang/Short;", "(Ljava/lang/String;I)Ljava/lang/Short;", "toString", "kotlin-stdlib"}, aME = "kotlin/text/StringsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
class u extends t {
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final String g(byte b, int i) {
        String num = Integer.toString(b, a.rX(a.rX(i)));
        bzs.f(num, "java.lang.Integer.toStri…(this, checkRadix(radix))");
        return num;
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final String e(short s, int i) {
        String num = Integer.toString(s, a.rX(a.rX(i)));
        bzs.f(num, "java.lang.Integer.toStri…(this, checkRadix(radix))");
        return num;
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final String toString(int i, int i2) {
        String num = Integer.toString(i, a.rX(i2));
        bzs.f(num, "java.lang.Integer.toStri…(this, checkRadix(radix))");
        return num;
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final String toString(long j, int i) {
        String l = Long.toString(j, a.rX(i));
        bzs.f(l, "java.lang.Long.toString(this, checkRadix(radix))");
        return l;
    }

    @kotlin.internal.f
    private static final boolean nv(@cka String str) {
        return Boolean.parseBoolean(str);
    }

    @kotlin.internal.f
    private static final byte nw(@cka String str) {
        return Byte.parseByte(str);
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte L(@cka String str, int i) {
        return Byte.parseByte(str, a.rX(i));
    }

    @kotlin.internal.f
    private static final short nx(@cka String str) {
        return Short.parseShort(str);
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short M(@cka String str, int i) {
        return Short.parseShort(str, a.rX(i));
    }

    @kotlin.internal.f
    private static final int ny(@cka String str) {
        return Integer.parseInt(str);
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final int N(@cka String str, int i) {
        return Integer.parseInt(str, a.rX(i));
    }

    @kotlin.internal.f
    private static final long nz(@cka String str) {
        return Long.parseLong(str);
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final long O(@cka String str, int i) {
        return Long.parseLong(str, a.rX(i));
    }

    @kotlin.internal.f
    private static final float nA(@cka String str) {
        return Float.parseFloat(str);
    }

    @kotlin.internal.f
    private static final double nB(@cka String str) {
        return Double.parseDouble(str);
    }

    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Byte nC(@cka String str) {
        bzs.j(str, "$receiver");
        return p.P(str, 10);
    }

    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Byte P(@cka String str, int i) {
        int intValue;
        bzs.j(str, "$receiver");
        Integer R = p.R(str, i);
        if (R == null || (intValue = R.intValue()) < -128 || intValue > 127) {
            return null;
        }
        return Byte.valueOf((byte) intValue);
    }

    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Short nD(@cka String str) {
        bzs.j(str, "$receiver");
        return p.Q(str, 10);
    }

    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Short Q(@cka String str, int i) {
        int intValue;
        bzs.j(str, "$receiver");
        Integer R = p.R(str, i);
        if (R == null || (intValue = R.intValue()) < -32768 || intValue > 32767) {
            return null;
        }
        return Short.valueOf((short) intValue);
    }

    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Integer nE(@cka String str) {
        bzs.j(str, "$receiver");
        return p.R(str, 10);
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x0037 A[LOOP:0: B:14:0x0037->B:21:0x004f, LOOP_START, PHI: r2 r3
  0x0037: PHI (r2v2 int) = (r2v0 int), (r2v4 int) binds: [B:13:0x0035, B:21:0x004f] A[DONT_GENERATE, DONT_INLINE]
  0x0037: PHI (r3v4 int) = (r3v3 int), (r3v5 int) binds: [B:13:0x0035, B:21:0x004f] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0054  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0059  */
    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final Integer R(@cka String str, int i) {
        int i2;
        boolean z;
        int i3;
        int i4;
        bzs.j(str, "$receiver");
        a.rX(i);
        int length = str.length();
        if (length == 0) {
            return null;
        }
        int i5 = 0;
        char charAt = str.charAt(0);
        int i6 = -2147483647;
        if (charAt >= '0') {
            i2 = 0;
        } else {
            if (length == 1) {
                return null;
            }
            if (charAt == '-') {
                i6 = Integer.MIN_VALUE;
                i2 = 1;
                z = true;
                int i7 = i6 / i;
                i3 = length - 1;
                if (i2 <= i3) {
                    while (true) {
                        int a = a.a(str.charAt(i2), i);
                        if (a < 0 || i5 < i7 || (i4 = i5 * i) < i6 + a) {
                            return null;
                        }
                        i5 = i4 - a;
                        if (i2 == i3) {
                            break;
                        }
                        i2++;
                    }
                }
                return !z ? Integer.valueOf(i5) : Integer.valueOf(-i5);
            }
            if (charAt != '+') {
                return null;
            }
            i2 = 1;
        }
        z = false;
        int i72 = i6 / i;
        i3 = length - 1;
        if (i2 <= i3) {
        }
        if (!z) {
        }
    }

    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Long nF(@cka String str) {
        bzs.j(str, "$receiver");
        return p.S(str, 10);
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x003f A[LOOP:0: B:14:0x003f->B:22:0x0063, LOOP_START, PHI: r3 r4 r14
  0x003f: PHI (r3v1 java.lang.Long) = (r3v0 java.lang.Long), (r3v3 java.lang.Long) binds: [B:13:0x003d, B:22:0x0063] A[DONT_GENERATE, DONT_INLINE]
  0x003f: PHI (r4v3 int) = (r4v2 int), (r4v5 int) binds: [B:13:0x003d, B:22:0x0063] A[DONT_GENERATE, DONT_INLINE]
  0x003f: PHI (r14v2 long) = (r14v0 long), (r14v4 long) binds: [B:13:0x003d, B:22:0x0063] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0069  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x006e  */
    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final Long S(@cka String str, int i) {
        boolean z;
        int i2;
        bzs.j(str, "$receiver");
        a.rX(i);
        int length = str.length();
        Long l = null;
        if (length == 0) {
            return null;
        }
        int i3 = 0;
        char charAt = str.charAt(0);
        long j = -9223372036854775807L;
        if (charAt < '0') {
            if (length == 1) {
                return null;
            }
            if (charAt == '-') {
                j = Long.MIN_VALUE;
                i3 = 1;
                z = true;
                long j2 = i;
                long j3 = j / j2;
                long j4 = 0;
                i2 = length - 1;
                if (i3 <= i2) {
                    while (true) {
                        int a = a.a(str.charAt(i3), i);
                        if (a < 0 || j4 < j3) {
                            return l;
                        }
                        long j5 = j4 * j2;
                        int i4 = i3;
                        long j6 = a;
                        if (j5 >= j + j6) {
                            j4 = j5 - j6;
                            if (i4 == i2) {
                                break;
                            }
                            i3 = i4 + 1;
                            l = null;
                        } else {
                            return null;
                        }
                    }
                }
                return !z ? Long.valueOf(j4) : Long.valueOf(-j4);
            }
            if (charAt != '+') {
                return null;
            }
            i3 = 1;
        }
        z = false;
        long j22 = i;
        long j32 = j / j22;
        long j42 = 0;
        i2 = length - 1;
        if (i3 <= i2) {
        }
        if (!z) {
        }
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger nI(@cka String str) {
        return new BigInteger(str);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger T(@cka String str, int i) {
        return new BigInteger(str, a.rX(i));
    }

    @ckb
    @ad(aMJ = ber.VERSION_NAME)
    public static final BigInteger nJ(@cka String str) {
        bzs.j(str, "$receiver");
        return p.U(str, 10);
    }

    @ckb
    @ad(aMJ = ber.VERSION_NAME)
    public static final BigInteger U(@cka String str, int i) {
        bzs.j(str, "$receiver");
        a.rX(i);
        int length = str.length();
        switch (length) {
            case 0:
                return null;
            case 1:
                if (a.a(str.charAt(0), i) < 0) {
                    return null;
                }
                break;
            default:
                for (int i2 = str.charAt(0) == '-' ? 1 : 0; i2 < length; i2++) {
                    if (a.a(str.charAt(i2), i) < 0) {
                        return null;
                    }
                }
                break;
        }
        return new BigInteger(str, a.rX(i));
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal nK(@cka String str) {
        return new BigDecimal(str);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal a(@cka String str, MathContext mathContext) {
        return new BigDecimal(str, mathContext);
    }

    private static final <T> T a(String str, bxp<? super String, ? extends T> bxpVar) {
        try {
            if (o.dRL.matches(str)) {
                return bxpVar.invoke(str);
            }
            return null;
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Float nG(@cka String str) {
        bzs.j(str, "$receiver");
        try {
            if (o.dRL.matches(str)) {
                return Float.valueOf(Float.parseFloat(str));
            }
            return null;
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    @ckb
    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Double nH(@cka String str) {
        bzs.j(str, "$receiver");
        try {
            if (o.dRL.matches(str)) {
                return Double.valueOf(Double.parseDouble(str));
            }
            return null;
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    @ckb
    @ad(aMJ = ber.VERSION_NAME)
    public static final BigDecimal nL(@cka String str) {
        bzs.j(str, "$receiver");
        try {
            if (o.dRL.matches(str)) {
                return new BigDecimal(str);
            }
            return null;
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    @ckb
    @ad(aMJ = ber.VERSION_NAME)
    public static final BigDecimal b(@cka String str, @cka MathContext mathContext) {
        bzs.j(str, "$receiver");
        bzs.j(mathContext, "mathContext");
        try {
            if (o.dRL.matches(str)) {
                return new BigDecimal(str, mathContext);
            }
            return null;
        } catch (NumberFormatException unused) {
            return null;
        }
    }
}
