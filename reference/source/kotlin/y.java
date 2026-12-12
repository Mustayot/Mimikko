package kotlin;

import def.bxo;

/* compiled from: AssertionsJVM.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0018\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\u001a\u0011\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0087\b\u001a\u001f\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005H\u0087\b¨\u0006\u0007"}, aMD = {"assert", "", "value", "", "lazyMessage", "Lkotlin/Function0;", "", "kotlin-stdlib"}, aME = "kotlin/PreconditionsKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class y {
    @kotlin.internal.f
    private static final void gv(boolean z) {
        if (au.aci && !z) {
            throw new AssertionError("Assertion failed");
        }
    }

    @kotlin.internal.f
    private static final void a(boolean z, bxo<? extends Object> bxoVar) {
        if (au.aci && !z) {
            throw new AssertionError(bxoVar.invoke());
        }
    }
}
