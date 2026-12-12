/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ciq
 * 原始类名 : AbstractQueryData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ciq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.AbstractQuery;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* compiled from: AbstractQueryData.java */
/* loaded from: classes3.dex */
abstract class AbstractQueryData<T, Q extends AbstractQuery<T>> {
    final chq<T, ?> ecv;
    final String[] edH;
    final Map<Long, WeakReference<Q>> edI = new HashMap();
    final String sql;

    protected abstract Q aYE();

    ciq(chq<T, ?> chqVar, String str, String[] strArr) {
        this.ecv = chqVar;
        this.sql = str;
        this.edH = strArr;
    }

    Q a(Q q) {
        if (Thread.currentThread() == q.edG) {
            System.arraycopy(this.edH, 0, q.edF, 0, this.edH.length);
            return q;
        }
        return aYD();
    }

    Q aYD() {
        Q q;
        long id = Thread.currentThread().getId();
        synchronized (this.edI) {
            WeakReference<Q> weakReference = this.edI.get(Long.valueOf(id));
            q = weakReference != null ? weakReference.get() : null;
            if (q == null) {
                gc();
                q = aYE();
                this.edI.put(Long.valueOf(id), new WeakReference<>(q));
            } else {
                System.arraycopy(this.edH, 0, q.edF, 0, this.edH.length);
            }
        }
        return q;
    }

    void gc() {
        synchronized (this.edI) {
            Iterator<Map.Entry<Long, WeakReference<Q>>> it = this.edI.entrySet().iterator();
            while (it.hasNext()) {
                if (it.next().getValue().get() == null) {
                    it.remove();
                }
            }
        }
    }
}
