/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvz
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Timer.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvz.smali
 * ========================================================================= */
package def;

import java.util.Date;
import java.util.Timer;
import java.util.TimerTask;

/* compiled from: Timer.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00004\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\b\u001aJ\u0010\u0000\u001a\u00020\u00012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001aL\u0010\u0000\u001a\u00020\u00012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u000f\u001a\u00020\t2\u0006\u0010\b\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001a\u001a\u0010\u0010\u001a\u00020\u00012\b\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0001\u001aJ\u0010\u0010\u001a\u00020\u00012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001aL\u0010\u0010\u001a\u00020\u00012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u000f\u001a\u00020\t2\u0006\u0010\b\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001a$\u0010\u0011\u001a\u00020\f2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001a0\u0010\u0012\u001a\u00020\f*\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u00072\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001a8\u0010\u0012\u001a\u00020\f*\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001a0\u0010\u0012\u001a\u00020\f*\u00020\u00012\u0006\u0010\u0014\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001a8\u0010\u0012\u001a\u00020\f*\u00020\u00012\u0006\u0010\u0014\u001a\u00020\t2\u0006\u0010\b\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001a8\u0010\u0015\u001a\u00020\f*\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b\u001a8\u0010\u0015\u001a\u00020\f*\u00020\u00012\u0006\u0010\u0014\u001a\u00020\t2\u0006\u0010\b\u001a\u00020\t2\u0019\b\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000b¢\u0006\u0002\b\u000eH\u0087\b¨\u0006\u0016"}, aMD = {"fixedRateTimer", "Ljava/util/Timer;", "name", "", "daemon", "", "startAt", "Ljava/util/Date;", "period", "", "action", "Lkotlin/Function1;", "Ljava/util/TimerTask;", "", "Lkotlin/ExtensionFunctionType;", "initialDelay", "timer", "timerTask", "schedule", "time", "delay", "scheduleAtFixedRate", "kotlin-stdlib"}, k = 2)
@bwz(name = "TimersKt")
/* loaded from: classes3.dex */
public final class bvz {
    @kotlin.internal.f
    private static final TimerTask a(@cka Timer timer, long j, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        a aVar = new a(bxpVar);
        timer.schedule(aVar, j);
        return aVar;
    }

    @kotlin.internal.f
    private static final TimerTask a(@cka Timer timer, Date date, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        a aVar = new a(bxpVar);
        timer.schedule(aVar, date);
        return aVar;
    }

    @kotlin.internal.f
    private static final TimerTask a(@cka Timer timer, long j, long j2, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        a aVar = new a(bxpVar);
        timer.schedule(aVar, j, j2);
        return aVar;
    }

    @kotlin.internal.f
    private static final TimerTask a(@cka Timer timer, Date date, long j, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        a aVar = new a(bxpVar);
        timer.schedule(aVar, date, j);
        return aVar;
    }

    @kotlin.internal.f
    private static final TimerTask b(@cka Timer timer, long j, long j2, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        a aVar = new a(bxpVar);
        timer.scheduleAtFixedRate(aVar, j, j2);
        return aVar;
    }

    @kotlin.internal.f
    private static final TimerTask b(@cka Timer timer, Date date, long j, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        a aVar = new a(bxpVar);
        timer.scheduleAtFixedRate(aVar, date, j);
        return aVar;
    }

    @cka
    @kotlin.aa
    public static final Timer s(@ckb String str, boolean z) {
        return str == null ? new Timer(z) : new Timer(str, z);
    }

    @kotlin.internal.f
    static /* synthetic */ Timer a(String str, boolean z, long j, long j2, bxp bxpVar, int i, Object obj) {
        if ((i & 1) != 0) {
            str = (String) null;
        }
        if ((i & 2) != 0) {
            z = false;
        }
        if ((i & 4) != 0) {
            j = 0;
        }
        Timer s = s(str, z);
        s.schedule(new a(bxpVar), j, j2);
        return s;
    }

    @kotlin.internal.f
    private static final Timer a(String str, boolean z, long j, long j2, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        Timer s = s(str, z);
        s.schedule(new a(bxpVar), j, j2);
        return s;
    }

    @kotlin.internal.f
    static /* synthetic */ Timer a(String str, boolean z, Date date, long j, bxp bxpVar, int i, Object obj) {
        if ((i & 1) != 0) {
            str = (String) null;
        }
        if ((i & 2) != 0) {
            z = false;
        }
        Timer s = s(str, z);
        s.schedule(new a(bxpVar), date, j);
        return s;
    }

    @kotlin.internal.f
    private static final Timer a(String str, boolean z, Date date, long j, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        Timer s = s(str, z);
        s.schedule(new a(bxpVar), date, j);
        return s;
    }

    @kotlin.internal.f
    static /* synthetic */ Timer b(String str, boolean z, long j, long j2, bxp bxpVar, int i, Object obj) {
        if ((i & 1) != 0) {
            str = (String) null;
        }
        if ((i & 2) != 0) {
            z = false;
        }
        if ((i & 4) != 0) {
            j = 0;
        }
        Timer s = s(str, z);
        s.scheduleAtFixedRate(new a(bxpVar), j, j2);
        return s;
    }

    @kotlin.internal.f
    private static final Timer b(String str, boolean z, long j, long j2, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        Timer s = s(str, z);
        s.scheduleAtFixedRate(new a(bxpVar), j, j2);
        return s;
    }

    @kotlin.internal.f
    static /* synthetic */ Timer b(String str, boolean z, Date date, long j, bxp bxpVar, int i, Object obj) {
        if ((i & 1) != 0) {
            str = (String) null;
        }
        if ((i & 2) != 0) {
            z = false;
        }
        Timer s = s(str, z);
        s.scheduleAtFixedRate(new a(bxpVar), date, j);
        return s;
    }

    @kotlin.internal.f
    private static final Timer b(String str, boolean z, Date date, long j, bxp<? super TimerTask, kotlin.aq> bxpVar) {
        Timer s = s(str, z);
        s.scheduleAtFixedRate(new a(bxpVar), date, j);
        return s;
    }

    /* compiled from: Timer.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0003\u001a\u00020\u0004H\u0016¨\u0006\u0005"}, aMD = {"kotlin/concurrent/TimersKt$timerTask$1", "Ljava/util/TimerTask;", "(Lkotlin/jvm/functions/Function1;)V", "run", "", "kotlin-stdlib"}, k = 1)
    public static final class a extends TimerTask {
        final /* synthetic */ bxp $action;

        public a(bxp bxpVar) {
            this.$action = bxpVar;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            this.$action.invoke(this);
        }
    }

    @kotlin.internal.f
    private static final TimerTask d(bxp<? super TimerTask, kotlin.aq> bxpVar) {
        return new a(bxpVar);
    }
}
