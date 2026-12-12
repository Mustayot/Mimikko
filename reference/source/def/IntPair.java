/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hr
 * 原始类名 : IntPair
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: IntPair.java */
/* loaded from: classes3.dex */
public final class IntPair<T> {
    private final int aqr;
    private final T second;

    public hr(int i, T t) {
        this.aqr = i;
        this.second = t;
    }

    public int getFirst() {
        return this.aqr;
    }

    public T getSecond() {
        return this.second;
    }

    public int hashCode() {
        return ((679 + this.aqr) * 97) + (this.second != null ? this.second.hashCode() : 0);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        hr hrVar = (hr) obj;
        if (this.aqr != hrVar.aqr) {
            return false;
        }
        if (this.second != hrVar.second) {
            return this.second != null && this.second.equals(hrVar.second);
        }
        return true;
    }

    public String toString() {
        return "IntPair[" + this.aqr + ", " + this.second + ']';
    }
}
