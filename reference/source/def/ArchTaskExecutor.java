/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.b
 * 原始类名 : ArchTaskExecutor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/b.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;
import java.util.concurrent.Executor;

/* compiled from: ArchTaskExecutor.java */
@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes3.dex */
public class ArchTaskExecutor extends TaskExecutor {
    private static volatile b aF;

    @NonNull
    private static final Executor sMainThreadExecutor = new Executor() { // from class: def.b.1
        @Override // java.util.concurrent.Executor
        public void execute(Runnable runnable) {
            b.T().d(runnable);
        }
    };

    @NonNull
    private static final Executor aI = new Executor() { // from class: def.b.2
        @Override // java.util.concurrent.Executor
        public void execute(Runnable runnable) {
            b.T().c(runnable);
        }
    };

    @NonNull
    private d aH = new DefaultTaskExecutor();

    @NonNull
    private d aG = this.aH;

    private b() {
    }

    @NonNull
    public static b T() {
        if (aF != null) {
            return aF;
        }
        synchronized (b.class) {
            if (aF == null) {
                aF = new ArchTaskExecutor();
            }
        }
        return aF;
    }

    public void a(@Nullable d dVar) {
        if (dVar == null) {
            dVar = this.aH;
        }
        this.aG = dVar;
    }

    @Override // def.d
    public void c(Runnable runnable) {
        this.aG.c(runnable);
    }

    @Override // def.d
    public void d(Runnable runnable) {
        this.aG.d(runnable);
    }

    @NonNull
    public static Executor getMainThreadExecutor() {
        return sMainThreadExecutor;
    }

    @NonNull
    public static Executor U() {
        return aI;
    }

    @Override // def.d
    public boolean V() {
        return this.aG.V();
    }
}
