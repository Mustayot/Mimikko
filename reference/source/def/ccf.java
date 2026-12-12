/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ccf
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Sequences.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ccf.smali
 * ========================================================================= */
package def;

import com.umeng.socialize.sina.params.ShareRequestParam;
import java.util.HashSet;
import java.util.Iterator;

/* compiled from: Sequences.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000,\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010(\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\b\u0002\u0018\u0000*\u0004\b\u0000\u0010\u0001*\u0004\b\u0001\u0010\u00022\b\u0012\u0004\u0012\u0002H\u00010\u0003B'\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00028\u00000\u0005\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0007¢\u0006\u0002\u0010\bJ\b\u0010\f\u001a\u00020\rH\u0014R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010\t\u001a\u0012\u0012\u0004\u0012\u00028\u00010\nj\b\u0012\u0004\u0012\u00028\u0001`\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00028\u00000\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000e"}, aMD = {"Lkotlin/sequences/DistinctIterator;", "T", "K", "Lkotlin/collections/AbstractIterator;", ShareRequestParam.REQ_PARAM_SOURCE, "", "keySelector", "Lkotlin/Function1;", "(Ljava/util/Iterator;Lkotlin/jvm/functions/Function1;)V", "observed", "Ljava/util/HashSet;", "Lkotlin/collections/HashSet;", "computeNext", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
final class ccf<T, K> extends kotlin.collections.b<T> {
    private final bxp<T, K> dQA;
    private final HashSet<K> dQy;
    private final Iterator<T> dQz;

    /* JADX WARN: Multi-variable type inference failed */
    public ccf(@cka Iterator<? extends T> it, @cka bxp<? super T, ? extends K> bxpVar) {
        bzs.j(it, ShareRequestParam.REQ_PARAM_SOURCE);
        bzs.j(bxpVar, "keySelector");
        this.dQz = it;
        this.dQA = bxpVar;
        this.dQy = new HashSet<>();
    }

    @Override // kotlin.collections.b
    protected void aNe() {
        while (this.dQz.hasNext()) {
            T next = this.dQz.next();
            if (this.dQy.add(this.dQA.invoke(next))) {
                cR(next);
                return;
            }
        }
        done();
    }
}
