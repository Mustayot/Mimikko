package kotlin;

import def.bzs;
import def.cka;
import java.io.PrintStream;
import java.io.PrintWriter;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Exceptions.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000&\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0010\u0003\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\b\u001a\u00020\t*\u00020\u00032\u0006\u0010\n\u001a\u00020\u0003\u001a\r\u0010\u000b\u001a\u00020\t*\u00020\u0003H\u0087\b\u001a\u0015\u0010\u000b\u001a\u00020\t*\u00020\u00032\u0006\u0010\f\u001a\u00020\rH\u0087\b\u001a\u0015\u0010\u000b\u001a\u00020\t*\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u000fH\u0087\b\"$\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u00038FX\u0087\u0004¢\u0006\f\u0012\u0004\b\u0004\u0010\u0005\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0010"}, aMD = {"stackTrace", "", "Ljava/lang/StackTraceElement;", "", "stackTrace$annotations", "(Ljava/lang/Throwable;)V", "getStackTrace", "(Ljava/lang/Throwable;)[Ljava/lang/StackTraceElement;", "addSuppressed", "", com.umeng.analytics.pro.b.ao, "printStackTrace", "stream", "Ljava/io/PrintStream;", "writer", "Ljava/io/PrintWriter;", "kotlin-stdlib"}, aME = "kotlin/ExceptionsKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
public class e {
    public static /* synthetic */ void N(Throwable th) {
    }

    @kotlin.internal.f
    private static final void M(@cka Throwable th) {
        if (th == null) {
            throw new an("null cannot be cast to non-null type java.lang.Throwable");
        }
        th.printStackTrace();
    }

    @kotlin.internal.f
    private static final void a(@cka Throwable th, PrintWriter printWriter) {
        if (th == null) {
            throw new an("null cannot be cast to non-null type java.lang.Throwable");
        }
        th.printStackTrace(printWriter);
    }

    @kotlin.internal.f
    private static final void a(@cka Throwable th, PrintStream printStream) {
        if (th == null) {
            throw new an("null cannot be cast to non-null type java.lang.Throwable");
        }
        th.printStackTrace(printStream);
    }

    @cka
    public static final StackTraceElement[] O(@cka Throwable th) {
        bzs.j(th, "$receiver");
        StackTraceElement[] stackTrace = th.getStackTrace();
        if (stackTrace == null) {
            bzs.aPe();
        }
        return stackTrace;
    }

    public static final void a(@cka Throwable th, @cka Throwable th2) {
        bzs.j(th, "$receiver");
        bzs.j(th2, com.umeng.analytics.pro.b.ao);
        kotlin.internal.l.dOG.a(th, th2);
    }
}
