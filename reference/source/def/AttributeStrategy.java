/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mj
 * 原始类名 : AttributeStrategy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.VisibleForTesting;

/* compiled from: AttributeStrategy.java */
/* loaded from: classes.dex */
class AttributeStrategy implements LruPoolStrategy {
    private final b aAU = new ArchTaskExecutor();
    private final mo<a, Bitmap> aAV = new GroupedLinkedMap<>();

    mj() {
    }

    @Override // def.ms
    public void n(Bitmap bitmap) {
        this.aAV.a(this.aAU.f(bitmap.getWidth(), bitmap.getHeight(), bitmap.getConfig()), bitmap);
    }

    @Override // def.ms
    public Bitmap b(int i, int i2, Bitmap.Config config) {
        return this.aAV.b((mo<a, Bitmap>) this.aAU.f(i, i2, config));
    }

    @Override // def.ms
    public Bitmap xZ() {
        return this.aAV.removeLast();
    }

    @Override // def.ms
    public String o(Bitmap bitmap) {
        return q(bitmap);
    }

    @Override // def.ms
    public String c(int i, int i2, Bitmap.Config config) {
        return d(i, i2, config);
    }

    @Override // def.ms
    public int p(Bitmap bitmap) {
        return rz.z(bitmap);
    }

    public String toString() {
        return "AttributeStrategy:\n  " + this.aAV;
    }

    private static String q(Bitmap bitmap) {
        return d(bitmap.getWidth(), bitmap.getHeight(), bitmap.getConfig());
    }

    static String d(int i, int i2, Bitmap.Config config) {
        return "[" + i + "x" + i2 + "], " + config;
    }

    /* compiled from: AttributeStrategy.java */
    @VisibleForTesting
    static class ArchTaskExecutor extends BaseKeyPool<a> {
        b() {
        }

        a f(int i, int i2, Bitmap.Config config) {
            a yd = yd();
            yd.e(i, i2, config);
            return yd;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.mk
        /* renamed from: yb, reason: merged with bridge method [inline-methods] */
        public a yc() {
            return new R(this);
        }
    }

    /* compiled from: AttributeStrategy.java */
    @VisibleForTesting
    static class R implements Poolable {
        private final b aAW;
        private Bitmap.Config aAX;
        private int height;
        private int width;

        public a(b bVar) {
            this.aAW = bVar;
        }

        public void e(int i, int i2, Bitmap.Config config) {
            this.width = i;
            this.height = i2;
            this.aAX = config;
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof R)) {
                return false;
            }
            a aVar = (a) obj;
            return this.width == aVar.width && this.height == aVar.height && this.aAX == aVar.aAX;
        }

        public int hashCode() {
            return (((this.width * 31) + this.height) * 31) + (this.aAX != null ? this.aAX.hashCode() : 0);
        }

        public String toString() {
            return mj.d(this.width, this.height, this.aAX);
        }

        @Override // def.mt
        public void ya() {
            this.aAW.a(this);
        }
    }
}
