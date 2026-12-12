package kotlin.internal;

import def.bzs;
import def.cka;
import def.ckb;
import java.util.regex.MatchResult;
import kotlin.s;

/* compiled from: PlatformImplementations.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0010\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0006H\u0016J\u001a\u0010\b\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rH\u0016¨\u0006\u000e"}, aMD = {"Lkotlin/internal/PlatformImplementations;", "", "()V", "addSuppressed", "", "cause", "", com.umeng.analytics.pro.b.ao, "getMatchResultNamedGroup", "Lkotlin/text/MatchGroup;", "matchResult", "Ljava/util/regex/MatchResult;", "name", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
public class k {
    public void a(@cka Throwable th, @cka Throwable th2) {
        bzs.j(th, "cause");
        bzs.j(th2, com.umeng.analytics.pro.b.ao);
    }

    @ckb
    public kotlin.text.h a(@cka MatchResult matchResult, @cka String str) {
        bzs.j(matchResult, "matchResult");
        bzs.j(str, "name");
        throw new UnsupportedOperationException("Retrieving groups by name is not supported on this platform.");
    }
}
