/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvy
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Thread.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvy.smali
 * ========================================================================= */
package def;

/* compiled from: Thread.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000:\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u001aJ\u0010\u0000\u001a\u00020\u00012\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\b\b\u0002\u0010\t\u001a\u00020\n2\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f\u001a0\u0010\u000e\u001a\u0002H\u000f\"\b\b\u0000\u0010\u000f*\u00020\u0010*\b\u0012\u0004\u0012\u0002H\u000f0\u00112\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u0002H\u000f0\fH\u0087\b¢\u0006\u0002\u0010\u0013¨\u0006\u0014"}, aMD = {"thread", "Ljava/lang/Thread;", "start", "", "isDaemon", "contextClassLoader", "Ljava/lang/ClassLoader;", "name", "", "priority", "", "block", "Lkotlin/Function0;", "", "getOrSet", "T", "", "Ljava/lang/ThreadLocal;", "default", "(Ljava/lang/ThreadLocal;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;", "kotlin-stdlib"}, k = 2)
@bwz(name = "ThreadsKt")
/* loaded from: classes3.dex */
public final class bvy {

    /* compiled from: Thread.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0003\u001a\u00020\u0004H\u0016¨\u0006\u0005"}, aMD = {"kotlin/concurrent/ThreadsKt$thread$thread$1", "Ljava/lang/Thread;", "(Lkotlin/jvm/functions/Function0;)V", "run", "", "kotlin-stdlib"}, k = 1)
    public static final class a extends Thread {
        final /* synthetic */ bxo dOf;

        a(bxo bxoVar) {
            this.dOf = bxoVar;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            this.dOf.invoke();
        }
    }

    @cka
    public static /* synthetic */ Thread a(boolean z, boolean z2, ClassLoader classLoader, String str, int i, bxo bxoVar, int i2, Object obj) {
        boolean z3 = (i2 & 1) != 0 ? true : z;
        boolean z4 = (i2 & 2) != 0 ? false : z2;
        if ((i2 & 4) != 0) {
            classLoader = (ClassLoader) null;
        }
        ClassLoader classLoader2 = classLoader;
        if ((i2 & 8) != 0) {
            str = (String) null;
        }
        return a(z3, z4, classLoader2, str, (i2 & 16) != 0 ? -1 : i, bxoVar);
    }

    @cka
    public static final Thread a(boolean z, boolean z2, @ckb ClassLoader classLoader, @ckb String str, int i, @cka bxo<kotlin.aq> bxoVar) {
        bzs.j(bxoVar, "block");
        a aVar = new a(bxoVar);
        if (z2) {
            aVar.setDaemon(true);
        }
        if (i > 0) {
            aVar.setPriority(i);
        }
        if (str != null) {
            aVar.setName(str);
        }
        if (classLoader != null) {
            aVar.setContextClassLoader(classLoader);
        }
        if (z) {
            aVar.start();
        }
        return aVar;
    }

    @kotlin.internal.f
    private static final <T> T a(@cka ThreadLocal<T> threadLocal, bxo<? extends T> bxoVar) {
        T t = threadLocal.get();
        if (t != null) {
            return t;
        }
        T invoke = bxoVar.invoke();
        threadLocal.set(invoke);
        return invoke;
    }
}
