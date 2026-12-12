package kotlin;

import def.bxo;
import def.bzp;
import def.cfr;

/* compiled from: Synchronized.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0002\b\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a*\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u00012\u0006\u0010\u0002\u001a\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0005H\u0087\b¢\u0006\u0002\u0010\u0006¨\u0006\u0007"}, aMD = {"synchronized", "R", cfr.eaV, "", "block", "Lkotlin/Function0;", "(Ljava/lang/Object;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;", "kotlin-stdlib"}, aME = "kotlin/StandardKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class ag extends af {
    @kotlin.internal.f
    private static final <R> R d(Object obj, bxo<? extends R> bxoVar) {
        R invoke;
        synchronized (obj) {
            try {
                invoke = bxoVar.invoke();
                bzp.rC(1);
            } catch (Throwable th) {
                bzp.rC(1);
                bzp.rD(1);
                throw th;
            }
        }
        bzp.rD(1);
        return invoke;
    }
}
