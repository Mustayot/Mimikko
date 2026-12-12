/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.za
 * 原始类名 : ForwardLongestSelector
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/za.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Engine;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import java.util.TreeSet;

/* compiled from: ForwardLongestSelector.java */
/* loaded from: classes.dex */
final class ForwardLongestSelector implements SegmentationSelector {
    static final yz.a aSR = new Engine.a();

    za() {
    }

    @Override // def.zi
    public List<ceg> e(Collection<ceg> collection) {
        if (collection == null) {
            return null;
        }
        ArrayList<ceg> arrayList = new ArrayList(collection);
        Collections.sort(arrayList, aSR);
        int i = -1;
        TreeSet treeSet = new TreeSet();
        for (ceg cegVar : arrayList) {
            if (cegVar.getStart() > i && cegVar.getEnd() > i) {
                i = cegVar.getEnd();
            } else {
                treeSet.add(cegVar);
            }
        }
        arrayList.removeAll(treeSet);
        return arrayList;
    }
}
