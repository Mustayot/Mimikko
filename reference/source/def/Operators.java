/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.kp
 * 原始类名 : Operators
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/kp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.SpinedBuffer;
import def.PrimitiveIterator;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: Operators.java */
/* loaded from: classes3.dex */
public final class Operators {
    private kp() {
    }

    public static <T> List<T> c(Iterator<? extends T> it) {
        ArrayList arrayList = new ArrayList();
        while (it.hasNext()) {
            arrayList.add(it.next());
        }
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static <T, R> R[] a(Iterator<? extends T> it, ja<R[]> jaVar) {
        List c = c(it);
        int size = c.size();
        kn.R(size);
        Object[] array = c.toArray(kn.a(size, new Object[0]));
        R[] apply = jaVar.apply(size);
        System.arraycopy(array, 0, apply, 0, size);
        return apply;
    }

    public static int[] b(kx.b bVar) {
        kr.b bVar2 = new SpinedBuffer.b();
        while (bVar.hasNext()) {
            bVar2.accept(bVar.nextInt());
        }
        return bVar2.vt();
    }

    public static long[] b(kx.c cVar) {
        kr.c cVar2 = new SpinedBuffer.c();
        while (cVar.hasNext()) {
            cVar2.accept(cVar.nextLong());
        }
        return cVar2.vt();
    }

    public static double[] b(kx.a aVar) {
        kr.a aVar2 = new SpinedBuffer.a();
        while (aVar.hasNext()) {
            aVar2.accept(aVar.nextDouble());
        }
        return aVar2.vt();
    }
}
