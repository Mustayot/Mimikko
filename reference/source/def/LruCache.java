/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ru
 * 原始类名 : LruCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ru.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/* compiled from: LruCache.java */
/* loaded from: classes.dex */
public class LruCache<T, Y> {
    private final long aBo;
    private long aBq;
    private final Map<T, Y> aJK = new LinkedHashMap(100, 0.75f, true);
    private long maxSize;

    protected int L(@Nullable Y y) {
        return 1;
    }

    protected void e(@NonNull T t, @Nullable Y y) {
    }

    public ru(long j) {
        this.aBo = j;
        this.maxSize = j;
    }

    public synchronized void ac(float f) {
        if (f < 0.0f) {
            throw new IllegalArgumentException("Multiplier must be >= 0");
        }
        this.maxSize = Math.round(this.aBo * f);
        yf();
    }

    protected synchronized int getCount() {
        return this.aJK.size();
    }

    public synchronized long getMaxSize() {
        return this.maxSize;
    }

    public synchronized long yt() {
        return this.aBq;
    }

    public synchronized boolean contains(@NonNull T t) {
        return this.aJK.containsKey(t);
    }

    @Nullable
    public synchronized Y get(@NonNull T t) {
        return this.aJK.get(t);
    }

    @Nullable
    public synchronized Y put(@NonNull T t, @Nullable Y y) {
        long L = L(y);
        if (L >= this.maxSize) {
            e(t, y);
            return null;
        }
        if (y != null) {
            this.aBq += L;
        }
        Y put = this.aJK.put(t, y);
        if (put != null) {
            this.aBq -= L(put);
            if (!put.equals(y)) {
                e(t, put);
            }
        }
        yf();
        return put;
    }

    @Nullable
    public synchronized Y remove(@NonNull T t) {
        Y remove;
        remove = this.aJK.remove(t);
        if (remove != null) {
            this.aBq -= L(remove);
        }
        return remove;
    }

    public void vL() {
        X(0L);
    }

    protected synchronized void X(long j) {
        while (this.aBq > j) {
            Iterator<Map.Entry<T, Y>> it = this.aJK.entrySet().iterator();
            Map.Entry<T, Y> next = it.next();
            Y value = next.getValue();
            this.aBq -= L(value);
            T key = next.getKey();
            it.remove();
            e(key, value);
        }
    }

    private void yf() {
        X(this.maxSize);
    }
}
