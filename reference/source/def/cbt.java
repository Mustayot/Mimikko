/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbt
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Range.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbt.smali
 * ========================================================================= */
package def;

import java.lang.Comparable;

/* compiled from: Range.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000f\n\u0002\u0010\u0000\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0004\bf\u0018\u0000*\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u00022\u00020\u0003J\u0016\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00028\u0000H\u0096\u0002¢\u0006\u0002\u0010\fJ\b\u0010\r\u001a\u00020\nH\u0016R\u0012\u0010\u0004\u001a\u00028\u0000X¦\u0004¢\u0006\u0006\u001a\u0004\b\u0005\u0010\u0006R\u0012\u0010\u0007\u001a\u00028\u0000X¦\u0004¢\u0006\u0006\u001a\u0004\b\b\u0010\u0006¨\u0006\u000e"}, aMD = {"Lkotlin/ranges/ClosedRange;", "T", "", "", "endInclusive", "getEndInclusive", "()Ljava/lang/Comparable;", "start", "getStart", "contains", "", "value", "(Ljava/lang/Comparable;)Z", "isEmpty", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public interface cbt<T extends Comparable<? super T>> {
    @cka
    T aPw();

    @cka
    T aPy();

    boolean contains(@cka T t);

    boolean isEmpty();

    /* compiled from: Range.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
    public static final class a {
        public static <T extends Comparable<? super T>> boolean a(cbt<T> cbtVar, @cka T t) {
            bzs.j(t, "value");
            return t.compareTo(cbtVar.aPw()) >= 0 && t.compareTo(cbtVar.aPy()) <= 0;
        }

        public static <T extends Comparable<? super T>> boolean a(cbt<T> cbtVar) {
            return cbtVar.aPw().compareTo(cbtVar.aPy()) > 0;
        }
    }
}
