/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cmj
 * 原始类名 : SkinObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cmj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayList;

/* compiled from: SkinObservable.java */
/* loaded from: classes3.dex */
public class SkinObservable {
    private final ArrayList<cmk> ehJ = new ArrayList<>();

    public synchronized void a(cmk cmkVar) {
        if (cmkVar == null) {
            throw new NullPointerException();
        }
        if (!this.ehJ.contains(cmkVar)) {
            this.ehJ.add(cmkVar);
        }
    }

    public synchronized void b(cmk cmkVar) {
        this.ehJ.remove(cmkVar);
    }

    public void bcj() {
        eC(null);
    }

    public void eC(Object obj) {
        cmk[] cmkVarArr;
        synchronized (this) {
            cmkVarArr = (cmk[]) this.ehJ.toArray(new SkinObserver[this.ehJ.size()]);
        }
        for (int length = cmkVarArr.length - 1; length >= 0; length--) {
            cmkVarArr[length].a(this, obj);
        }
    }

    public synchronized void deleteObservers() {
        this.ehJ.clear();
    }

    public synchronized int countObservers() {
        return this.ehJ.size();
    }
}
