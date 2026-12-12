/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwk
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：SequenceBuilder.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwk.smali
 * ========================================================================= */
package def;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* compiled from: SequenceBuilder.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000:\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010(\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000e\b\u0002\u0018\u0000*\u0004\b\u0000\u0010\u00012\b\u0012\u0004\u0012\u0002H\u00010\u00022\b\u0012\u0004\u0012\u0002H\u00010\u00032\b\u0012\u0004\u0012\u00020\u00050\u0004B\u0005¢\u0006\u0002\u0010\u0006J\b\u0010\u0016\u001a\u00020\u0017H\u0002J\t\u0010\u0018\u001a\u00020\u0019H\u0096\u0002J\u000e\u0010\u001a\u001a\u00028\u0000H\u0096\u0002¢\u0006\u0002\u0010\u001bJ\r\u0010\u001c\u001a\u00028\u0000H\u0002¢\u0006\u0002\u0010\u001bJ\u0015\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u0005H\u0016¢\u0006\u0002\u0010\u001fJ\u0010\u0010 \u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u0017H\u0016J\u0019\u0010\"\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00028\u0000H\u0096@ø\u0001\u0000¢\u0006\u0002\u0010#J\u001f\u0010$\u001a\u00020\u00052\f\u0010%\u001a\b\u0012\u0004\u0012\u00028\u00000\u0003H\u0096@ø\u0001\u0000¢\u0006\u0002\u0010&R\u0014\u0010\u0007\u001a\u00020\b8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\t\u0010\nR\u0016\u0010\u000b\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\u0003X\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R\u0012\u0010\u0011\u001a\u0004\u0018\u00018\u0000X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0012R\u0012\u0010\u0013\u001a\u00060\u0014j\u0002`\u0015X\u0082\u000e¢\u0006\u0002\n\u0000\u0082\u0002\u0004\n\u0002\b\t¨\u0006'"}, aMD = {"Lkotlin/coroutines/experimental/SequenceBuilderIterator;", "T", "Lkotlin/coroutines/experimental/SequenceBuilder;", "", "Lkotlin/coroutines/experimental/Continuation;", "", "()V", com.umeng.analytics.pro.b.M, "Lkotlin/coroutines/experimental/CoroutineContext;", "getContext", "()Lkotlin/coroutines/experimental/CoroutineContext;", "nextIterator", "nextStep", "getNextStep", "()Lkotlin/coroutines/experimental/Continuation;", "setNextStep", "(Lkotlin/coroutines/experimental/Continuation;)V", "nextValue", "Ljava/lang/Object;", "state", "", "Lkotlin/coroutines/experimental/State;", "exceptionalState", "", "hasNext", "", "next", "()Ljava/lang/Object;", "nextNotReady", "resume", "value", "(Lkotlin/Unit;)V", "resumeWithException", com.umeng.analytics.pro.b.ao, "yield", "(Ljava/lang/Object;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;", "yieldAll", "iterator", "(Ljava/util/Iterator;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
final class bwk<T> extends bwj<T> implements bwc<kotlin.aq>, cay, Iterator<T> {
    private T dNm;
    private Iterator<? extends T> dOr;

    @ckb
    private bwc<? super kotlin.aq> dOs;
    private int state;

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @ckb
    public final bwc<kotlin.aq> aNR() {
        return this.dOs;
    }

    public final void b(@ckb bwc<? super kotlin.aq> bwcVar) {
        this.dOs = bwcVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        while (true) {
            switch (this.state) {
                case 0:
                    break;
                case 1:
                    Iterator<? extends T> it = this.dOr;
                    if (it == null) {
                        bzs.aPe();
                    }
                    if (it.hasNext()) {
                        this.state = 2;
                        return true;
                    }
                    this.dOr = (Iterator) null;
                    break;
                case 2:
                case 3:
                    return true;
                case 4:
                    return false;
                default:
                    throw aNT();
            }
            this.state = 5;
            bwc<? super kotlin.aq> bwcVar = this.dOs;
            if (bwcVar == null) {
                bzs.aPe();
            }
            this.dOs = (bwc) null;
            bwcVar.resume(kotlin.aq.dNh);
        }
    }

    @Override // java.util.Iterator
    public T next() {
        switch (this.state) {
            case 0:
            case 1:
                return aNS();
            case 2:
                this.state = 1;
                Iterator<? extends T> it = this.dOr;
                if (it == null) {
                    bzs.aPe();
                }
                return it.next();
            case 3:
                this.state = 0;
                T t = this.dNm;
                this.dNm = null;
                return t;
            default:
                throw aNT();
        }
    }

    private final T aNS() {
        if (hasNext()) {
            return next();
        }
        throw new NoSuchElementException();
    }

    private final Throwable aNT() {
        switch (this.state) {
            case 4:
                return new NoSuchElementException();
            case 5:
                return new IllegalStateException("Iterator has failed.");
            default:
                return new IllegalStateException("Unexpected state of the iterator: " + this.state);
        }
    }

    @Override // def.bwj
    @ckb
    public Object a(T t, @cka bwc<? super kotlin.aq> bwcVar) {
        this.dNm = t;
        this.state = 3;
        b(bwq.d(bwcVar));
        return bwo.aNV();
    }

    @Override // def.bwj
    @ckb
    public Object a(@cka Iterator<? extends T> it, @cka bwc<? super kotlin.aq> bwcVar) {
        if (!it.hasNext()) {
            return kotlin.aq.dNh;
        }
        this.dOr = it;
        this.state = 2;
        b(bwq.d(bwcVar));
        return bwo.aNV();
    }

    @Override // def.bwc
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void resume(@cka kotlin.aq aqVar) {
        bzs.j(aqVar, "value");
        this.state = 4;
    }

    @Override // def.bwc
    public void resumeWithException(@cka Throwable th) {
        bzs.j(th, com.umeng.analytics.pro.b.ao);
        throw th;
    }

    @Override // def.bwc
    @cka
    public bwe getContext() {
        return bwg.dOl;
    }
}
