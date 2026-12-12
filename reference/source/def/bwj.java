/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwj
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：SequenceBuilder.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwj.smali
 * ========================================================================= */
package def;

import java.util.Collection;
import java.util.Iterator;

/* compiled from: SequenceBuilder.kt */
@bwh
@kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000.\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\u001c\n\u0002\b\u0002\n\u0002\u0010(\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\b'\u0018\u0000*\u0006\b\u0000\u0010\u0001 \u00002\u00020\u0002B\u0007\b\u0000¢\u0006\u0002\u0010\u0003J\u0019\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00028\u0000H¦@ø\u0001\u0000¢\u0006\u0002\u0010\u0007J\u001f\u0010\b\u001a\u00020\u00052\f\u0010\t\u001a\b\u0012\u0004\u0012\u00028\u00000\nH\u0086@ø\u0001\u0000¢\u0006\u0002\u0010\u000bJ\u001f\u0010\b\u001a\u00020\u00052\f\u0010\f\u001a\b\u0012\u0004\u0012\u00028\u00000\rH¦@ø\u0001\u0000¢\u0006\u0002\u0010\u000eJ\u001f\u0010\b\u001a\u00020\u00052\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00028\u00000\u0010H\u0086@ø\u0001\u0000¢\u0006\u0002\u0010\u0011\u0082\u0002\u0004\n\u0002\b\t¨\u0006\u0012"}, aMD = {"Lkotlin/coroutines/experimental/SequenceBuilder;", "T", "", "()V", "yield", "", "value", "(Ljava/lang/Object;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;", "yieldAll", "elements", "", "(Ljava/lang/Iterable;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;", "iterator", "", "(Ljava/util/Iterator;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;", "sequence", "Lkotlin/sequences/Sequence;", "(Lkotlin/sequences/Sequence;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public abstract class bwj<T> {
    @ckb
    public abstract Object a(T t, @cka bwc<? super kotlin.aq> bwcVar);

    @ckb
    public abstract Object a(@cka Iterator<? extends T> it, @cka bwc<? super kotlin.aq> bwcVar);

    @ckb
    public final Object a(@cka Iterable<? extends T> iterable, @cka bwc<? super kotlin.aq> bwcVar) {
        return ((iterable instanceof Collection) && ((Collection) iterable).isEmpty()) ? kotlin.aq.dNh : a((Iterator) iterable.iterator(), bwcVar);
    }

    @ckb
    public final Object a(@cka ccq<? extends T> ccqVar, @cka bwc<? super kotlin.aq> bwcVar) {
        return a((Iterator) ccqVar.iterator(), bwcVar);
    }
}
