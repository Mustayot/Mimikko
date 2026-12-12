/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajx
 * 原始类名 : AutoValue_SeekBarStartChangeEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.widget.SeekBar;

/* compiled from: AutoValue_SeekBarStartChangeEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_SeekBarStartChangeEvent extends SeekBarStartChangeEvent {
    private final SeekBar bpS;

    ajx(SeekBar seekBar) {
        if (seekBar == null) {
            throw new NullPointerException("Null view");
        }
        this.bpS = seekBar;
    }

    @Override // def.alc
    @NonNull
    public SeekBar Pl() {
        return this.bpS;
    }

    public String toString() {
        return "SeekBarStartChangeEvent{view=" + this.bpS + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof SeekBarStartChangeEvent) {
            return this.bpS.equals(((alg) obj).Pl());
        }
        return false;
    }

    public int hashCode() {
        return this.bpS.hashCode() ^ 1000003;
    }
}
