/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbs
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Ranges.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbs.smali
 * ========================================================================= */
package def;

import java.lang.Comparable;

/* compiled from: Ranges.kt */
@kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\b\bg\u0018\u0000*\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u00022\b\u0012\u0004\u0012\u0002H\u00010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00028\u0000H\u0096\u0002¢\u0006\u0002\u0010\u0007J\b\u0010\b\u001a\u00020\u0005H\u0016J\u001d\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00028\u00002\u0006\u0010\u000b\u001a\u00028\u0000H&¢\u0006\u0002\u0010\f¨\u0006\r"}, aMD = {"Lkotlin/ranges/ClosedFloatingPointRange;", "T", "", "Lkotlin/ranges/ClosedRange;", "contains", "", "value", "(Ljava/lang/Comparable;)Z", "isEmpty", "lessThanOrEquals", com.umeng.commonsdk.proguard.g.al, "b", "(Ljava/lang/Comparable;Ljava/lang/Comparable;)Z", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public interface cbs<T extends Comparable<? super T>> extends cbt<T> {
    @Override // def.cbt
    boolean contains(@cka T t);

    boolean i(@cka T t, @cka T t2);

    @Override // def.cbt
    boolean isEmpty();

    /* compiled from: Ranges.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
    public static final class a {
        public static <T extends Comparable<? super T>> boolean a(cbs<T> cbsVar, @cka T t) {
            bzs.j(t, "value");
            return cbsVar.i(cbsVar.aPw(), t) && cbsVar.i(t, cbsVar.aPy());
        }

        public static <T extends Comparable<? super T>> boolean a(cbs<T> cbsVar) {
            return !cbsVar.i(cbsVar.aPw(), cbsVar.aPy());
        }
    }
}
