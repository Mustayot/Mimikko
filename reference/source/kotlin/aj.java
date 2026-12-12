package kotlin;

import def.bxo;
import def.bzf;
import def.bzs;
import def.cfr;
import def.cka;
import def.ckb;
import java.io.Serializable;

/* compiled from: Lazy.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0003\u0018\u0000*\u0006\b\u0000\u0010\u0001 \u00012\b\u0012\u0004\u0012\u0002H\u00010\u00022\u00060\u0003j\u0002`\u0004B\u001f\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00028\u00000\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\tJ\b\u0010\u000e\u001a\u00020\u000fH\u0016J\b\u0010\u0010\u001a\u00020\u0011H\u0016J\b\u0010\u0012\u001a\u00020\bH\u0002R\u0014\u0010\n\u001a\u0004\u0018\u00010\b8\u0002@\u0002X\u0083\u000e¢\u0006\u0002\n\u0000R\u0016\u0010\u0005\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\u0006X\u0088\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00028\u00008VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\f\u0010\r¨\u0006\u0013"}, aMD = {"Lkotlin/SynchronizedLazyImpl;", "T", "Lkotlin/Lazy;", "Ljava/io/Serializable;", "Lkotlin/io/Serializable;", "initializer", "Lkotlin/Function0;", cfr.eaV, "", "(Lkotlin/jvm/functions/Function0;Ljava/lang/Object;)V", "_value", "value", "getValue", "()Ljava/lang/Object;", "isInitialized", "", "toString", "", "writeReplace", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
final class aj<T> implements Serializable, l<T> {
    private volatile Object _value;
    private bxo<? extends T> initializer;
    private final Object lock;

    public aj(@cka bxo<? extends T> bxoVar, @ckb Object obj) {
        bzs.j(bxoVar, "initializer");
        this.initializer = bxoVar;
        this._value = ao.dNg;
        this.lock = obj == null ? this : obj;
    }

    public /* synthetic */ aj(bxo bxoVar, Object obj, int i, bzf bzfVar) {
        this(bxoVar, (i & 2) != 0 ? null : obj);
    }

    @Override // kotlin.l
    public T getValue() {
        T t;
        T t2 = (T) this._value;
        if (t2 != ao.dNg) {
            return t2;
        }
        synchronized (this.lock) {
            t = (T) this._value;
            if (t == ao.dNg) {
                bxo<? extends T> bxoVar = this.initializer;
                if (bxoVar == null) {
                    bzs.aPe();
                }
                t = bxoVar.invoke();
                this._value = t;
                this.initializer = (bxo) null;
            }
        }
        return t;
    }

    @Override // kotlin.l
    public boolean isInitialized() {
        return this._value != ao.dNg;
    }

    @cka
    public String toString() {
        return isInitialized() ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }

    private final Object writeReplace() {
        return new h(getValue());
    }
}
