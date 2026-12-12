/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajw
 * 原始类名 : AutoValue_SeekBarProgressChangeEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.widget.SeekBar;

/* compiled from: AutoValue_SeekBarProgressChangeEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_SeekBarProgressChangeEvent extends SeekBarProgressChangeEvent {
    private final boolean bpO;
    private final SeekBar bpS;
    private final int progress;

    ajw(SeekBar seekBar, int i, boolean z) {
        if (seekBar == null) {
            throw new NullPointerException("Null view");
        }
        this.bpS = seekBar;
        this.progress = i;
        this.bpO = z;
    }

    @Override // def.alc
    @NonNull
    public SeekBar Pl() {
        return this.bpS;
    }

    @Override // def.alf
    public int Pm() {
        return this.progress;
    }

    @Override // def.alf
    public boolean Ph() {
        return this.bpO;
    }

    public String toString() {
        return "SeekBarProgressChangeEvent{view=" + this.bpS + ", progress=" + this.progress + ", fromUser=" + this.bpO + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof SeekBarProgressChangeEvent)) {
            return false;
        }
        alf alfVar = (alf) obj;
        return this.bpS.equals(alfVar.Pl()) && this.progress == alfVar.Pm() && this.bpO == alfVar.Ph();
    }

    public int hashCode() {
        return ((((this.bpS.hashCode() ^ 1000003) * 1000003) ^ this.progress) * 1000003) ^ (this.bpO ? 1231 : 1237);
    }
}
