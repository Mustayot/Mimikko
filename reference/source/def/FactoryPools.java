/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sb
 * 原始类名 : FactoryPools
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.v4.util.Pools;
import android.util.Log;
import java.util.ArrayList;
import java.util.List;

/* compiled from: FactoryPools.java */
/* loaded from: classes.dex */
public final class FactoryPools {
    private static final String TAG = "FactoryPools";
    private static final int aJV = 20;
    private static final d<Object> aJW = new TaskExecutor<Object>() { // from class: def.sb.1
        @Override // def.sb.d
        public void reset(@NonNull Object obj) {
        }
    };

    /* compiled from: FactoryPools.java */
    public interface R<T> {
        T xL();
    }

    /* compiled from: FactoryPools.java */
    public interface DefaultTaskExecutor {
        @NonNull
        sd xE();
    }

    /* compiled from: FactoryPools.java */
    public interface TaskExecutor<T> {
        void reset(@NonNull T t);
    }

    private sb() {
    }

    @NonNull
    public static <T extends DefaultTaskExecutor> Pools.Pool<T> a(int i, @NonNull a<T> aVar) {
        return a(new Pools.SimplePool(i), aVar);
    }

    @NonNull
    public static <T extends DefaultTaskExecutor> Pools.Pool<T> b(int i, @NonNull a<T> aVar) {
        return a(new Pools.SynchronizedPool(i), aVar);
    }

    @NonNull
    public static <T> Pools.Pool<List<T>> BJ() {
        return de(20);
    }

    @NonNull
    public static <T> Pools.Pool<List<T>> de(int i) {
        return a(new Pools.SynchronizedPool(i), new R<List<T>>() { // from class: def.sb.2
            @Override // def.sb.a
            @NonNull
            /* renamed from: BL, reason: merged with bridge method [inline-methods] */
            public List<T> xL() {
                return new ArrayList();
            }
        }, new TaskExecutor<List<T>>() { // from class: def.sb.3
            @Override // def.sb.d
            /* renamed from: C, reason: merged with bridge method [inline-methods] */
            public void reset(@NonNull List<T> list) {
                list.clear();
            }
        });
    }

    @NonNull
    private static <T extends DefaultTaskExecutor> Pools.Pool<T> a(@NonNull Pools.Pool<T> pool, @NonNull a<T> aVar) {
        return a(pool, aVar, BK());
    }

    @NonNull
    private static <T> Pools.Pool<T> a(@NonNull Pools.Pool<T> pool, @NonNull a<T> aVar, @NonNull d<T> dVar) {
        return new ArchTaskExecutor(pool, aVar, dVar);
    }

    @NonNull
    private static <T> d<T> BK() {
        return (d<T>) aJW;
    }

    /* compiled from: FactoryPools.java */
    private static final class ArchTaskExecutor<T> implements Pools.Pool<T> {
        private final a<T> aJX;
        private final d<T> aJY;
        private final Pools.Pool<T> azc;

        b(@NonNull Pools.Pool<T> pool, @NonNull a<T> aVar, @NonNull d<T> dVar) {
            this.azc = pool;
            this.aJX = aVar;
            this.aJY = dVar;
        }

        @Override // android.support.v4.util.Pools.Pool
        public T acquire() {
            T acquire = this.azc.acquire();
            if (acquire == null) {
                acquire = this.aJX.xL();
                if (Log.isLoggable(sb.TAG, 2)) {
                    Log.v(sb.TAG, "Created new " + acquire.getClass());
                }
            }
            if (acquire instanceof DefaultTaskExecutor) {
                acquire.xE().bp(false);
            }
            return (T) acquire;
        }

        @Override // android.support.v4.util.Pools.Pool
        public boolean release(@NonNull T t) {
            if (t instanceof DefaultTaskExecutor) {
                ((c) t).xE().bp(true);
            }
            this.aJY.reset(t);
            return this.azc.release(t);
        }
    }
}
