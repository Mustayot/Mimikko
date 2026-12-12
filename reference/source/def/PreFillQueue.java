/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.no
 * 原始类名 : PreFillQueue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/no.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: PreFillQueue.java */
/* loaded from: classes.dex */
final class PreFillQueue {
    private final Map<np, Integer> aDb;
    private final List<np> aDc;
    private int aDd;
    private int aDe;

    public no(Map<np, Integer> map) {
        this.aDb = map;
        this.aDc = new ArrayList(map.keySet());
        Iterator<Integer> it = map.values().iterator();
        while (it.hasNext()) {
            this.aDd += it.next().intValue();
        }
    }

    public np yK() {
        np npVar = this.aDc.get(this.aDe);
        Integer num = this.aDb.get(npVar);
        if (num.intValue() == 1) {
            this.aDb.remove(npVar);
            this.aDc.remove(this.aDe);
        } else {
            this.aDb.put(npVar, Integer.valueOf(num.intValue() - 1));
        }
        this.aDd--;
        this.aDe = this.aDc.isEmpty() ? 0 : (this.aDe + 1) % this.aDc.size();
        return npVar;
    }

    public int getSize() {
        return this.aDd;
    }

    public boolean isEmpty() {
        return this.aDd == 0;
    }
}
