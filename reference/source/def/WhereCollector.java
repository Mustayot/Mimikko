/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cja
 * 原始类名 : WhereCollector
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cja.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.WhereCondition;
import java.util.ArrayList;
import java.util.List;
import java.util.ListIterator;

/* compiled from: WhereCollector.java */
/* loaded from: classes3.dex */
class WhereCollector<T> {
    private final chq<T, ?> ecv;
    private final String edS;
    private final List<cjb> eeh = new ArrayList();

    cja(chq<T, ?> chqVar, String str) {
        this.ecv = chqVar;
        this.edS = str;
    }

    void c(cjb cjbVar, cjb... cjbVarArr) {
        a(cjbVar);
        this.eeh.add(cjbVar);
        for (cjb cjbVar2 : cjbVarArr) {
            a(cjbVar2);
            this.eeh.add(cjbVar2);
        }
    }

    cjb a(String str, cjb cjbVar, cjb cjbVar2, cjb... cjbVarArr) {
        StringBuilder sb = new StringBuilder("(");
        ArrayList arrayList = new ArrayList();
        a(sb, arrayList, cjbVar);
        sb.append(str);
        a(sb, arrayList, cjbVar2);
        for (cjb cjbVar3 : cjbVarArr) {
            sb.append(str);
            a(sb, arrayList, cjbVar3);
        }
        sb.append(')');
        return new WhereCondition.c(sb.toString(), arrayList.toArray());
    }

    void a(StringBuilder sb, List<Object> list, cjb cjbVar) {
        a(cjbVar);
        cjbVar.f(sb, this.edS);
        cjbVar.cm(list);
    }

    void a(cjb cjbVar) {
        if (cjbVar instanceof WhereCondition.b) {
            a(((cjb.b) cjbVar).eej);
        }
    }

    void a(chy chyVar) {
        if (this.ecv != null) {
            chy[] aXp = this.ecv.aXp();
            int length = aXp.length;
            boolean z = false;
            int i = 0;
            while (true) {
                if (i >= length) {
                    break;
                }
                if (chyVar == aXp[i]) {
                    z = true;
                    break;
                }
                i++;
            }
            if (z) {
                return;
            }
            throw new DaoException("Property '" + chyVar.name + "' is not part of " + this.ecv);
        }
    }

    void a(StringBuilder sb, String str, List<Object> list) {
        ListIterator<cjb> listIterator = this.eeh.listIterator();
        while (listIterator.hasNext()) {
            if (listIterator.hasPrevious()) {
                sb.append(" AND ");
            }
            cjb next = listIterator.next();
            next.f(sb, str);
            next.cm(list);
        }
    }

    boolean isEmpty() {
        return this.eeh.isEmpty();
    }
}
