/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ckq
 * 原始类名 : BasicMarker
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ckq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Vector;

/* compiled from: BasicMarker.java */
/* loaded from: classes3.dex */
public class BasicMarker implements Marker {
    private static String CLOSE = " ]";
    private static String efD = "[ ";
    private static String efE = ", ";
    private static final long serialVersionUID = 1803952589649545191L;
    private final String name;
    private List<ckn> referenceList;

    ckq(String str) {
        if (str == null) {
            throw new IllegalArgumentException("A marker name cannot be null");
        }
        this.name = str;
    }

    @Override // def.ckn
    public String getName() {
        return this.name;
    }

    @Override // def.ckn
    public synchronized void add(ckn cknVar) {
        if (cknVar == null) {
            throw new IllegalArgumentException("A null value cannot be added to a Marker as reference.");
        }
        if (contains(cknVar)) {
            return;
        }
        if (cknVar.contains(this)) {
            return;
        }
        if (this.referenceList == null) {
            this.referenceList = new Vector();
        }
        this.referenceList.add(cknVar);
    }

    @Override // def.ckn
    public synchronized boolean hasReferences() {
        boolean z;
        if (this.referenceList != null) {
            z = this.referenceList.size() > 0;
        }
        return z;
    }

    @Override // def.ckn
    public boolean hasChildren() {
        return hasReferences();
    }

    @Override // def.ckn
    public synchronized Iterator<ckn> iterator() {
        if (this.referenceList != null) {
            return this.referenceList.iterator();
        }
        return Collections.emptyList().iterator();
    }

    @Override // def.ckn
    public synchronized boolean remove(ckn cknVar) {
        if (this.referenceList == null) {
            return false;
        }
        int size = this.referenceList.size();
        for (int i = 0; i < size; i++) {
            if (cknVar.equals(this.referenceList.get(i))) {
                this.referenceList.remove(i);
                return true;
            }
        }
        return false;
    }

    @Override // def.ckn
    public boolean contains(ckn cknVar) {
        if (cknVar == null) {
            throw new IllegalArgumentException("Other cannot be null");
        }
        if (equals(cknVar)) {
            return true;
        }
        if (!hasReferences()) {
            return false;
        }
        Iterator<ckn> it = this.referenceList.iterator();
        while (it.hasNext()) {
            if (it.next().contains(cknVar)) {
                return true;
            }
        }
        return false;
    }

    @Override // def.ckn
    public boolean contains(String str) {
        if (str == null) {
            throw new IllegalArgumentException("Other cannot be null");
        }
        if (this.name.equals(str)) {
            return true;
        }
        if (!hasReferences()) {
            return false;
        }
        Iterator<ckn> it = this.referenceList.iterator();
        while (it.hasNext()) {
            if (it.next().contains(str)) {
                return true;
            }
        }
        return false;
    }

    @Override // def.ckn
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && (obj instanceof Marker)) {
            return this.name.equals(((ckn) obj).getName());
        }
        return false;
    }

    @Override // def.ckn
    public int hashCode() {
        return this.name.hashCode();
    }

    public String toString() {
        if (!hasReferences()) {
            return getName();
        }
        Iterator<ckn> it = iterator();
        StringBuilder sb = new StringBuilder(getName());
        sb.append(' ');
        sb.append(efD);
        while (it.hasNext()) {
            sb.append(it.next().getName());
            if (it.hasNext()) {
                sb.append(efE);
            }
        }
        sb.append(CLOSE);
        return sb.toString();
    }
}
