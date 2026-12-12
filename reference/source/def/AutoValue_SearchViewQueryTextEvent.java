/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ajv
 * 原始类名 : AutoValue_SearchViewQueryTextEvent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ajv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.widget.SearchView;

/* compiled from: AutoValue_SearchViewQueryTextEvent.java */
/* loaded from: classes3.dex */
final class AutoValue_SearchViewQueryTextEvent extends SearchViewQueryTextEvent {
    private final SearchView bpP;
    private final CharSequence bpQ;
    private final boolean bpR;

    ajv(SearchView searchView, CharSequence charSequence, boolean z) {
        if (searchView == null) {
            throw new NullPointerException("Null view");
        }
        this.bpP = searchView;
        if (charSequence == null) {
            throw new NullPointerException("Null queryText");
        }
        this.bpQ = charSequence;
        this.bpR = z;
    }

    @Override // def.alb
    @NonNull
    public SearchView Pi() {
        return this.bpP;
    }

    @Override // def.alb
    @NonNull
    public CharSequence Pj() {
        return this.bpQ;
    }

    @Override // def.alb
    public boolean Pk() {
        return this.bpR;
    }

    public String toString() {
        return "SearchViewQueryTextEvent{view=" + this.bpP + ", queryText=" + ((Object) this.bpQ) + ", isSubmitted=" + this.bpR + com.alipay.sdk.util.i.d;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof SearchViewQueryTextEvent)) {
            return false;
        }
        alb albVar = (alb) obj;
        return this.bpP.equals(albVar.Pi()) && this.bpQ.equals(albVar.Pj()) && this.bpR == albVar.Pk();
    }

    public int hashCode() {
        return ((((this.bpP.hashCode() ^ 1000003) * 1000003) ^ this.bpQ.hashCode()) * 1000003) ^ (this.bpR ? 1231 : 1237);
    }
}
