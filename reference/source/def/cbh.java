/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbh
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：MathJVM.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbh.smali
 * ========================================================================= */
package def;

/* compiled from: MathJVM.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\"\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u000f\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b7\u001a\u0011\u0010!\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010!\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010!\u001a\u00020\u00142\u0006\u0010#\u001a\u00020\u0014H\u0087\b\u001a\u0011\u0010!\u001a\u00020\u00172\u0006\u0010#\u001a\u00020\u0017H\u0087\b\u001a\u0011\u0010$\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010$\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0010\u0010%\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0007\u001a\u0011\u0010%\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010&\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010&\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0010\u0010'\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0007\u001a\u0011\u0010'\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010(\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010(\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0019\u0010)\u001a\u00020\u00012\u0006\u0010*\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0019\u0010)\u001a\u00020\u00112\u0006\u0010*\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0010\u0010+\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0007\u001a\u0011\u0010+\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010,\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010,\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010-\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010-\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010.\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010.\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010/\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010/\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u00100\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u00100\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u00101\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u00101\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0019\u00102\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u00012\u0006\u0010*\u001a\u00020\u0001H\u0087\b\u001a\u0019\u00102\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u00112\u0006\u0010*\u001a\u00020\u0011H\u0087\b\u001a\u0011\u00103\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u00103\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u00104\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u00104\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0018\u00105\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u00012\u0006\u00106\u001a\u00020\u0001H\u0007\u001a\u0018\u00105\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u00112\u0006\u00106\u001a\u00020\u0011H\u0007\u001a\u0011\u00107\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u00107\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0010\u00108\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0007\u001a\u0010\u00108\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0007\u001a\u0019\u00109\u001a\u00020\u00012\u0006\u0010:\u001a\u00020\u00012\u0006\u0010;\u001a\u00020\u0001H\u0087\b\u001a\u0019\u00109\u001a\u00020\u00112\u0006\u0010:\u001a\u00020\u00112\u0006\u0010;\u001a\u00020\u0011H\u0087\b\u001a\u0019\u00109\u001a\u00020\u00142\u0006\u0010:\u001a\u00020\u00142\u0006\u0010;\u001a\u00020\u0014H\u0087\b\u001a\u0019\u00109\u001a\u00020\u00172\u0006\u0010:\u001a\u00020\u00172\u0006\u0010;\u001a\u00020\u0017H\u0087\b\u001a\u0019\u0010<\u001a\u00020\u00012\u0006\u0010:\u001a\u00020\u00012\u0006\u0010;\u001a\u00020\u0001H\u0087\b\u001a\u0019\u0010<\u001a\u00020\u00112\u0006\u0010:\u001a\u00020\u00112\u0006\u0010;\u001a\u00020\u0011H\u0087\b\u001a\u0019\u0010<\u001a\u00020\u00142\u0006\u0010:\u001a\u00020\u00142\u0006\u0010;\u001a\u00020\u0014H\u0087\b\u001a\u0019\u0010<\u001a\u00020\u00172\u0006\u0010:\u001a\u00020\u00172\u0006\u0010;\u001a\u00020\u0017H\u0087\b\u001a\u0011\u0010=\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010=\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010\u001a\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010\u001a\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010>\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010>\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010?\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010?\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010@\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010@\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010A\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010A\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010B\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010B\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0010\u0010C\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0007\u001a\u0010\u0010C\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0007\u001a\u0015\u0010D\u001a\u00020\u0001*\u00020\u00012\u0006\u0010E\u001a\u00020\u0001H\u0087\b\u001a\u0015\u0010D\u001a\u00020\u0011*\u00020\u00112\u0006\u0010E\u001a\u00020\u0011H\u0087\b\u001a\r\u0010F\u001a\u00020\u0001*\u00020\u0001H\u0087\b\u001a\r\u0010F\u001a\u00020\u0011*\u00020\u0011H\u0087\b\u001a\u0015\u0010G\u001a\u00020\u0001*\u00020\u00012\u0006\u0010H\u001a\u00020\u0001H\u0087\b\u001a\u0015\u0010G\u001a\u00020\u0011*\u00020\u00112\u0006\u0010H\u001a\u00020\u0011H\u0087\b\u001a\r\u0010I\u001a\u00020\u0001*\u00020\u0001H\u0087\b\u001a\r\u0010I\u001a\u00020\u0011*\u00020\u0011H\u0087\b\u001a\u0015\u0010J\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\"\u001a\u00020\u0001H\u0087\b\u001a\u0015\u0010J\u001a\u00020\u0001*\u00020\u00012\u0006\u0010#\u001a\u00020\u0014H\u0087\b\u001a\u0015\u0010J\u001a\u00020\u0011*\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0087\b\u001a\u0015\u0010J\u001a\u00020\u0011*\u00020\u00112\u0006\u0010#\u001a\u00020\u0014H\u0087\b\u001a\f\u0010K\u001a\u00020\u0014*\u00020\u0001H\u0007\u001a\f\u0010K\u001a\u00020\u0014*\u00020\u0011H\u0007\u001a\f\u0010L\u001a\u00020\u0017*\u00020\u0001H\u0007\u001a\f\u0010L\u001a\u00020\u0017*\u00020\u0011H\u0007\u001a\u0015\u0010M\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u001a\u001a\u00020\u0001H\u0087\b\u001a\u0015\u0010M\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u001a\u001a\u00020\u0014H\u0087\b\u001a\u0015\u0010M\u001a\u00020\u0011*\u00020\u00112\u0006\u0010\u001a\u001a\u00020\u0011H\u0087\b\u001a\u0015\u0010M\u001a\u00020\u0011*\u00020\u00112\u0006\u0010\u001a\u001a\u00020\u0014H\u0087\b\"\u0016\u0010\u0000\u001a\u00020\u00018\u0006X\u0087T¢\u0006\b\n\u0000\u0012\u0004\b\u0002\u0010\u0003\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0016\u0010\u0005\u001a\u00020\u00018\u0006X\u0087T¢\u0006\b\n\u0000\u0012\u0004\b\u0006\u0010\u0003\"\u000e\u0010\u0007\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\b\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\t\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\n\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u000b\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u001f\u0010\f\u001a\u00020\u0001*\u00020\u00018Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\r\u0010\u000e\u001a\u0004\b\u000f\u0010\u0010\"\u001f\u0010\f\u001a\u00020\u0011*\u00020\u00118Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\r\u0010\u0012\u001a\u0004\b\u000f\u0010\u0013\"\u001f\u0010\f\u001a\u00020\u0014*\u00020\u00148Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\r\u0010\u0015\u001a\u0004\b\u000f\u0010\u0016\"\u001f\u0010\f\u001a\u00020\u0017*\u00020\u00178Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\r\u0010\u0018\u001a\u0004\b\u000f\u0010\u0019\"\u001f\u0010\u001a\u001a\u00020\u0001*\u00020\u00018Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\u001b\u0010\u000e\u001a\u0004\b\u001c\u0010\u0010\"\u001f\u0010\u001a\u001a\u00020\u0011*\u00020\u00118Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\u001b\u0010\u0012\u001a\u0004\b\u001c\u0010\u0013\"\u001e\u0010\u001a\u001a\u00020\u0014*\u00020\u00148FX\u0087\u0004¢\u0006\f\u0012\u0004\b\u001b\u0010\u0015\u001a\u0004\b\u001c\u0010\u0016\"\u001e\u0010\u001a\u001a\u00020\u0014*\u00020\u00178FX\u0087\u0004¢\u0006\f\u0012\u0004\b\u001b\u0010\u0018\u001a\u0004\b\u001c\u0010\u001d\"\u001f\u0010\u001e\u001a\u00020\u0001*\u00020\u00018Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\u001f\u0010\u000e\u001a\u0004\b \u0010\u0010\"\u001f\u0010\u001e\u001a\u00020\u0011*\u00020\u00118Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\u001f\u0010\u0012\u001a\u0004\b \u0010\u0013¨\u0006N"}, aMD = {"E", "", "E$annotations", "()V", "LN2", "PI", "PI$annotations", "epsilon", "taylor_2_bound", "taylor_n_bound", "upper_taylor_2_bound", "upper_taylor_n_bound", "absoluteValue", "absoluteValue$annotations", "(D)V", "getAbsoluteValue", "(D)D", "", "(F)V", "(F)F", "", "(I)V", "(I)I", "", "(J)V", "(J)J", "sign", "sign$annotations", "getSign", "(J)I", "ulp", "ulp$annotations", "getUlp", "abs", "x", "n", "acos", "acosh", "asin", "asinh", "atan", "atan2", "y", "atanh", "ceil", "cos", "cosh", "exp", "expm1", "floor", "hypot", "ln", "ln1p", "log", "base", "log10", "log2", "max", com.umeng.commonsdk.proguard.g.al, "b", "min", "round", "sin", "sinh", "sqrt", "tan", "tanh", "truncate", "IEEErem", "divisor", "nextDown", "nextTowards", "to", "nextUp", "pow", "roundToInt", "roundToLong", "withSign", "kotlin-stdlib"}, k = 2)
@bwz(name = "MathKt")
/* loaded from: classes3.dex */
public final class cbh {
    public static final double E = 2.718281828459045d;
    public static final double PI = 3.141592653589793d;
    private static final double dPK = Math.log(2.0d);
    private static final double dPL = Math.ulp(1.0d);
    private static final double dPM = Math.sqrt(dPL);
    private static final double dPN = Math.sqrt(dPM);
    private static final double dPO;
    private static final double dPP;

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    public static /* synthetic */ void P(double d) {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    public static /* synthetic */ void R(double d) {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    public static /* synthetic */ void T(double d) {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static /* synthetic */ void aPo() {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static /* synthetic */ void aPp() {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    public static /* synthetic */ void ci(float f) {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    public static /* synthetic */ void ck(float f) {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    public static /* synthetic */ void cm(float f) {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    /* renamed from: do, reason: not valid java name */
    public static /* synthetic */ void m379do(long j) {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static /* synthetic */ void dq(long j) {
    }

    public static final int dr(long j) {
        if (j < 0) {
            return -1;
        }
        return j > 0 ? 1 : 0;
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    public static /* synthetic */ void rI(int i) {
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static /* synthetic */ void rK(int i) {
    }

    public static final int rL(int i) {
        if (i < 0) {
            return -1;
        }
        return i > 0 ? 1 : 0;
    }

    static {
        double d = 1;
        double d2 = dPM;
        Double.isNaN(d);
        dPO = d / d2;
        double d3 = dPN;
        Double.isNaN(d);
        dPP = d / d3;
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double sin(double d) {
        return Math.sin(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double cos(double d) {
        return Math.cos(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double tan(double d) {
        return Math.tan(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double asin(double d) {
        return Math.asin(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double acos(double d) {
        return Math.acos(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double atan(double d) {
        return Math.atan(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double atan2(double d, double d2) {
        return Math.atan2(d, d2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double sinh(double d) {
        return Math.sinh(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double cosh(double d) {
        return Math.cosh(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double tanh(double d) {
        return Math.tanh(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final double G(double d) {
        if (d < dPN) {
            if (d <= (-dPN)) {
                return -G(-d);
            }
            if (Math.abs(d) < dPM) {
                return d;
            }
            double d2 = 6;
            Double.isNaN(d2);
            return d - (((d * d) * d) / d2);
        }
        if (d <= dPP) {
            double d3 = 1;
            Double.isNaN(d3);
            return Math.log(d + Math.sqrt((d * d) + d3));
        }
        if (d > dPO) {
            return Math.log(d) + dPK;
        }
        double d4 = 2;
        Double.isNaN(d4);
        double d5 = d * d4;
        double d6 = 1;
        Double.isNaN(d6);
        return Math.log(d5 + (d6 / d5));
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final double H(double d) {
        double d2 = 1;
        if (d < d2) {
            return bzg.dPx.aOV();
        }
        if (d > dPO) {
            return Math.log(d) + dPK;
        }
        Double.isNaN(d2);
        double d3 = d - d2;
        if (d3 >= dPN) {
            Double.isNaN(d2);
            return Math.log(d + Math.sqrt((d * d) - d2));
        }
        double sqrt = Math.sqrt(d3);
        if (sqrt >= dPM) {
            double d4 = 12;
            Double.isNaN(d4);
            sqrt -= ((sqrt * sqrt) * sqrt) / d4;
        }
        return sqrt * Math.sqrt(2.0d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final double I(double d) {
        if (Math.abs(d) < dPN) {
            if (Math.abs(d) <= dPM) {
                return d;
            }
            double d2 = 3;
            Double.isNaN(d2);
            return d + (((d * d) * d) / d2);
        }
        double d3 = 1;
        Double.isNaN(d3);
        Double.isNaN(d3);
        double log = Math.log((d3 + d) / (d3 - d));
        double d4 = 2;
        Double.isNaN(d4);
        return log / d4;
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double hypot(double d, double d2) {
        return Math.hypot(d, d2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double sqrt(double d) {
        return Math.sqrt(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double exp(double d) {
        return Math.exp(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double expm1(double d) {
        return Math.expm1(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final double m(double d, double d2) {
        if (d2 <= 0.0d || d2 == 1.0d) {
            return bzg.dPx.aOV();
        }
        return Math.log(d) / Math.log(d2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double J(double d) {
        return Math.log(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double log10(double d) {
        return Math.log10(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final double K(double d) {
        return Math.log(d) / dPK;
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double L(double d) {
        return Math.log1p(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double ceil(double d) {
        return Math.ceil(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double floor(double d) {
        return Math.floor(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final double M(double d) {
        if (Double.isNaN(d) || Double.isInfinite(d)) {
            return d;
        }
        if (d > 0) {
            return Math.floor(d);
        }
        return Math.ceil(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double N(double d) {
        return Math.rint(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double abs(double d) {
        return Math.abs(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double O(double d) {
        return Math.signum(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double min(double d, double d2) {
        return Math.min(d, d2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double max(double d, double d2) {
        return Math.max(d, d2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double pow(double d, double d2) {
        return Math.pow(d, d2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double e(double d, int i) {
        return Math.pow(d, i);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double n(double d, double d2) {
        return Math.IEEEremainder(d, d2);
    }

    private static final double Q(double d) {
        return Math.abs(d);
    }

    private static final double S(double d) {
        return Math.signum(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double o(double d, double d2) {
        return Math.copySign(d, d2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double f(double d, int i) {
        return Math.copySign(d, i);
    }

    private static final double U(double d) {
        return Math.ulp(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double nextUp(double d) {
        return Math.nextUp(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double nextDown(double d) {
        return Math.nextAfter(d, bzg.dPx.aOU());
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double p(double d, double d2) {
        return Math.nextAfter(d, d2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final int V(double d) {
        if (Double.isNaN(d)) {
            throw new IllegalArgumentException("Cannot round NaN value.");
        }
        if (d > Integer.MAX_VALUE) {
            return Integer.MAX_VALUE;
        }
        if (d < Integer.MIN_VALUE) {
            return Integer.MIN_VALUE;
        }
        return (int) Math.round(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final long W(double d) {
        if (Double.isNaN(d)) {
            throw new IllegalArgumentException("Cannot round NaN value.");
        }
        return Math.round(d);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bK(float f) {
        return (float) Math.sin(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bL(float f) {
        return (float) Math.cos(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bM(float f) {
        return (float) Math.tan(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bN(float f) {
        return (float) Math.asin(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bO(float f) {
        return (float) Math.acos(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bP(float f) {
        return (float) Math.atan(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float T(float f, float f2) {
        return (float) Math.atan2(f, f2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bQ(float f) {
        return (float) Math.sinh(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bR(float f) {
        return (float) Math.cosh(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bS(float f) {
        return (float) Math.tanh(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bT(float f) {
        return (float) G(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bU(float f) {
        return (float) H(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bV(float f) {
        return (float) I(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float U(float f, float f2) {
        return (float) Math.hypot(f, f2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bW(float f) {
        return (float) Math.sqrt(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bX(float f) {
        return (float) Math.exp(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bY(float f) {
        return (float) Math.expm1(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final float V(float f, float f2) {
        if (f2 <= 0.0f || f2 == 1.0f) {
            return bzj.dPz.aPa();
        }
        return (float) (Math.log(f) / Math.log(f2));
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float bZ(float f) {
        return (float) Math.log(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float ca(float f) {
        return (float) Math.log10(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final float cb(float f) {
        return (float) (Math.log(f) / dPK);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float cc(float f) {
        return (float) Math.log1p(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float cd(float f) {
        return (float) Math.ceil(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float ce(float f) {
        return (float) Math.floor(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final float cf(float f) {
        if (Float.isNaN(f) || Float.isInfinite(f)) {
            return f;
        }
        if (f > 0) {
            return (float) Math.floor(f);
        }
        return (float) Math.ceil(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float cg(float f) {
        return (float) Math.rint(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float abs(float f) {
        return Math.abs(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float ch(float f) {
        return Math.signum(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float min(float f, float f2) {
        return Math.min(f, f2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float max(float f, float f2) {
        return Math.max(f, f2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float W(float f, float f2) {
        return (float) Math.pow(f, f2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float l(float f, int i) {
        return (float) Math.pow(f, i);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float X(float f, float f2) {
        return (float) Math.IEEEremainder(f, f2);
    }

    private static final float cj(float f) {
        return Math.abs(f);
    }

    private static final float cl(float f) {
        return Math.signum(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float Y(float f, float f2) {
        return Math.copySign(f, f2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float m(float f, int i) {
        return Math.copySign(f, i);
    }

    private static final float cn(float f) {
        return Math.ulp(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float nextUp(float f) {
        return Math.nextUp(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float nextDown(float f) {
        return Math.nextAfter(f, bzg.dPx.aOU());
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float Z(float f, float f2) {
        return Math.nextAfter(f, f2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final int co(float f) {
        if (Float.isNaN(f)) {
            throw new IllegalArgumentException("Cannot round NaN value.");
        }
        return Math.round(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final long cp(float f) {
        return W(f);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final int abs(int i) {
        return Math.abs(i);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final int min(int i, int i2) {
        return Math.min(i, i2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final int max(int i, int i2) {
        return Math.max(i, i2);
    }

    private static final int rJ(int i) {
        return Math.abs(i);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final long abs(long j) {
        return Math.abs(j);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final long min(long j, long j2) {
        return Math.min(j, j2);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final long max(long j, long j2) {
        return Math.max(j, j2);
    }

    private static final long dp(long j) {
        return Math.abs(j);
    }
}
