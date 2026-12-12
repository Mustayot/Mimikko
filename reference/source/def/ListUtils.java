/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgz
 * 原始类名 : ListUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* compiled from: ListUtils.java */
/* loaded from: classes3.dex */
public class ListUtils {

    /* compiled from: ListUtils.java */
    public interface R<T> {
        boolean filter(Iterator it, T t);
    }

    public static <T> T a(@NonNull Iterable<T> iterable, @NonNull a<T> aVar) {
        Iterator<T> it = iterable.iterator();
        while (it.hasNext()) {
            T next = it.next();
            if (aVar.filter(it, next)) {
                return next;
            }
        }
        return null;
    }

    public static boolean d(@Nullable List<? extends Object> list, @Nullable List<? extends Object> list2) {
        if (list == null || list2 == null || list.size() != list2.size()) {
            return false;
        }
        int size = list.size();
        for (int i = 0; i < size; i++) {
            Object obj = list.get(i);
            Object obj2 = list2.get(i);
            if (obj != obj2 && (obj == null || !obj.equals(obj2))) {
                return false;
            }
        }
        return true;
    }

    public static boolean a(@Nullable Collection collection) {
        return collection == null || collection.isEmpty();
    }

    public static <T> int a(@NonNull Iterable<T> iterable, T t) {
        Iterator<T> it = iterable.iterator();
        int i = -1;
        while (it.hasNext()) {
            i++;
            if (bhe.equals(it.next(), t)) {
                return i;
            }
        }
        return -1;
    }
}
