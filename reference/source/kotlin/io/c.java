package kotlin.io;

import def.bwz;
import def.bxp;
import def.bzp;
import def.ckb;
import java.io.Closeable;
import kotlin.aa;
import kotlin.ad;

/* compiled from: Closeable.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u0018\u0010\u0000\u001a\u00020\u0001*\u0004\u0018\u00010\u00022\b\u0010\u0003\u001a\u0004\u0018\u00010\u0004H\u0001\u001a;\u0010\u0005\u001a\u0002H\u0006\"\n\b\u0000\u0010\u0007*\u0004\u0018\u00010\u0002\"\u0004\b\u0001\u0010\u0006*\u0002H\u00072\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u0002H\u0007\u0012\u0004\u0012\u0002H\u00060\tH\u0087\bø\u0001\u0000¢\u0006\u0002\u0010\u000b\u0082\u0002\b\n\u0006\b\u0011(\n0\u0001¨\u0006\f"}, aMD = {"closeFinally", "", "Ljava/io/Closeable;", "cause", "", "use", "R", "T", "block", "Lkotlin/Function1;", "Requires newer compiler version to be inlined correctly.", "(Ljava/io/Closeable;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;", "kotlin-stdlib"}, k = 2)
@bwz(name = "CloseableKt")
/* loaded from: classes2.dex */
public final class c {
    @kotlin.internal.f
    private static final <T extends Closeable, R> R a(T t, bxp<? super T, ? extends R> bxpVar) {
        Throwable th = (Throwable) null;
        try {
            R invoke = bxpVar.invoke(t);
            bzp.rC(1);
            if (kotlin.internal.l.D(1, 1, 0)) {
                a(t, th);
            } else if (t != null) {
                t.close();
            }
            bzp.rD(1);
            return invoke;
        } catch (Throwable th2) {
            bzp.rC(1);
            if (kotlin.internal.l.D(1, 1, 0)) {
                a(t, th);
            } else if (t != null) {
                if (th == null) {
                    t.close();
                } else {
                    try {
                        t.close();
                    } catch (Throwable unused) {
                    }
                }
            }
            bzp.rD(1);
            throw th2;
        }
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @aa
    public static final void a(@ckb Closeable closeable, @ckb Throwable th) {
        if (closeable == null) {
            return;
        }
        if (th == null) {
            closeable.close();
            return;
        }
        try {
            closeable.close();
        } catch (Throwable th2) {
            kotlin.d.a(th, th2);
        }
    }
}
