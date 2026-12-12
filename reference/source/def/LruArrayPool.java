/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mq
 * 原始类名 : LruArrayPool
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import java.util.HashMap;
import java.util.Map;
import java.util.NavigableMap;
import java.util.TreeMap;

/* compiled from: LruArrayPool.java */
/* loaded from: classes.dex */
public final class LruArrayPool implements ArrayPool {
    private static final int aBd = 4194304;

    @VisibleForTesting
    static final int aBe = 8;
    private static final int aBf = 2;
    private final mo<a, Object> aAV;
    private final b aBg;
    private final Map<Class<?>, NavigableMap<Integer, Integer>> aBh;
    private final Map<Class<?>, mh<?>> aBi;
    private int currentSize;
    private final int maxSize;

    @VisibleForTesting
    public mq() {
        this.aAV = new GroupedLinkedMap<>();
        this.aBg = new ArchTaskExecutor();
        this.aBh = new HashMap();
        this.aBi = new HashMap();
        this.maxSize = 4194304;
    }

    public mq(int i) {
        this.aAV = new GroupedLinkedMap<>();
        this.aBg = new ArchTaskExecutor();
        this.aBh = new HashMap();
        this.aBi = new HashMap();
        this.maxSize = i;
    }

    @Override // def.mi
    @Deprecated
    public <T> void a(T t, Class<T> cls) {
        put(t);
    }

    @Override // def.mi
    public synchronized <T> void put(T t) {
        Class<?> cls = t.getClass();
        mh<T> w = w(cls);
        int J = w.J(t);
        int xY = w.xY() * J;
        if (cw(xY)) {
            a f = this.aBg.f(J, cls);
            this.aAV.a(f, t);
            NavigableMap<Integer, Integer> v = v(cls);
            Integer num = (Integer) v.get(Integer.valueOf(f.size));
            Integer valueOf = Integer.valueOf(f.size);
            int i = 1;
            if (num != null) {
                i = 1 + num.intValue();
            }
            v.put(valueOf, Integer.valueOf(i));
            this.currentSize += xY;
            yf();
        }
    }

    @Override // def.mi
    public synchronized <T> T c(int i, Class<T> cls) {
        return (T) a(this.aBg.f(i, cls), (Class) cls);
    }

    @Override // def.mi
    public synchronized <T> T b(int i, Class<T> cls) {
        a f;
        Integer ceilingKey = v(cls).ceilingKey(Integer.valueOf(i));
        if (a(i, ceilingKey)) {
            f = this.aBg.f(ceilingKey.intValue(), cls);
        } else {
            f = this.aBg.f(i, cls);
        }
        return (T) a(f, (Class) cls);
    }

    private <T> T a(a aVar, Class<T> cls) {
        mh<T> w = w(cls);
        T t = (T) a(aVar);
        if (t != null) {
            this.currentSize -= w.J(t) * w.xY();
            d(w.J(t), cls);
        }
        if (t != null) {
            return t;
        }
        if (Log.isLoggable(w.getTag(), 2)) {
            Log.v(w.getTag(), "Allocated " + aVar.size + " bytes");
        }
        return w.bY(aVar.size);
    }

    @Nullable
    private <T> T a(a aVar) {
        return (T) this.aAV.b((mo<a, Object>) aVar);
    }

    private boolean cw(int i) {
        return i <= this.maxSize / 2;
    }

    private boolean a(int i, Integer num) {
        return num != null && (ye() || num.intValue() <= i * 8);
    }

    private boolean ye() {
        return this.currentSize == 0 || this.maxSize / this.currentSize >= 2;
    }

    @Override // def.mi
    public synchronized void vL() {
        cx(0);
    }

    @Override // def.mi
    public synchronized void cg(int i) {
        try {
            if (i >= 40) {
                vL();
            } else if (i >= 20 || i == 15) {
                cx(this.maxSize / 2);
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    private void yf() {
        cx(this.maxSize);
    }

    private void cx(int i) {
        while (this.currentSize > i) {
            Object removeLast = this.aAV.removeLast();
            rx.checkNotNull(removeLast);
            mh K = K(removeLast);
            this.currentSize -= K.J(removeLast) * K.xY();
            d(K.J(removeLast), removeLast.getClass());
            if (Log.isLoggable(K.getTag(), 2)) {
                Log.v(K.getTag(), "evicted: " + K.J(removeLast));
            }
        }
    }

    private void d(int i, Class<?> cls) {
        NavigableMap<Integer, Integer> v = v(cls);
        Integer num = (Integer) v.get(Integer.valueOf(i));
        if (num == null) {
            throw new NullPointerException("Tried to decrement empty size, size: " + i + ", this: " + this);
        }
        if (num.intValue() == 1) {
            v.remove(Integer.valueOf(i));
        } else {
            v.put(Integer.valueOf(i), Integer.valueOf(num.intValue() - 1));
        }
    }

    private NavigableMap<Integer, Integer> v(Class<?> cls) {
        NavigableMap<Integer, Integer> navigableMap = this.aBh.get(cls);
        if (navigableMap != null) {
            return navigableMap;
        }
        TreeMap treeMap = new TreeMap();
        this.aBh.put(cls, treeMap);
        return treeMap;
    }

    private <T> mh<T> K(T t) {
        return w(t.getClass());
    }

    private <T> mh<T> w(Class<T> cls) {
        mh<T> mhVar = (mh) this.aBi.get(cls);
        if (mhVar == null) {
            if (cls.equals(int[].class)) {
                mhVar = new IntegerArrayAdapter();
            } else if (cls.equals(byte[].class)) {
                mhVar = new ByteArrayAdapter();
            } else {
                throw new IllegalArgumentException("No array pool found for: " + cls.getSimpleName());
            }
            this.aBi.put(cls, mhVar);
        }
        return mhVar;
    }

    int yg() {
        int i = 0;
        for (Class<?> cls : this.aBh.keySet()) {
            for (Integer num : this.aBh.get(cls).keySet()) {
                i += num.intValue() * ((Integer) this.aBh.get(cls).get(num)).intValue() * w(cls).xY();
            }
        }
        return i;
    }

    /* compiled from: LruArrayPool.java */
    private static final class ArchTaskExecutor extends BaseKeyPool<a> {
        b() {
        }

        a f(int i, Class<?> cls) {
            a yd = yd();
            yd.e(i, cls);
            return yd;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.mk
        /* renamed from: yh, reason: merged with bridge method [inline-methods] */
        public a yc() {
            return new R(this);
        }
    }

    /* compiled from: LruArrayPool.java */
    private static final class R implements Poolable {
        private final b aBj;
        private Class<?> aBk;
        int size;

        a(b bVar) {
            this.aBj = bVar;
        }

        void e(int i, Class<?> cls) {
            this.size = i;
            this.aBk = cls;
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof R)) {
                return false;
            }
            a aVar = (a) obj;
            return this.size == aVar.size && this.aBk == aVar.aBk;
        }

        public String toString() {
            return "Key{size=" + this.size + "array=" + this.aBk + '}';
        }

        @Override // def.mt
        public void ya() {
            this.aBj.a(this);
        }

        public int hashCode() {
            return (this.size * 31) + (this.aBk != null ? this.aBk.hashCode() : 0);
        }
    }
}
