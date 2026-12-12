/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahr
 * 原始类名 : AutoValue_ViewLayoutChangeEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.view.View;

/* compiled from: AutoValue_ViewLayoutChangeEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_ViewLayoutChangeEvent extends ViewLayoutChangeEvent {
    private final int bottom;
    private final int bpn;
    private final int bpo;
    private final int bpp;
    private final int bpq;
    private final int left;
    private final int right;
    private final int top;
    private final View view;

    ahr(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (view == null) {
            throw new NullPointerException("Null view");
        }
        this.view = view;
        this.left = i;
        this.top = i2;
        this.right = i3;
        this.bottom = i4;
        this.bpn = i5;
        this.bpo = i6;
        this.bpp = i7;
        this.bpq = i8;
    }

    @Override // def.aip
    @NonNull
    public View OD() {
        return this.view;
    }

    @Override // def.aip
    public int OG() {
        return this.left;
    }

    @Override // def.aip
    public int OH() {
        return this.top;
    }

    @Override // def.aip
    public int OI() {
        return this.right;
    }

    @Override // def.aip
    public int OJ() {
        return this.bottom;
    }

    @Override // def.aip
    public int OK() {
        return this.bpn;
    }

    @Override // def.aip
    public int OL() {
        return this.bpo;
    }

    @Override // def.aip
    public int OM() {
        return this.bpp;
    }

    @Override // def.aip
    public int ON() {
        return this.bpq;
    }

    public String toString() {
        return "ViewLayoutChangeEvent{view=" + this.view + ", left=" + this.left + ", top=" + this.top + ", right=" + this.right + ", bottom=" + this.bottom + ", oldLeft=" + this.bpn + ", oldTop=" + this.bpo + ", oldRight=" + this.bpp + ", oldBottom=" + this.bpq + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof ViewLayoutChangeEvent)) {
            return false;
        }
        aip aipVar = (aip) obj;
        return this.view.equals(aipVar.OD()) && this.left == aipVar.OG() && this.top == aipVar.OH() && this.right == aipVar.OI() && this.bottom == aipVar.OJ() && this.bpn == aipVar.OK() && this.bpo == aipVar.OL() && this.bpp == aipVar.OM() && this.bpq == aipVar.ON();
    }

    public int hashCode() {
        return ((((((((((((((((this.view.hashCode() ^ 1000003) * 1000003) ^ this.left) * 1000003) ^ this.top) * 1000003) ^ this.right) * 1000003) ^ this.bottom) * 1000003) ^ this.bpn) * 1000003) ^ this.bpo) * 1000003) ^ this.bpp) * 1000003) ^ this.bpq;
    }
}
