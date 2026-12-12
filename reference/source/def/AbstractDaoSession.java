/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chs
 * 原始类名 : AbstractDaoSession
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import Preconditions.schedulers.Schedulers;

/* compiled from: AbstractDaoSession.java */
/* loaded from: classes3.dex */
public class AbstractDaoSession {
    private final cid ech;
    private final Map<Class<?>, chq<?, ?>> ecs = new HashMap();
    private volatile cjf ect;
    private volatile cjf ecu;

    public chs(cid cidVar) {
        this.ech = cidVar;
    }

    protected <T> void a(Class<T> cls, chq<T, ?> chqVar) {
        this.ecs.put(cls, chqVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T> long dU(T t) {
        return ba(t.getClass()).dU(t);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T> long dW(T t) {
        return ba(t.getClass()).dW(t);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T> void ea(T t) {
        ba(t.getClass()).ea(t);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T> void eb(T t) {
        ba(t.getClass()).eb(t);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T> void dY(T t) {
        ba(t.getClass()).dY(t);
    }

    public <T> void aX(Class<T> cls) {
        ba(cls).aXw();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public <T, K> T q(Class<T> cls, K k) {
        return (T) ba(cls).y(k);
    }

    public <T, K> List<T> aY(Class<T> cls) {
        return (List<T>) ba(cls).aXu();
    }

    public <T, K> List<T> a(Class<T> cls, String str, String... strArr) {
        return (List<T>) ba(cls).e(str, strArr);
    }

    public <T> ciz<T> aZ(Class<T> cls) {
        return (ciz<T>) ba(cls).aXx();
    }

    public chq<?, ?> ba(Class<? extends Object> cls) {
        chq<?, ?> chqVar = this.ecs.get(cls);
        if (chqVar != null) {
            return chqVar;
        }
        throw new DaoException("No DAO registered for " + cls);
    }

    public void K(Runnable runnable) {
        this.ech.beginTransaction();
        try {
            runnable.run();
            this.ech.setTransactionSuccessful();
        } finally {
            this.ech.endTransaction();
        }
    }

    public <V> V b(Callable<V> callable) throws Exception {
        this.ech.beginTransaction();
        try {
            V call = callable.call();
            this.ech.setTransactionSuccessful();
            return call;
        } finally {
            this.ech.endTransaction();
        }
    }

    public <V> V c(Callable<V> callable) {
        this.ech.beginTransaction();
        try {
            try {
                V call = callable.call();
                this.ech.setTransactionSuccessful();
                return call;
            } catch (Exception e) {
                throw new DaoException("Callable failed", e);
            }
        } finally {
            this.ech.endTransaction();
        }
    }

    public cid aXB() {
        return this.ech;
    }

    public Collection<chq<?, ?>> aXD() {
        return Collections.unmodifiableCollection(this.ecs.values());
    }

    public org.greenrobot.greendao.async.d aXE() {
        return new org.greenrobot.greendao.async.d(this);
    }

    @cia
    public cjf aXF() {
        if (this.ect == null) {
            this.ect = new RxTransaction(this);
        }
        return this.ect;
    }

    @cia
    public cjf aXG() {
        if (this.ecu == null) {
            this.ecu = new RxTransaction(this, Schedulers.io());
        }
        return this.ecu;
    }
}
