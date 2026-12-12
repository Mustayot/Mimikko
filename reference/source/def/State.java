/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cej
 * 原始类名 : State
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cej.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/* compiled from: State.java */
/* loaded from: classes3.dex */
public class State {
    private final int aOA;
    private final cej dZo;
    private Map<Character, cej> dZp;
    private cej dZq;
    private Set<String> dZr;

    public cej() {
        this(0);
    }

    public cej(int i) {
        this.dZp = new HashMap();
        this.dZq = null;
        this.dZr = null;
        this.aOA = i;
        this.dZo = i == 0 ? this : null;
    }

    private cej a(Character ch, boolean z) {
        cej cejVar = this.dZp.get(ch);
        return (z || cejVar != null || this.dZo == null) ? cejVar : this.dZo;
    }

    public cej b(Character ch) {
        return a(ch, false);
    }

    public cej c(Character ch) {
        return a(ch, true);
    }

    public cej d(Character ch) {
        cej c = c(ch);
        if (c != null) {
            return c;
        }
        cej cejVar = new State(this.aOA + 1);
        this.dZp.put(ch, cejVar);
        return cejVar;
    }

    public int getDepth() {
        return this.aOA;
    }

    public void oY(String str) {
        if (this.dZr == null) {
            this.dZr = new TreeSet();
        }
        this.dZr.add(str);
    }

    public void G(Collection<String> collection) {
        Iterator<String> it = collection.iterator();
        while (it.hasNext()) {
            oY(it.next());
        }
    }

    public Collection<String> aUO() {
        return this.dZr == null ? Collections.emptyList() : this.dZr;
    }

    public cej aUP() {
        return this.dZq;
    }

    public void a(cej cejVar) {
        this.dZq = cejVar;
    }

    public Collection<cej> aUQ() {
        return this.dZp.values();
    }

    public Collection<Character> aUR() {
        return this.dZp.keySet();
    }
}
