/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amc
 * 原始类名 : Pair
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Pair.java */
/* loaded from: classes3.dex */
public final class Pair<A, B> {
    private final A bud;
    private final B bue;

    private amc(A a, B b) {
        this.bud = a;
        this.bue = b;
    }

    public static <A, B> amc<A, B> i(A a, B b) {
        return new Pair<>(a, b);
    }

    public A getFirst() {
        return this.bud;
    }

    public B getSecond() {
        return this.bue;
    }

    public int hashCode() {
        return (((this.bud == null ? 0 : this.bud.hashCode()) + 31) * 31) + (this.bue != null ? this.bue.hashCode() : 0);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        amc amcVar = (amc) obj;
        if (this.bud == null) {
            if (amcVar.bud != null) {
                return false;
            }
        } else if (!this.bud.equals(amcVar.bud)) {
            return false;
        }
        if (this.bue == null) {
            if (amcVar.bue != null) {
                return false;
            }
        } else if (!this.bue.equals(amcVar.bue)) {
            return false;
        }
        return true;
    }

    public String toString() {
        return "first = " + this.bud + " , second = " + this.bue;
    }
}
