/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwp
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：CoroutineImpl.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwp.smali
 * ========================================================================= */
package def;

/* compiled from: CoroutineImpl.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\u0003\n\u0002\b\u0003\b&\u0018\u00002\u00020\u00012\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0002B\u001f\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0010\u0010\u0006\u001a\f\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u0002¢\u0006\u0002\u0010\u0007J$\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\u00022\b\u0010\u0014\u001a\u0004\u0018\u00010\u00032\n\u0010\u0006\u001a\u0006\u0012\u0002\b\u00030\u0002H\u0016J\u001a\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\u00022\n\u0010\u0006\u001a\u0006\u0012\u0002\b\u00030\u0002H\u0016J\u001e\u0010\u0015\u001a\u0004\u0018\u00010\u00032\b\u0010\u0016\u001a\u0004\u0018\u00010\u00032\b\u0010\u0017\u001a\u0004\u0018\u00010\u0018H$J\u0012\u0010\u0019\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0003H\u0016J\u0010\u0010\u001a\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u0018H\u0016R\u0010\u0010\b\u001a\u0004\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0018\u0010\n\u001a\f\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u0002X\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\f\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u00028\u0004@\u0004X\u0085\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\t8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\f\u0010\rR\u0019\u0010\u000e\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u00028F¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u0010R\u0012\u0010\u0011\u001a\u00020\u00058\u0004@\u0004X\u0085\u000e¢\u0006\u0002\n\u0000¨\u0006\u001b"}, aMD = {"Lkotlin/coroutines/experimental/jvm/internal/CoroutineImpl;", "Lkotlin/jvm/internal/Lambda;", "Lkotlin/coroutines/experimental/Continuation;", "", "arity", "", "completion", "(ILkotlin/coroutines/experimental/Continuation;)V", "_context", "Lkotlin/coroutines/experimental/CoroutineContext;", "_facade", com.umeng.analytics.pro.b.M, "getContext", "()Lkotlin/coroutines/experimental/CoroutineContext;", "facade", "getFacade", "()Lkotlin/coroutines/experimental/Continuation;", "label", "create", "", "value", "doResume", "data", com.umeng.analytics.pro.b.ao, "", "resume", "resumeWithException", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public abstract class bwp extends bzt implements bwc<Object> {
    private final bwe _context;
    private bwc<Object> _facade;

    @bwx
    @ckb
    protected bwc<Object> completion;

    @bwx
    protected int label;

    @ckb
    protected abstract Object doResume(@ckb Object obj, @ckb Throwable th);

    public bwp(int i, @ckb bwc<Object> bwcVar) {
        super(i);
        this.completion = bwcVar;
        this.label = this.completion != null ? 0 : -1;
        bwc<Object> bwcVar2 = this.completion;
        this._context = bwcVar2 != null ? bwcVar2.getContext() : null;
    }

    @Override // def.bwc
    @cka
    public bwe getContext() {
        bwe bweVar = this._context;
        if (bweVar == null) {
            bzs.aPe();
        }
        return bweVar;
    }

    @cka
    public final bwc<Object> getFacade() {
        if (this._facade == null) {
            bwe bweVar = this._context;
            if (bweVar == null) {
                bzs.aPe();
            }
            this._facade = bwq.a(bweVar, this);
        }
        bwc<Object> bwcVar = this._facade;
        if (bwcVar == null) {
            bzs.aPe();
        }
        return bwcVar;
    }

    @Override // def.bwc
    public void resume(@ckb Object obj) {
        bwc<Object> bwcVar = this.completion;
        if (bwcVar == null) {
            bzs.aPe();
        }
        try {
            Object doResume = doResume(obj, null);
            if (doResume != bwo.aNV()) {
                if (bwcVar == null) {
                    throw new kotlin.an("null cannot be cast to non-null type kotlin.coroutines.experimental.Continuation<kotlin.Any?>");
                }
                bwcVar.resume(doResume);
            }
        } catch (Throwable th) {
            bwcVar.resumeWithException(th);
        }
    }

    @Override // def.bwc
    public void resumeWithException(@cka Throwable th) {
        bzs.j(th, com.umeng.analytics.pro.b.ao);
        bwc<Object> bwcVar = this.completion;
        if (bwcVar == null) {
            bzs.aPe();
        }
        try {
            Object doResume = doResume(null, th);
            if (doResume != bwo.aNV()) {
                if (bwcVar == null) {
                    throw new kotlin.an("null cannot be cast to non-null type kotlin.coroutines.experimental.Continuation<kotlin.Any?>");
                }
                bwcVar.resume(doResume);
            }
        } catch (Throwable th2) {
            bwcVar.resumeWithException(th2);
        }
    }

    @cka
    public bwc<kotlin.aq> create(@cka bwc<?> bwcVar) {
        bzs.j(bwcVar, "completion");
        throw new IllegalStateException("create(Continuation) has not been overridden");
    }

    @cka
    public bwc<kotlin.aq> create(@ckb Object obj, @cka bwc<?> bwcVar) {
        bzs.j(bwcVar, "completion");
        throw new IllegalStateException("create(Any?;Continuation) has not been overridden");
    }
}
