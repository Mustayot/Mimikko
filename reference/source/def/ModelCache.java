/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.oc
 * 原始类名 : ModelCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/oc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import java.util.Queue;

/* compiled from: ModelCache.java */
/* loaded from: classes.dex */
public class ModelCache<A, B> {
    private static final int aBd = 250;
    private final ru<a<A>, B> aDL;

    public oc() {
        this(250L);
    }

    public oc(long j) {
        this.aDL = new LruCache<a<A>, B>(j) { // from class: def.oc.1
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // def.ru
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void e(@NonNull a<A> aVar, @Nullable B b) {
                aVar.release();
            }
        };
    }

    @Nullable
    public B c(A a2, int i, int i2) {
        a<A> d = a.d(a2, i, i2);
        B b = this.aDL.get(d);
        d.release();
        return b;
    }

    public void a(A a2, int i, int i2, B b) {
        this.aDL.put(a.d(a2, i, i2), b);
    }

    public void clear() {
        this.aDL.vL();
    }

    /* compiled from: ModelCache.java */
    @VisibleForTesting
    static final class R<A> {
        private static final Queue<a<?>> aDN = rz.dd(0);
        private A avr;
        private int height;
        private int width;

        static <A> a<A> d(A a, int i, int i2) {
            a<A> aVar;
            synchronized (aDN) {
                aVar = (a) aDN.poll();
            }
            if (aVar == null) {
                aVar = new R<>();
            }
            aVar.e(a, i, i2);
            return aVar;
        }

        private a() {
        }

        private void e(A a, int i, int i2) {
            this.avr = a;
            this.width = i;
            this.height = i2;
        }

        public void release() {
            synchronized (aDN) {
                aDN.offer(this);
            }
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof R)) {
                return false;
            }
            a aVar = (a) obj;
            return this.width == aVar.width && this.height == aVar.height && this.avr.equals(aVar.avr);
        }

        public int hashCode() {
            return (((this.height * 31) + this.width) * 31) + this.avr.hashCode();
        }
    }
}
