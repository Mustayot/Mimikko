/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvs
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Comparisons.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvs.smali
 * ========================================================================= */
package def;

import java.util.Comparator;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Comparisons.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000<\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000f\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0010\u0000\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a;\u0010\u0000\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u00022\u001a\b\u0004\u0010\u0004\u001a\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u0005H\u0087\b\u001aY\u0010\u0000\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u000226\u0010\u0007\u001a\u001c\u0012\u0018\b\u0001\u0012\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u00050\b\"\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u0005¢\u0006\u0002\u0010\t\u001aW\u0010\u0000\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\n2\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\n0\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\n`\u00032\u0014\b\u0004\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\n0\u0005H\u0087\b\u001a;\u0010\f\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u00022\u001a\b\u0004\u0010\u0004\u001a\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u0005H\u0087\b\u001aW\u0010\f\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\n2\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\n0\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\n`\u00032\u0014\b\u0004\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\n0\u0005H\u0087\b\u001a-\u0010\r\u001a\u00020\u000e\"\f\b\u0000\u0010\u0002*\u0006\u0012\u0002\b\u00030\u00062\b\u0010\u000f\u001a\u0004\u0018\u0001H\u00022\b\u0010\u0010\u001a\u0004\u0018\u0001H\u0002¢\u0006\u0002\u0010\u0011\u001a>\u0010\u0012\u001a\u00020\u000e\"\u0004\b\u0000\u0010\u00022\u0006\u0010\u000f\u001a\u0002H\u00022\u0006\u0010\u0010\u001a\u0002H\u00022\u0018\u0010\u0004\u001a\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u0005H\u0087\b¢\u0006\u0002\u0010\u0013\u001aY\u0010\u0012\u001a\u00020\u000e\"\u0004\b\u0000\u0010\u00022\u0006\u0010\u000f\u001a\u0002H\u00022\u0006\u0010\u0010\u001a\u0002H\u000226\u0010\u0007\u001a\u001c\u0012\u0018\b\u0001\u0012\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u00050\b\"\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u0005¢\u0006\u0002\u0010\u0014\u001aZ\u0010\u0012\u001a\u00020\u000e\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\n2\u0006\u0010\u000f\u001a\u0002H\u00022\u0006\u0010\u0010\u001a\u0002H\u00022\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\n0\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\n`\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\n0\u0005H\u0087\b¢\u0006\u0002\u0010\u0015\u001aG\u0010\u0016\u001a\u00020\u000e\"\u0004\b\u0000\u0010\u00022\u0006\u0010\u000f\u001a\u0002H\u00022\u0006\u0010\u0010\u001a\u0002H\u00022 \u0010\u0007\u001a\u001c\u0012\u0018\b\u0001\u0012\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u00050\bH\u0002¢\u0006\u0004\b\u0017\u0010\u0014\u001a&\u0010\u0018\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u000e\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0006\u001a-\u0010\u0019\u001a\u0016\u0012\u0006\u0012\u0004\u0018\u0001H\u00020\u0001j\n\u0012\u0006\u0012\u0004\u0018\u0001H\u0002`\u0003\"\u000e\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0006H\u0087\b\u001a@\u0010\u0019\u001a\u0016\u0012\u0006\u0012\u0004\u0018\u0001H\u00020\u0001j\n\u0012\u0006\u0012\u0004\u0018\u0001H\u0002`\u0003\"\b\b\u0000\u0010\u0002*\u00020\u001a2\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00020\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\u0002`\u0003\u001a-\u0010\u001b\u001a\u0016\u0012\u0006\u0012\u0004\u0018\u0001H\u00020\u0001j\n\u0012\u0006\u0012\u0004\u0018\u0001H\u0002`\u0003\"\u000e\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0006H\u0087\b\u001a@\u0010\u001b\u001a\u0016\u0012\u0006\u0012\u0004\u0018\u0001H\u00020\u0001j\n\u0012\u0006\u0012\u0004\u0018\u0001H\u0002`\u0003\"\b\b\u0000\u0010\u0002*\u00020\u001a2\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00020\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\u0002`\u0003\u001a&\u0010\u001c\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u000e\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0006\u001a0\u0010\u001d\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\u001aO\u0010\u001e\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u00032\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00020\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\u0002`\u0003H\u0086\u0004\u001aO\u0010\u001f\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u00032\u001a\b\u0004\u0010\u0004\u001a\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u0005H\u0087\b\u001ak\u0010\u001f\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\n*\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u00032\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\n0\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\n`\u00032\u0014\b\u0004\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\n0\u0005H\u0087\b\u001aO\u0010 \u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u00032\u001a\b\u0004\u0010\u0004\u001a\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0002\b\u0003\u0018\u00010\u00060\u0005H\u0087\b\u001ak\u0010 \u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\n*\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u00032\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\n0\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\n`\u00032\u0014\b\u0004\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\n0\u0005H\u0087\b\u001am\u0010!\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u000328\b\u0004\u0010\"\u001a2\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b$\u0012\b\b%\u0012\u0004\b\b(\u000f\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b$\u0012\b\b%\u0012\u0004\b\b(\u0010\u0012\u0004\u0012\u00020\u000e0#H\u0087\b\u001aO\u0010&\u001a\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u0003\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u0004\u0012\u0002H\u00020\u0001j\b\u0012\u0004\u0012\u0002H\u0002`\u00032\u001a\u0010\u000b\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00020\u0001j\n\u0012\u0006\b\u0000\u0012\u0002H\u0002`\u0003H\u0086\u0004¨\u0006'"}, aMD = {"compareBy", "Ljava/util/Comparator;", "T", "Lkotlin/Comparator;", "selector", "Lkotlin/Function1;", "", "selectors", "", "([Lkotlin/jvm/functions/Function1;)Ljava/util/Comparator;", "K", "comparator", "compareByDescending", "compareValues", "", com.umeng.commonsdk.proguard.g.al, "b", "(Ljava/lang/Comparable;Ljava/lang/Comparable;)I", "compareValuesBy", "(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)I", "(Ljava/lang/Object;Ljava/lang/Object;[Lkotlin/jvm/functions/Function1;)I", "(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;Lkotlin/jvm/functions/Function1;)I", "compareValuesByImpl", "compareValuesByImpl$ComparisonsKt__ComparisonsKt", "naturalOrder", "nullsFirst", "", "nullsLast", "reverseOrder", "reversed", "then", "thenBy", "thenByDescending", "thenComparator", "comparison", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", "thenDescending", "kotlin-stdlib"}, aME = "kotlin/comparisons/ComparisonsKt", aMG = 1, k = 5)
/* loaded from: classes3.dex */
public class bvs {
    public static final <T> int a(T t, T t2, @cka bxp<? super T, ? extends Comparable<?>>... bxpVarArr) {
        bzs.j(bxpVarArr, "selectors");
        if (!(bxpVarArr.length > 0)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        return b(t, t2, bxpVarArr);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final <T> int b(T t, T t2, bxp<? super T, ? extends Comparable<?>>[] bxpVarArr) {
        for (bxp<? super T, ? extends Comparable<?>> bxpVar : bxpVarArr) {
            int f2 = bvr.f(bxpVar.invoke(t), bxpVar.invoke(t2));
            if (f2 != 0) {
                return f2;
            }
        }
        return 0;
    }

    @kotlin.internal.f
    private static final <T> int a(T t, T t2, bxp<? super T, ? extends Comparable<?>> bxpVar) {
        return bvr.f(bxpVar.invoke(t), bxpVar.invoke(t2));
    }

    @kotlin.internal.f
    private static final <T, K> int a(T t, T t2, Comparator<? super K> comparator, bxp<? super T, ? extends K> bxpVar) {
        return comparator.compare(bxpVar.invoke(t), bxpVar.invoke(t2));
    }

    public static final <T extends Comparable<?>> int f(@ckb T t, @ckb T t2) {
        if (t == t2) {
            return 0;
        }
        if (t == null) {
            return -1;
        }
        if (t2 == null) {
            return 1;
        }
        return t.compareTo(t2);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    static final class a<T> implements Comparator<T> {
        final /* synthetic */ bxp[] dNZ;

        a(bxp[] bxpVarArr) {
            this.dNZ = bxpVarArr;
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            return bvs.b(t, t2, this.dNZ);
        }
    }

    @cka
    public static final <T> Comparator<T> a(@cka bxp<? super T, ? extends Comparable<?>>... bxpVarArr) {
        bzs.j(bxpVarArr, "selectors");
        if (!(bxpVarArr.length > 0)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        return new a(bxpVarArr);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class b<T> implements Comparator<T> {
        final /* synthetic */ bxp $selector;

        public b(bxp bxpVar) {
            this.$selector = bxpVar;
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            return bvr.f((Comparable) this.$selector.invoke(t), (Comparable) this.$selector.invoke(t2));
        }
    }

    @kotlin.internal.f
    private static final <T> Comparator<T> b(bxp<? super T, ? extends Comparable<?>> bxpVar) {
        return new b(bxpVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u00032\u000e\u0010\u0004\u001a\n \u0005*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0006\u001a\n \u0005*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0007\u0010\b"}, aMD = {"<anonymous>", "", "T", "K", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class c<T> implements Comparator<T> {
        final /* synthetic */ bxp $selector;
        final /* synthetic */ Comparator dOa;

        public c(Comparator comparator, bxp bxpVar) {
            this.dOa = comparator;
            this.$selector = bxpVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            return this.dOa.compare(this.$selector.invoke(t), this.$selector.invoke(t2));
        }
    }

    @kotlin.internal.f
    private static final <T, K> Comparator<T> a(Comparator<? super K> comparator, bxp<? super T, ? extends K> bxpVar) {
        return new c(comparator, bxpVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class d<T> implements Comparator<T> {
        final /* synthetic */ bxp $selector;

        public d(bxp bxpVar) {
            this.$selector = bxpVar;
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            return bvr.f((Comparable) this.$selector.invoke(t2), (Comparable) this.$selector.invoke(t));
        }
    }

    @kotlin.internal.f
    private static final <T> Comparator<T> c(bxp<? super T, ? extends Comparable<?>> bxpVar) {
        return new d(bxpVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u00032\u000e\u0010\u0004\u001a\n \u0005*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0006\u001a\n \u0005*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0007\u0010\b"}, aMD = {"<anonymous>", "", "T", "K", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class e<T> implements Comparator<T> {
        final /* synthetic */ bxp $selector;
        final /* synthetic */ Comparator dOa;

        public e(Comparator comparator, bxp bxpVar) {
            this.dOa = comparator;
            this.$selector = bxpVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            return this.dOa.compare(this.$selector.invoke(t2), this.$selector.invoke(t));
        }
    }

    @kotlin.internal.f
    private static final <T, K> Comparator<T> b(Comparator<? super K> comparator, bxp<? super T, ? extends K> bxpVar) {
        return new e(comparator, bxpVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class i<T> implements Comparator<T> {
        final /* synthetic */ bxp $selector;
        final /* synthetic */ Comparator dOb;

        public i(Comparator comparator, bxp bxpVar) {
            this.dOb = comparator;
            this.$selector = bxpVar;
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            int compare = this.dOb.compare(t, t2);
            return compare != 0 ? compare : bvr.f((Comparable) this.$selector.invoke(t), (Comparable) this.$selector.invoke(t2));
        }
    }

    @kotlin.internal.f
    private static final <T> Comparator<T> c(@cka Comparator<T> comparator, bxp<? super T, ? extends Comparable<?>> bxpVar) {
        return new i(comparator, bxpVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u00032\u000e\u0010\u0004\u001a\n \u0005*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0006\u001a\n \u0005*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0007\u0010\b"}, aMD = {"<anonymous>", "", "T", "K", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class j<T> implements Comparator<T> {
        final /* synthetic */ bxp $selector;
        final /* synthetic */ Comparator dOa;
        final /* synthetic */ Comparator dOb;

        public j(Comparator comparator, Comparator comparator2, bxp bxpVar) {
            this.dOb = comparator;
            this.dOa = comparator2;
            this.$selector = bxpVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            int compare = this.dOb.compare(t, t2);
            return compare != 0 ? compare : this.dOa.compare(this.$selector.invoke(t), this.$selector.invoke(t2));
        }
    }

    @kotlin.internal.f
    private static final <T, K> Comparator<T> a(@cka Comparator<T> comparator, Comparator<? super K> comparator2, bxp<? super T, ? extends K> bxpVar) {
        return new j(comparator, comparator2, bxpVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class k<T> implements Comparator<T> {
        final /* synthetic */ bxp $selector;
        final /* synthetic */ Comparator dOb;

        public k(Comparator comparator, bxp bxpVar) {
            this.dOb = comparator;
            this.$selector = bxpVar;
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            int compare = this.dOb.compare(t, t2);
            return compare != 0 ? compare : bvr.f((Comparable) this.$selector.invoke(t2), (Comparable) this.$selector.invoke(t));
        }
    }

    @kotlin.internal.f
    private static final <T> Comparator<T> d(@cka Comparator<T> comparator, bxp<? super T, ? extends Comparable<?>> bxpVar) {
        return new k(comparator, bxpVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u00032\u000e\u0010\u0004\u001a\n \u0005*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0006\u001a\n \u0005*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0007\u0010\b"}, aMD = {"<anonymous>", "", "T", "K", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class l<T> implements Comparator<T> {
        final /* synthetic */ bxp $selector;
        final /* synthetic */ Comparator dOa;
        final /* synthetic */ Comparator dOb;

        public l(Comparator comparator, Comparator comparator2, bxp bxpVar) {
            this.dOb = comparator;
            this.dOa = comparator2;
            this.$selector = bxpVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            int compare = this.dOb.compare(t, t2);
            return compare != 0 ? compare : this.dOa.compare(this.$selector.invoke(t2), this.$selector.invoke(t));
        }
    }

    @kotlin.internal.f
    private static final <T, K> Comparator<T> b(@cka Comparator<T> comparator, Comparator<? super K> comparator2, bxp<? super T, ? extends K> bxpVar) {
        return new l(comparator, comparator2, bxpVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    public static final class m<T> implements Comparator<T> {
        final /* synthetic */ Comparator dOb;
        final /* synthetic */ bya dOc;

        public m(Comparator comparator, bya byaVar) {
            this.dOb = comparator;
            this.dOc = byaVar;
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            int compare = this.dOb.compare(t, t2);
            return compare != 0 ? compare : ((Number) this.dOc.invoke(t, t2)).intValue();
        }
    }

    @kotlin.internal.f
    private static final <T> Comparator<T> a(@cka Comparator<T> comparator, bya<? super T, ? super T, Integer> byaVar) {
        return new m(comparator, byaVar);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    static final class h<T> implements Comparator<T> {
        final /* synthetic */ Comparator dOa;
        final /* synthetic */ Comparator dOb;

        h(Comparator comparator, Comparator comparator2) {
            this.dOb = comparator;
            this.dOa = comparator2;
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            int compare = this.dOb.compare(t, t2);
            return compare != 0 ? compare : this.dOa.compare(t, t2);
        }
    }

    @cka
    public static final <T> Comparator<T> b(@cka Comparator<T> comparator, @cka Comparator<? super T> comparator2) {
        bzs.j(comparator, "$receiver");
        bzs.j(comparator2, "comparator");
        return new h(comparator, comparator2);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", com.umeng.commonsdk.proguard.g.al, "kotlin.jvm.PlatformType", "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    static final class n<T> implements Comparator<T> {
        final /* synthetic */ Comparator dOa;
        final /* synthetic */ Comparator dOb;

        n(Comparator comparator, Comparator comparator2) {
            this.dOb = comparator;
            this.dOa = comparator2;
        }

        @Override // java.util.Comparator
        public final int compare(T t, T t2) {
            int compare = this.dOb.compare(t, t2);
            return compare != 0 ? compare : this.dOa.compare(t2, t);
        }
    }

    @cka
    public static final <T> Comparator<T> c(@cka Comparator<T> comparator, @cka Comparator<? super T> comparator2) {
        bzs.j(comparator, "$receiver");
        bzs.j(comparator2, "comparator");
        return new n(comparator, comparator2);
    }

    @cka
    public static final <T> Comparator<T> nullsFirst(@cka Comparator<? super T> comparator) {
        bzs.j(comparator, "comparator");
        return new f(comparator);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0004\u0010\u0000\u001a\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u0001H\u00022\b\u0010\u0005\u001a\u0004\u0018\u0001H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", "", com.umeng.commonsdk.proguard.g.al, "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    static final class f<T> implements Comparator<T> {
        final /* synthetic */ Comparator dOa;

        f(Comparator comparator) {
            this.dOa = comparator;
        }

        @Override // java.util.Comparator
        public final int compare(@ckb T t, @ckb T t2) {
            if (t == t2) {
                return 0;
            }
            if (t == null) {
                return -1;
            }
            if (t2 == null) {
                return 1;
            }
            return this.dOa.compare(t, t2);
        }
    }

    @kotlin.internal.f
    private static final <T extends Comparable<? super T>> Comparator<T> aNJ() {
        return bvr.nullsFirst(bvr.naturalOrder());
    }

    @cka
    public static final <T> Comparator<T> nullsLast(@cka Comparator<? super T> comparator) {
        bzs.j(comparator, "comparator");
        return new g(comparator);
    }

    /* compiled from: Comparisons.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0004\u0010\u0000\u001a\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u0001H\u00022\b\u0010\u0005\u001a\u0004\u0018\u0001H\u0002H\n¢\u0006\u0004\b\u0006\u0010\u0007"}, aMD = {"<anonymous>", "", "T", "", com.umeng.commonsdk.proguard.g.al, "b", "compare", "(Ljava/lang/Object;Ljava/lang/Object;)I"}, k = 3)
    static final class g<T> implements Comparator<T> {
        final /* synthetic */ Comparator dOa;

        g(Comparator comparator) {
            this.dOa = comparator;
        }

        @Override // java.util.Comparator
        public final int compare(@ckb T t, @ckb T t2) {
            if (t == t2) {
                return 0;
            }
            if (t == null) {
                return 1;
            }
            if (t2 == null) {
                return -1;
            }
            return this.dOa.compare(t, t2);
        }
    }

    @kotlin.internal.f
    private static final <T extends Comparable<? super T>> Comparator<T> aNK() {
        return bvr.nullsLast(bvr.naturalOrder());
    }

    @cka
    public static final <T extends Comparable<? super T>> Comparator<T> naturalOrder() {
        bvu bvuVar = bvu.dOd;
        if (bvuVar != null) {
            return bvuVar;
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.Comparator<T> /* = java.util.Comparator<T> */");
    }

    @cka
    public static final <T extends Comparable<? super T>> Comparator<T> reverseOrder() {
        bvv bvvVar = bvv.dOe;
        if (bvvVar != null) {
            return bvvVar;
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.Comparator<T> /* = java.util.Comparator<T> */");
    }

    @cka
    public static final <T> Comparator<T> a(@cka Comparator<T> comparator) {
        bzs.j(comparator, "$receiver");
        if (comparator instanceof bvw) {
            return ((bvw) comparator).getComparator();
        }
        if (bzs.n(comparator, bvu.dOd)) {
            bvv bvvVar = bvv.dOe;
            if (bvvVar != null) {
                return bvvVar;
            }
            throw new kotlin.an("null cannot be cast to non-null type kotlin.Comparator<T> /* = java.util.Comparator<T> */");
        }
        if (!bzs.n(comparator, bvv.dOe)) {
            return new bvw(comparator);
        }
        bvu bvuVar = bvu.dOd;
        if (bvuVar != null) {
            return bvuVar;
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.Comparator<T> /* = java.util.Comparator<T> */");
    }
}
