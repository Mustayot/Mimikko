/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cjf
 * 原始类名 : RxTransaction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cjf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.concurrent.Callable;
import Preconditions.Observable;
import Preconditions.Scheduler;

/* compiled from: RxTransaction.java */
@cia
/* loaded from: classes3.dex */
public class RxTransaction extends RxBase {
    private final chs ecW;

    @Override // def.cjc
    @cia
    public /* bridge */ /* synthetic */ Scheduler aZm() {
        return super.aZm();
    }

    public cjf(chs chsVar) {
        this.ecW = chsVar;
    }

    public cjf(chs chsVar, Scheduler scheduler) {
        super(scheduler);
        this.ecW = chsVar;
    }

    @cia
    public Observable<Void> M(final Runnable runnable) {
        return e(new Callable<Void>() { // from class: def.cjf.1
            @Override // java.util.concurrent.Callable
            public Void call() throws Exception {
                cjf.this.ecW.K(runnable);
                return null;
            }
        });
    }

    @cia
    public <T> Observable<T> f(final Callable<T> callable) {
        return e(new Callable<T>() { // from class: def.cjf.2
            @Override // java.util.concurrent.Callable
            public T call() throws Exception {
                return (T) cjf.this.ecW.b(callable);
            }
        });
    }

    @cia
    public chs aZv() {
        return this.ecW;
    }
}
