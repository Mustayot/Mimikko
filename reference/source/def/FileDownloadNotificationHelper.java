/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aou
 * 原始类名 : FileDownloadNotificationHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aou.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.SparseArray;
import def.BaseNotificationItem;

/* compiled from: FileDownloadNotificationHelper.java */
/* loaded from: classes3.dex */
public class FileDownloadNotificationHelper<T extends BaseNotificationItem> {
    private final SparseArray<T> bAz = new SparseArray<>();

    public T iL(int i) {
        return this.bAz.get(i);
    }

    public boolean contains(int i) {
        return iL(i) != null;
    }

    public T iM(int i) {
        T iL = iL(i);
        if (iL == null) {
            return null;
        }
        this.bAz.remove(i);
        return iL;
    }

    public void a(T t) {
        this.bAz.remove(t.getId());
        this.bAz.put(t.getId(), t);
    }

    public void n(int i, int i2, int i3) {
        T iL = iL(i);
        if (iL == null) {
            return;
        }
        iL.iJ(3);
        iL.update(i2, i3);
    }

    public void bf(int i, int i2) {
        T iL = iL(i);
        if (iL == null) {
            return;
        }
        iL.iJ(i2);
        iL.show(false);
    }

    public void cancel(int i) {
        T iM = iM(i);
        if (iM == null) {
            return;
        }
        iM.cancel();
    }

    public void clear() {
        SparseArray<T> clone = this.bAz.clone();
        this.bAz.clear();
        for (int i = 0; i < clone.size(); i++) {
            clone.get(clone.keyAt(i)).cancel();
        }
    }
}
