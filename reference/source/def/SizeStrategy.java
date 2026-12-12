/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mw
 * 原始类名 : SizeStrategy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.Nullable;
import android.support.annotation.RequiresApi;
import android.support.annotation.VisibleForTesting;
import java.util.NavigableMap;

/* compiled from: SizeStrategy.java */
@RequiresApi(19)
/* loaded from: classes.dex */
final class SizeStrategy implements LruPoolStrategy {
    private static final int aBw = 8;
    private final b aBF = new ArchTaskExecutor();
    private final mo<a, Bitmap> aAV = new GroupedLinkedMap<>();
    private final NavigableMap<Integer, Integer> aBG = new PrettyPrintTreeMap();

    mw() {
    }

    @Override // def.ms
    public void n(Bitmap bitmap) {
        a cz = this.aBF.cz(rz.z(bitmap));
        this.aAV.a(cz, bitmap);
        Integer num = (Integer) this.aBG.get(Integer.valueOf(cz.size));
        this.aBG.put(Integer.valueOf(cz.size), Integer.valueOf(num != null ? 1 + num.intValue() : 1));
    }

    @Override // def.ms
    @Nullable
    public Bitmap b(int i, int i2, Bitmap.Config config) {
        int i3 = rz.i(i, i2, config);
        a cz = this.aBF.cz(i3);
        Integer ceilingKey = this.aBG.ceilingKey(Integer.valueOf(i3));
        if (ceilingKey != null && ceilingKey.intValue() != i3 && ceilingKey.intValue() <= i3 * 8) {
            this.aBF.a(cz);
            cz = this.aBF.cz(ceilingKey.intValue());
        }
        Bitmap b2 = this.aAV.b((mo<a, Bitmap>) cz);
        if (b2 != null) {
            b2.reconfigure(i, i2, config);
            d(ceilingKey);
        }
        return b2;
    }

    @Override // def.ms
    @Nullable
    public Bitmap xZ() {
        Bitmap removeLast = this.aAV.removeLast();
        if (removeLast != null) {
            d(Integer.valueOf(rz.z(removeLast)));
        }
        return removeLast;
    }

    private void d(Integer num) {
        Integer num2 = (Integer) this.aBG.get(num);
        if (num2.intValue() == 1) {
            this.aBG.remove(num);
        } else {
            this.aBG.put(num, Integer.valueOf(num2.intValue() - 1));
        }
    }

    @Override // def.ms
    public String o(Bitmap bitmap) {
        return q(bitmap);
    }

    @Override // def.ms
    public String c(int i, int i2, Bitmap.Config config) {
        return cy(rz.i(i, i2, config));
    }

    @Override // def.ms
    public int p(Bitmap bitmap) {
        return rz.z(bitmap);
    }

    public String toString() {
        return "SizeStrategy:\n  " + this.aAV + "\n  SortedSizes" + this.aBG;
    }

    private static String q(Bitmap bitmap) {
        return cy(rz.z(bitmap));
    }

    static String cy(int i) {
        return "[" + i + "]";
    }

    /* compiled from: SizeStrategy.java */
    @VisibleForTesting
    static class ArchTaskExecutor extends BaseKeyPool<a> {
        b() {
        }

        public a cz(int i) {
            a aVar = (a) super.yd();
            aVar.init(i);
            return aVar;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.mk
        /* renamed from: ym, reason: merged with bridge method [inline-methods] */
        public a yc() {
            return new R(this);
        }
    }

    /* compiled from: SizeStrategy.java */
    @VisibleForTesting
    static final class R implements Poolable {
        private final b aBH;
        int size;

        a(b bVar) {
            this.aBH = bVar;
        }

        public void init(int i) {
            this.size = i;
        }

        public boolean equals(Object obj) {
            return (obj instanceof R) && this.size == ((a) obj).size;
        }

        public int hashCode() {
            return this.size;
        }

        public String toString() {
            return mw.cy(this.size);
        }

        @Override // def.mt
        public void ya() {
            this.aBH.a(this);
        }
    }
}
