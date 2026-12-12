/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.c
 * 原始类名 : DefaultTaskExecutor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/c.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.Looper;
import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* compiled from: DefaultTaskExecutor.java */
@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes3.dex */
public class DefaultTaskExecutor extends TaskExecutor {

    @Nullable
    private volatile Handler aK;
    private final Object mLock = new Object();
    private ExecutorService aJ = Executors.newFixedThreadPool(2);

    @Override // def.d
    public void c(Runnable runnable) {
        this.aJ.execute(runnable);
    }

    @Override // def.d
    public void d(Runnable runnable) {
        if (this.aK == null) {
            synchronized (this.mLock) {
                if (this.aK == null) {
                    this.aK = new Handler(Looper.getMainLooper());
                }
            }
        }
        this.aK.post(runnable);
    }

    @Override // def.d
    public boolean V() {
        return Looper.getMainLooper().getThread() == Thread.currentThread();
    }
}
