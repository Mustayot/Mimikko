package kotlin.internal.contracts;

import def.ber;
import def.cka;
import def.ckb;
import kotlin.ad;
import kotlin.s;

/* compiled from: ContractBuilder.kt */
@ad(aMJ = ber.VERSION_NAME)
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\ba\u0018\u00002\u00020\u0001J&\u0010\u0002\u001a\u00020\u0003\"\u0004\b\u0000\u0010\u00042\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00040\u00062\b\b\u0002\u0010\u0007\u001a\u00020\bH'J\b\u0010\t\u001a\u00020\nH'J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0001H'J\b\u0010\f\u001a\u00020\rH'¨\u0006\u000e"}, aMD = {"Lkotlin/internal/contracts/ContractBuilder;", "", "callsInPlace", "Lkotlin/internal/contracts/CallsInPlace;", "R", "lambda", "Lkotlin/Function;", "kind", "Lkotlin/internal/contracts/InvocationKind;", "returns", "Lkotlin/internal/contracts/Returns;", "value", "returnsNotNull", "Lkotlin/internal/contracts/ReturnsNotNull;", "kotlin-stdlib"}, k = 1)
@kotlin.internal.b
/* loaded from: classes2.dex */
public interface c {
    @cka
    @kotlin.internal.b
    <R> kotlin.internal.contracts.a a(@cka kotlin.g<? extends R> gVar, @cka InvocationKind invocationKind);

    @cka
    @kotlin.internal.b
    f aNZ();

    @cka
    @kotlin.internal.b
    g aOa();

    @cka
    @kotlin.internal.b
    f cY(@ckb Object obj);

    /* compiled from: ContractBuilder.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
    public static final class a {
        @cka
        @kotlin.internal.b
        public static /* synthetic */ kotlin.internal.contracts.a a(c cVar, kotlin.g gVar, InvocationKind invocationKind, int i, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: callsInPlace");
            }
            if ((i & 2) != 0) {
                invocationKind = InvocationKind.UNKNOWN;
            }
            return cVar.a(gVar, invocationKind);
        }
    }
}
