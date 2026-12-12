/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvt
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：_Comparisons.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvt.smali
 * ========================================================================= */
package def;

import java.util.Comparator;

/* compiled from: _Comparisons.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00004\n\u0002\b\u0002\n\u0002\u0010\u000f\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0005\n\u0002\u0010\u0006\n\u0002\u0010\u0007\n\u0002\u0010\b\n\u0002\u0010\t\n\u0002\u0010\n\n\u0002\b\u0002\u001a-\u0010\u0000\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u00022\u0006\u0010\u0003\u001a\u0002H\u00012\u0006\u0010\u0004\u001a\u0002H\u0001H\u0007¢\u0006\u0002\u0010\u0005\u001a5\u0010\u0000\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u00022\u0006\u0010\u0003\u001a\u0002H\u00012\u0006\u0010\u0004\u001a\u0002H\u00012\u0006\u0010\u0006\u001a\u0002H\u0001H\u0007¢\u0006\u0002\u0010\u0007\u001aG\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u00012\u0006\u0010\u0003\u001a\u0002H\u00012\u0006\u0010\u0004\u001a\u0002H\u00012\u0006\u0010\u0006\u001a\u0002H\u00012\u001a\u0010\b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00010\tj\n\u0012\u0006\b\u0000\u0012\u0002H\u0001`\nH\u0007¢\u0006\u0002\u0010\u000b\u001a?\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u00012\u0006\u0010\u0003\u001a\u0002H\u00012\u0006\u0010\u0004\u001a\u0002H\u00012\u001a\u0010\b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00010\tj\n\u0012\u0006\b\u0000\u0012\u0002H\u0001`\nH\u0007¢\u0006\u0002\u0010\f\u001a\u0019\u0010\u0000\u001a\u00020\r2\u0006\u0010\u0003\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\rH\u0087\b\u001a!\u0010\u0000\u001a\u00020\r2\u0006\u0010\u0003\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\rH\u0087\b\u001a\u0019\u0010\u0000\u001a\u00020\u000e2\u0006\u0010\u0003\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u000eH\u0087\b\u001a!\u0010\u0000\u001a\u00020\u000e2\u0006\u0010\u0003\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u000e2\u0006\u0010\u0006\u001a\u00020\u000eH\u0087\b\u001a\u0019\u0010\u0000\u001a\u00020\u000f2\u0006\u0010\u0003\u001a\u00020\u000f2\u0006\u0010\u0004\u001a\u00020\u000fH\u0087\b\u001a!\u0010\u0000\u001a\u00020\u000f2\u0006\u0010\u0003\u001a\u00020\u000f2\u0006\u0010\u0004\u001a\u00020\u000f2\u0006\u0010\u0006\u001a\u00020\u000fH\u0087\b\u001a\u0019\u0010\u0000\u001a\u00020\u00102\u0006\u0010\u0003\u001a\u00020\u00102\u0006\u0010\u0004\u001a\u00020\u0010H\u0087\b\u001a!\u0010\u0000\u001a\u00020\u00102\u0006\u0010\u0003\u001a\u00020\u00102\u0006\u0010\u0004\u001a\u00020\u00102\u0006\u0010\u0006\u001a\u00020\u0010H\u0087\b\u001a\u0019\u0010\u0000\u001a\u00020\u00112\u0006\u0010\u0003\u001a\u00020\u00112\u0006\u0010\u0004\u001a\u00020\u0011H\u0087\b\u001a!\u0010\u0000\u001a\u00020\u00112\u0006\u0010\u0003\u001a\u00020\u00112\u0006\u0010\u0004\u001a\u00020\u00112\u0006\u0010\u0006\u001a\u00020\u0011H\u0087\b\u001a\u0019\u0010\u0000\u001a\u00020\u00122\u0006\u0010\u0003\u001a\u00020\u00122\u0006\u0010\u0004\u001a\u00020\u0012H\u0087\b\u001a!\u0010\u0000\u001a\u00020\u00122\u0006\u0010\u0003\u001a\u00020\u00122\u0006\u0010\u0004\u001a\u00020\u00122\u0006\u0010\u0006\u001a\u00020\u0012H\u0087\b\u001a-\u0010\u0013\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u00022\u0006\u0010\u0003\u001a\u0002H\u00012\u0006\u0010\u0004\u001a\u0002H\u0001H\u0007¢\u0006\u0002\u0010\u0005\u001a5\u0010\u0013\u001a\u0002H\u0001\"\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u00022\u0006\u0010\u0003\u001a\u0002H\u00012\u0006\u0010\u0004\u001a\u0002H\u00012\u0006\u0010\u0006\u001a\u0002H\u0001H\u0007¢\u0006\u0002\u0010\u0007\u001aG\u0010\u0013\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u00012\u0006\u0010\u0003\u001a\u0002H\u00012\u0006\u0010\u0004\u001a\u0002H\u00012\u0006\u0010\u0006\u001a\u0002H\u00012\u001a\u0010\b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00010\tj\n\u0012\u0006\b\u0000\u0012\u0002H\u0001`\nH\u0007¢\u0006\u0002\u0010\u000b\u001a?\u0010\u0013\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u00012\u0006\u0010\u0003\u001a\u0002H\u00012\u0006\u0010\u0004\u001a\u0002H\u00012\u001a\u0010\b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00010\tj\n\u0012\u0006\b\u0000\u0012\u0002H\u0001`\nH\u0007¢\u0006\u0002\u0010\f\u001a\u0019\u0010\u0013\u001a\u00020\r2\u0006\u0010\u0003\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\rH\u0087\b\u001a!\u0010\u0013\u001a\u00020\r2\u0006\u0010\u0003\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\rH\u0087\b\u001a\u0019\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0003\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u000eH\u0087\b\u001a!\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0003\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u000e2\u0006\u0010\u0006\u001a\u00020\u000eH\u0087\b\u001a\u0019\u0010\u0013\u001a\u00020\u000f2\u0006\u0010\u0003\u001a\u00020\u000f2\u0006\u0010\u0004\u001a\u00020\u000fH\u0087\b\u001a!\u0010\u0013\u001a\u00020\u000f2\u0006\u0010\u0003\u001a\u00020\u000f2\u0006\u0010\u0004\u001a\u00020\u000f2\u0006\u0010\u0006\u001a\u00020\u000fH\u0087\b\u001a\u0019\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0003\u001a\u00020\u00102\u0006\u0010\u0004\u001a\u00020\u0010H\u0087\b\u001a!\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0003\u001a\u00020\u00102\u0006\u0010\u0004\u001a\u00020\u00102\u0006\u0010\u0006\u001a\u00020\u0010H\u0087\b\u001a\u0019\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0003\u001a\u00020\u00112\u0006\u0010\u0004\u001a\u00020\u0011H\u0087\b\u001a!\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0003\u001a\u00020\u00112\u0006\u0010\u0004\u001a\u00020\u00112\u0006\u0010\u0006\u001a\u00020\u0011H\u0087\b\u001a\u0019\u0010\u0013\u001a\u00020\u00122\u0006\u0010\u0003\u001a\u00020\u00122\u0006\u0010\u0004\u001a\u00020\u0012H\u0087\b\u001a!\u0010\u0013\u001a\u00020\u00122\u0006\u0010\u0003\u001a\u00020\u00122\u0006\u0010\u0004\u001a\u00020\u00122\u0006\u0010\u0006\u001a\u00020\u0012H\u0087\b¨\u0006\u0014"}, aMD = {"maxOf", "T", "", com.umeng.commonsdk.proguard.g.al, "b", "(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ljava/lang/Comparable;", "c", "(Ljava/lang/Comparable;Ljava/lang/Comparable;Ljava/lang/Comparable;)Ljava/lang/Comparable;", "comparator", "Ljava/util/Comparator;", "Lkotlin/Comparator;", "(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Ljava/lang/Object;", "(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Ljava/lang/Object;", "", "", "", "", "", "", "minOf", "kotlin-stdlib"}, aME = "kotlin/comparisons/ComparisonsKt", aMG = 1, k = 5)
/* loaded from: classes3.dex */
class bvt extends bvs {
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T extends Comparable<? super T>> T g(@cka T t, @cka T t2) {
        bzs.j(t, com.umeng.commonsdk.proguard.g.al);
        bzs.j(t2, "b");
        return t.compareTo(t2) >= 0 ? t : t2;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte b(byte b, byte b2) {
        return (byte) Math.max((int) b, (int) b2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short b(short s, short s2) {
        return (short) Math.max((int) s, (int) s2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final int cv(int i, int i2) {
        return Math.max(i, i2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final long z(long j, long j2) {
        return Math.max(j, j2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final float R(float f, float f2) {
        return Math.max(f, f2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final double k(double d, double d2) {
        return Math.max(d, d2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T extends Comparable<? super T>> T a(@cka T t, @cka T t2, @cka T t3) {
        bzs.j(t, com.umeng.commonsdk.proguard.g.al);
        bzs.j(t2, "b");
        bzs.j(t3, "c");
        return (T) bvr.g(t, bvr.g(t2, t3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte a(byte b, byte b2, byte b3) {
        return (byte) Math.max((int) b, Math.max((int) b2, (int) b3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short a(short s, short s2, short s3) {
        return (short) Math.max((int) s, Math.max((int) s2, (int) s3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final int B(int i, int i2, int i3) {
        return Math.max(i, Math.max(i2, i3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final long f(long j, long j2, long j3) {
        return Math.max(j, Math.max(j2, j3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final float r(float f, float f2, float f3) {
        return Math.max(f, Math.max(f2, f3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final double c(double d, double d2, double d3) {
        return Math.max(d, Math.max(d2, d3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final <T> T a(T t, T t2, T t3, @cka Comparator<? super T> comparator) {
        bzs.j(comparator, "comparator");
        return (T) bvr.a(t, bvr.a(t2, t3, comparator), comparator);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final <T> T a(T t, T t2, @cka Comparator<? super T> comparator) {
        bzs.j(comparator, "comparator");
        return comparator.compare(t, t2) >= 0 ? t : t2;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T extends Comparable<? super T>> T h(@cka T t, @cka T t2) {
        bzs.j(t, com.umeng.commonsdk.proguard.g.al);
        bzs.j(t2, "b");
        return t.compareTo(t2) <= 0 ? t : t2;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte c(byte b, byte b2) {
        return (byte) Math.min((int) b, (int) b2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short c(short s, short s2) {
        return (short) Math.min((int) s, (int) s2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final int cw(int i, int i2) {
        return Math.min(i, i2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final long A(long j, long j2) {
        return Math.min(j, j2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final float S(float f, float f2) {
        return Math.min(f, f2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final double l(double d, double d2) {
        return Math.min(d, d2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @cka
    public static final <T extends Comparable<? super T>> T b(@cka T t, @cka T t2, @cka T t3) {
        bzs.j(t, com.umeng.commonsdk.proguard.g.al);
        bzs.j(t2, "b");
        bzs.j(t3, "c");
        return (T) bvr.h(t, bvr.h(t2, t3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte b(byte b, byte b2, byte b3) {
        return (byte) Math.min((int) b, Math.min((int) b2, (int) b3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short b(short s, short s2, short s3) {
        return (short) Math.min((int) s, Math.min((int) s2, (int) s3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final int C(int i, int i2, int i3) {
        return Math.min(i, Math.min(i2, i3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final long g(long j, long j2, long j3) {
        return Math.min(j, Math.min(j2, j3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final float s(float f, float f2, float f3) {
        return Math.min(f, Math.min(f2, f3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final double d(double d, double d2, double d3) {
        return Math.min(d, Math.min(d2, d3));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final <T> T b(T t, T t2, T t3, @cka Comparator<? super T> comparator) {
        bzs.j(comparator, "comparator");
        return (T) bvr.b(t, bvr.b(t2, t3, comparator), comparator);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final <T> T b(T t, T t2, @cka Comparator<? super T> comparator) {
        bzs.j(comparator, "comparator");
        return comparator.compare(t, t2) <= 0 ? t : t2;
    }
}
