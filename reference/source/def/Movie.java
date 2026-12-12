/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abb
 * 原始类名 : Movie
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: Movie.java */
/* loaded from: classes3.dex */
public class Movie {
    ahe aLu;
    List<abf> baL;

    public abb() {
        this.aLu = ahe.boY;
        this.baL = new LinkedList();
    }

    public abb(List<abf> list) {
        this.aLu = ahe.boY;
        this.baL = new LinkedList();
        this.baL = list;
    }

    public List<abf> JX() {
        return this.baL;
    }

    public void O(List<abf> list) {
        this.baL = list;
    }

    public void a(abf abfVar) {
        if (bh(abfVar.Ka().DK()) != null) {
            abfVar.Ka().av(CL());
        }
        this.baL.add(abfVar);
    }

    public String toString() {
        String str = "Movie{ ";
        for (abf abfVar : this.baL) {
            str = String.valueOf(str) + "track_" + abfVar.Ka().DK() + " (" + abfVar.getHandler() + ") ";
        }
        return String.valueOf(str) + '}';
    }

    public long CL() {
        long j = 0;
        for (abf abfVar : this.baL) {
            if (j < abfVar.Ka().DK()) {
                j = abfVar.Ka().DK();
            }
        }
        return j + 1;
    }

    public abf bh(long j) {
        for (abf abfVar : this.baL) {
            if (abfVar.Ka().DK() == j) {
                return abfVar;
            }
        }
        return null;
    }

    public long CE() {
        long CE = JX().iterator().next().Ka().CE();
        Iterator<abf> it = JX().iterator();
        while (it.hasNext()) {
            CE = o(it.next().Ka().CE(), CE);
        }
        return CE;
    }

    public ahe CK() {
        return this.aLu;
    }

    public void a(ahe aheVar) {
        this.aLu = aheVar;
    }

    public static long o(long j, long j2) {
        return j2 == 0 ? j : o(j2, j % j2);
    }
}
