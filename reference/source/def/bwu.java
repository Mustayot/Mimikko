/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwu
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：AutoCloseable.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwu.smali
 * ========================================================================= */
package def;

/* compiled from: AutoCloseable.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0018\u0010\u0000\u001a\u00020\u0001*\u0004\u0018\u00010\u00022\b\u0010\u0003\u001a\u0004\u0018\u00010\u0004H\u0001\u001a8\u0010\u0005\u001a\u0002H\u0006\"\n\b\u0000\u0010\u0007*\u0004\u0018\u00010\u0002\"\u0004\b\u0001\u0010\u0006*\u0002H\u00072\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u0002H\u0007\u0012\u0004\u0012\u0002H\u00060\tH\u0087\b¢\u0006\u0002\u0010\n¨\u0006\u000b"}, aMD = {"closeFinally", "", "Ljava/lang/AutoCloseable;", "cause", "", "use", "R", "T", "block", "Lkotlin/Function1;", "(Ljava/lang/AutoCloseable;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;", "kotlin-stdlib-jdk7"}, aMF = "kotlin", k = 2)
@bwz(name = "AutoCloseableKt")
/* loaded from: classes3.dex */
public final class bwu {
    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final <T extends AutoCloseable, R> R a(T t, bxp<? super T, ? extends R> bxpVar) {
        Throwable th = (Throwable) null;
        try {
            return bxpVar.invoke(t);
        } finally {
            bzp.rC(1);
            a(t, th);
            bzp.rD(1);
        }
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.aa
    public static final void a(@ckb AutoCloseable autoCloseable, @ckb Throwable th) {
        if (autoCloseable == null) {
            return;
        }
        if (th == null) {
            autoCloseable.close();
            return;
        }
        try {
            autoCloseable.close();
        } catch (Throwable th2) {
            th.addSuppressed(th2);
        }
    }
}
