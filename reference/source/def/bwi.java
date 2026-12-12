/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwi
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：SafeContinuationJvm.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwi.smali
 * ========================================================================= */
package def;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* compiled from: SafeContinuationJvm.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000.\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\u0003\n\u0002\b\u0003\b\u0001\u0018\u0000 \u0015*\u0006\b\u0000\u0010\u0001 \u00002\b\u0012\u0004\u0012\u0002H\u00010\u0002:\u0002\u0015\u0016B\u0015\b\u0011\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0002¢\u0006\u0002\u0010\u0004B\u001f\b\u0000\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0002\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\u0002\u0010\u0007J\n\u0010\r\u001a\u0004\u0018\u00010\u0006H\u0001J\u0015\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00028\u0000H\u0016¢\u0006\u0002\u0010\u0011J\u0010\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u0014H\u0016R\u0014\u0010\b\u001a\u00020\t8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\n\u0010\u000bR\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0002X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\u0004\u0018\u00010\u00068\u0002@\u0002X\u0083\u000e¢\u0006\u0002\n\u0000¨\u0006\u0017"}, aMD = {"Lkotlin/coroutines/experimental/SafeContinuation;", "T", "Lkotlin/coroutines/experimental/Continuation;", "delegate", "(Lkotlin/coroutines/experimental/Continuation;)V", "initialResult", "", "(Lkotlin/coroutines/experimental/Continuation;Ljava/lang/Object;)V", com.umeng.analytics.pro.b.M, "Lkotlin/coroutines/experimental/CoroutineContext;", "getContext", "()Lkotlin/coroutines/experimental/CoroutineContext;", "result", "getResult", "resume", "", "value", "(Ljava/lang/Object;)V", "resumeWithException", com.umeng.analytics.pro.b.ao, "", "Companion", "Fail", "kotlin-stdlib"}, k = 1)
@kotlin.aa
/* loaded from: classes3.dex */
public final class bwi<T> implements bwc<T> {
    private final bwc<T> dOm;
    private volatile Object result;
    public static final a dOq = new a(null);
    private static final Object dOn = new Object();
    private static final Object dOo = new Object();
    private static final AtomicReferenceFieldUpdater<bwi<?>, Object> dOp = AtomicReferenceFieldUpdater.newUpdater(bwi.class, Object.class, "result");

    /* JADX WARN: Multi-variable type inference failed */
    public bwi(@cka bwc<? super T> bwcVar, @ckb Object obj) {
        bzs.j(bwcVar, "delegate");
        this.dOm = bwcVar;
        this.result = obj;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    @kotlin.aa
    public bwi(@cka bwc<? super T> bwcVar) {
        this(bwcVar, dOn);
        bzs.j(bwcVar, "delegate");
    }

    @Override // def.bwc
    @cka
    public bwe getContext() {
        return this.dOm.getContext();
    }

    /* compiled from: SafeContinuationJvm.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002RZ\u0010\u0003\u001aF\u0012\u0014\u0012\u0012\u0012\u0002\b\u0003 \u0006*\b\u0012\u0002\b\u0003\u0018\u00010\u00050\u0005\u0012\u0006\u0012\u0004\u0018\u00010\u0001 \u0006*\"\u0012\u0014\u0012\u0012\u0012\u0002\b\u0003 \u0006*\b\u0012\u0002\b\u0003\u0018\u00010\u00050\u0005\u0012\u0006\u0012\u0004\u0018\u00010\u0001\u0018\u00010\u00040\u00048\u0002X\u0083\u0004¢\u0006\b\n\u0000\u0012\u0004\b\u0007\u0010\u0002R\u0010\u0010\b\u001a\u0004\u0018\u00010\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\n"}, aMD = {"Lkotlin/coroutines/experimental/SafeContinuation$Companion;", "", "()V", "RESULT", "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;", "Lkotlin/coroutines/experimental/SafeContinuation;", "kotlin.jvm.PlatformType", "RESULT$annotations", "RESUMED", "UNDECIDED", "kotlin-stdlib"}, k = 1)
    public static final class a {
        @bxc
        private static /* synthetic */ void aNQ() {
        }

        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }
    }

    /* compiled from: SafeContinuationJvm.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0004\b\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0007"}, aMD = {"Lkotlin/coroutines/experimental/SafeContinuation$Fail;", "", com.umeng.analytics.pro.b.ao, "", "(Ljava/lang/Throwable;)V", "getException", "()Ljava/lang/Throwable;", "kotlin-stdlib"}, k = 1)
    private static final class b {

        @cka
        private final Throwable gb;

        public b(@cka Throwable th) {
            bzs.j(th, com.umeng.analytics.pro.b.ao);
            this.gb = th;
        }

        @cka
        public final Throwable getException() {
            return this.gb;
        }
    }

    @Override // def.bwc
    public void resume(T t) {
        while (true) {
            Object obj = this.result;
            if (obj == dOn) {
                if (dOp.compareAndSet(this, dOn, t)) {
                    return;
                }
            } else {
                if (obj != bwo.aNV()) {
                    throw new IllegalStateException("Already resumed");
                }
                if (dOp.compareAndSet(this, bwo.aNV(), dOo)) {
                    this.dOm.resume(t);
                    return;
                }
            }
        }
    }

    @Override // def.bwc
    public void resumeWithException(@cka Throwable th) {
        bzs.j(th, com.umeng.analytics.pro.b.ao);
        while (true) {
            Object obj = this.result;
            if (obj == dOn) {
                if (dOp.compareAndSet(this, dOn, new b(th))) {
                    return;
                }
            } else {
                if (obj != bwo.aNV()) {
                    throw new IllegalStateException("Already resumed");
                }
                if (dOp.compareAndSet(this, bwo.aNV(), dOo)) {
                    this.dOm.resumeWithException(th);
                    return;
                }
            }
        }
    }

    @ckb
    @kotlin.aa
    public final Object getResult() {
        Object obj = this.result;
        if (obj == dOn) {
            if (dOp.compareAndSet(this, dOn, bwo.aNV())) {
                return bwo.aNV();
            }
            obj = this.result;
        }
        if (obj == dOo) {
            return bwo.aNV();
        }
        if (obj instanceof b) {
            throw ((b) obj).getException();
        }
        return obj;
    }
}
