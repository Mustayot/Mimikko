/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.kn
 * 原始类名 : Compat
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/kn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Array;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.Queue;

/* compiled from: Compat.java */
/* loaded from: classes3.dex */
public final class Compat {
    static final long arY = 2147483639;
    private static final String arZ = "Stream size exceeds max array size";

    public static <T> Queue<T> vp() {
        try {
            return new ArrayDeque();
        } catch (NoClassDefFoundError unused) {
            return new LinkedList();
        }
    }

    @SafeVarargs
    public static <E> E[] a(int i, E... eArr) {
        try {
            return (E[]) Arrays.copyOf(eArr, i);
        } catch (NoSuchMethodError unused) {
            return (E[]) d(eArr, i);
        }
    }

    public static <E> E[] d(E[] eArr, int i) {
        E[] eArr2 = (E[]) ((Object[]) Array.newInstance(eArr.getClass().getComponentType(), i));
        System.arraycopy(eArr, 0, eArr2, 0, Math.min(i, eArr.length));
        return eArr2;
    }

    static void R(long j) {
        if (j >= arY) {
            throw new IllegalArgumentException(arZ);
        }
    }
}
