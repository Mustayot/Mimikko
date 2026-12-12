/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.zj
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/zj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Trie;
import java.util.Iterator;
import java.util.List;
import java.util.TreeSet;

/* compiled from: Utils.java */
/* loaded from: classes.dex */
final class Utils {
    private zj() {
    }

    static cel K(List<zg> list) {
        TreeSet treeSet = new TreeSet();
        cel.a aUT = cel.aUT();
        if (list == null) {
            return null;
        }
        for (zg zgVar : list) {
            if (zgVar != null && zgVar.GY() != null) {
                treeSet.addAll(zgVar.GY());
            }
        }
        if (treeSet.size() <= 0) {
            return null;
        }
        Iterator it = treeSet.iterator();
        while (it.hasNext()) {
            aUT.pb((String) it.next());
        }
        return aUT.aUZ();
    }
}
