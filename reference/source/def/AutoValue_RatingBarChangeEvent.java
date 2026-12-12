/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aju
 * 原始类名 : AutoValue_RatingBarChangeEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aju.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.widget.RatingBar;

/* compiled from: AutoValue_RatingBarChangeEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_RatingBarChangeEvent extends RatingBarChangeEvent {
    private final float TR;
    private final RatingBar bpN;
    private final boolean bpO;

    aju(RatingBar ratingBar, float f, boolean z) {
        if (ratingBar == null) {
            throw new NullPointerException("Null view");
        }
        this.bpN = ratingBar;
        this.TR = f;
        this.bpO = z;
    }

    @Override // def.akh
    @NonNull
    public RatingBar Pf() {
        return this.bpN;
    }

    @Override // def.akh
    public float Pg() {
        return this.TR;
    }

    @Override // def.akh
    public boolean Ph() {
        return this.bpO;
    }

    public String toString() {
        return "RatingBarChangeEvent{view=" + this.bpN + ", rating=" + this.TR + ", fromUser=" + this.bpO + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof RatingBarChangeEvent)) {
            return false;
        }
        akh akhVar = (akh) obj;
        return this.bpN.equals(akhVar.Pf()) && Float.floatToIntBits(this.TR) == Float.floatToIntBits(akhVar.Pg()) && this.bpO == akhVar.Ph();
    }

    public int hashCode() {
        return ((((this.bpN.hashCode() ^ 1000003) * 1000003) ^ Float.floatToIntBits(this.TR)) * 1000003) ^ (this.bpO ? 1231 : 1237);
    }
}
