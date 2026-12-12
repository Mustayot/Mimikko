/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvv
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Comparisons.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvv.smali
 * ========================================================================= */
package def;

import java.util.Comparator;

/* compiled from: Comparisons.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000f\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\bÂ\u0002\u0018\u00002\u001e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00020\u0001j\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u0002`\u0004B\u0007\b\u0002¢\u0006\u0002\u0010\u0005J$\u0010\u0006\u001a\u00020\u00072\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00030\u00022\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00030\u0002H\u0016J$\u0010\n\u001a\u001e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00020\u0001j\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u0002`\u0004H\u0007¨\u0006\u000b"}, aMD = {"Lkotlin/comparisons/ReverseOrderComparator;", "Ljava/util/Comparator;", "", "", "Lkotlin/Comparator;", "()V", "compare", "", com.umeng.commonsdk.proguard.g.al, "b", "reversed", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
final class bvv implements Comparator<Comparable<? super Object>> {
    public static final bvv dOe = new bvv();

    private bvv() {
    }

    @Override // java.util.Comparator
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public int compare(@cka Comparable<Object> comparable, @cka Comparable<Object> comparable2) {
        bzs.j(comparable, com.umeng.commonsdk.proguard.g.al);
        bzs.j(comparable2, "b");
        return comparable2.compareTo(comparable);
    }

    @Override // java.util.Comparator
    @cka
    public final Comparator<Comparable<? super Object>> reversed() {
        return bvu.dOd;
    }
}
