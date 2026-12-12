package kotlin.internal.contracts;

import def.ber;
import kotlin.ad;
import kotlin.s;

/* compiled from: ContractBuilder.kt */
@ad(aMJ = ber.VERSION_NAME)
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0006\b\u0081\u0001\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002j\u0002\b\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006¨\u0006\u0007"}, aMD = {"Lkotlin/internal/contracts/InvocationKind;", "", "(Ljava/lang/String;I)V", "AT_MOST_ONCE", "AT_LEAST_ONCE", "EXACTLY_ONCE", "UNKNOWN", "kotlin-stdlib"}, k = 1)
@kotlin.internal.b
/* loaded from: classes2.dex */
public enum InvocationKind {
    AT_MOST_ONCE,
    AT_LEAST_ONCE,
    EXACTLY_ONCE,
    UNKNOWN
}
