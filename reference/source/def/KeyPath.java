/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.be
 * 原始类名 : KeyPath
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/be.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* compiled from: KeyPath.java */
/* loaded from: classes3.dex */
public class KeyPath {
    private final List<String> iy;

    @Nullable
    private bf iz;

    public be(String... strArr) {
        this.iy = Arrays.asList(strArr);
    }

    private be(be beVar) {
        this.iy = new ArrayList(beVar.iy);
        this.iz = beVar.iz;
    }

    @CheckResult
    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public be B(String str) {
        be beVar = new KeyPath(this);
        beVar.iy.add(str);
        return beVar;
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public be a(bf bfVar) {
        be beVar = new KeyPath(this);
        beVar.iz = bfVar;
        return beVar;
    }

    @Nullable
    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public bf cx() {
        return this.iz;
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public boolean e(String str, int i) {
        if (C(str)) {
            return true;
        }
        if (i >= this.iy.size()) {
            return false;
        }
        return this.iy.get(i).equals(str) || this.iy.get(i).equals("**") || this.iy.get(i).equals(ckn.ANY_MARKER);
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public int f(String str, int i) {
        if (C(str)) {
            return 0;
        }
        if (this.iy.get(i).equals("**")) {
            return (i != this.iy.size() - 1 && this.iy.get(i + 1).equals(str)) ? 2 : 0;
        }
        return 1;
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public boolean g(String str, int i) {
        if (i >= this.iy.size()) {
            return false;
        }
        boolean z = i == this.iy.size() - 1;
        String str2 = this.iy.get(i);
        if (!str2.equals("**")) {
            return (z || (i == this.iy.size() + (-2) && cy())) && (str2.equals(str) || str2.equals(ckn.ANY_MARKER));
        }
        if (!z && this.iy.get(i + 1).equals(str)) {
            return i == this.iy.size() + (-2) || (i == this.iy.size() + (-3) && cy());
        }
        if (z) {
            return true;
        }
        int i2 = i + 1;
        if (i2 < this.iy.size() - 1) {
            return false;
        }
        return this.iy.get(i2).equals(str);
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public boolean h(String str, int i) {
        return str.equals("__container") || i < this.iy.size() - 1 || this.iy.get(i).equals("**");
    }

    private boolean C(String str) {
        return str.equals("__container");
    }

    private boolean cy() {
        return this.iy.get(this.iy.size() - 1).equals("**");
    }

    public String cz() {
        return this.iy.toString();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("KeyPath{keys=");
        sb.append(this.iy);
        sb.append(",resolved=");
        sb.append(this.iz != null);
        sb.append('}');
        return sb.toString();
    }
}
