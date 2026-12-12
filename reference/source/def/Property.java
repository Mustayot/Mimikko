/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chy
 * 原始类名 : Property
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.WhereCondition;
import java.util.Collection;

/* compiled from: Property.java */
/* loaded from: classes3.dex */
public class Property {
    public final Class<?> dEX;
    public final int ecw;
    public final boolean ecx;
    public final String ecy;
    public final String name;

    public chy(int i, Class<?> cls, String str, boolean z, String str2) {
        this.ecw = i;
        this.dEX = cls;
        this.name = str;
        this.ecx = z;
        this.ecy = str2;
    }

    public cjb ee(Object obj) {
        return new WhereCondition.b(this, "=?", obj);
    }

    public cjb ef(Object obj) {
        return new WhereCondition.b(this, "<>?", obj);
    }

    public cjb px(String str) {
        return new WhereCondition.b(this, " LIKE ?", str);
    }

    public cjb p(Object obj, Object obj2) {
        return new WhereCondition.b(this, " BETWEEN ? AND ?", new Object[]{obj, obj2});
    }

    public cjb aq(Object... objArr) {
        StringBuilder sb = new StringBuilder(" IN (");
        cin.c(sb, objArr.length).append(')');
        return new WhereCondition.b(this, sb.toString(), objArr);
    }

    public cjb H(Collection<?> collection) {
        return aq(collection.toArray());
    }

    public cjb ar(Object... objArr) {
        StringBuilder sb = new StringBuilder(" NOT IN (");
        cin.c(sb, objArr.length).append(')');
        return new WhereCondition.b(this, sb.toString(), objArr);
    }

    public cjb I(Collection<?> collection) {
        return ar(collection.toArray());
    }

    public cjb eg(Object obj) {
        return new WhereCondition.b(this, ">?", obj);
    }

    public cjb eh(Object obj) {
        return new WhereCondition.b(this, "<?", obj);
    }

    public cjb ei(Object obj) {
        return new WhereCondition.b(this, ">=?", obj);
    }

    public cjb ej(Object obj) {
        return new WhereCondition.b(this, "<=?", obj);
    }

    public cjb aXI() {
        return new WhereCondition.b(this, " IS NULL");
    }

    public cjb aXJ() {
        return new WhereCondition.b(this, " IS NOT NULL");
    }
}
