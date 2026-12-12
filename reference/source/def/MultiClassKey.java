/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rw
 * 原始类名 : MultiClassKey
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: MultiClassKey.java */
/* loaded from: classes.dex */
public class MultiClassKey {
    private Class<?> aJN;
    private Class<?> aJO;
    private Class<?> aJP;

    public rw() {
    }

    public rw(@NonNull Class<?> cls, @NonNull Class<?> cls2) {
        j(cls, cls2);
    }

    public rw(@NonNull Class<?> cls, @NonNull Class<?> cls2, @Nullable Class<?> cls3) {
        f(cls, cls2, cls3);
    }

    public void j(@NonNull Class<?> cls, @NonNull Class<?> cls2) {
        f(cls, cls2, null);
    }

    public void f(@NonNull Class<?> cls, @NonNull Class<?> cls2, @Nullable Class<?> cls3) {
        this.aJN = cls;
        this.aJO = cls2;
        this.aJP = cls3;
    }

    public String toString() {
        return "MultiClassKey{first=" + this.aJN + ", second=" + this.aJO + '}';
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        rw rwVar = (rw) obj;
        return this.aJN.equals(rwVar.aJN) && this.aJO.equals(rwVar.aJO) && rz.f(this.aJP, rwVar.aJP);
    }

    public int hashCode() {
        return (((this.aJN.hashCode() * 31) + this.aJO.hashCode()) * 31) + (this.aJP != null ? this.aJP.hashCode() : 0);
    }
}
