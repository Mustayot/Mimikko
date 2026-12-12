/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.np
 * 原始类名 : PreFillType
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/np.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;

/* compiled from: PreFillType.java */
/* loaded from: classes.dex */
public final class PreFillType {

    @VisibleForTesting
    static final Bitmap.Config aBl = Bitmap.Config.RGB_565;
    private final Bitmap.Config aAX;
    private final int height;
    private final int weight;
    private final int width;

    np(int i, int i2, Bitmap.Config config, int i3) {
        this.aAX = (Bitmap.Config) rx.checkNotNull(config, "Config must not be null");
        this.width = i;
        this.height = i2;
        this.weight = i3;
    }

    int getWidth() {
        return this.width;
    }

    int getHeight() {
        return this.height;
    }

    Bitmap.Config getConfig() {
        return this.aAX;
    }

    int getWeight() {
        return this.weight;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof PreFillType)) {
            return false;
        }
        np npVar = (np) obj;
        return this.height == npVar.height && this.width == npVar.width && this.weight == npVar.weight && this.aAX == npVar.aAX;
    }

    public int hashCode() {
        return (((((this.width * 31) + this.height) * 31) + this.aAX.hashCode()) * 31) + this.weight;
    }

    public String toString() {
        return "PreFillSize{width=" + this.width + ", height=" + this.height + ", config=" + this.aAX + ", weight=" + this.weight + '}';
    }

    /* compiled from: PreFillType.java */
    public static class R {
        private Bitmap.Config aAX;
        private final int height;
        private int weight;
        private final int width;

        public a(int i) {
            this(i, i);
        }

        public a(int i, int i2) {
            this.weight = 1;
            if (i <= 0) {
                throw new IllegalArgumentException("Width must be > 0");
            }
            if (i2 <= 0) {
                throw new IllegalArgumentException("Height must be > 0");
            }
            this.width = i;
            this.height = i2;
        }

        public a e(@Nullable Bitmap.Config config) {
            this.aAX = config;
            return this;
        }

        Bitmap.Config getConfig() {
            return this.aAX;
        }

        public a cC(int i) {
            if (i <= 0) {
                throw new IllegalArgumentException("Weight must be > 0");
            }
            this.weight = i;
            return this;
        }

        np yL() {
            return new PreFillType(this.width, this.height, this.aAX, this.weight);
        }
    }
}
