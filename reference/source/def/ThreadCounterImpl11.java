/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cgv
 * 原始类名 : ThreadCounterImpl11
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cgv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.Enumeration;
import java.util.Hashtable;
import java.util.Iterator;

/* compiled from: ThreadCounterImpl11.java */
/* loaded from: classes3.dex */
public class ThreadCounterImpl11 implements ThreadCounter {
    private static final int ebo = 20000;
    private static final int ebp = 100;
    private Thread ebl;
    private a ebm;
    private Hashtable ebk = new Hashtable();
    private int ebn = 0;

    @Override // def.cgu
    public void aXa() {
    }

    /* compiled from: ThreadCounterImpl11.java */
    static class R {
        protected int value = 0;

        a() {
        }
    }

    private synchronized a aXb() {
        if (Thread.currentThread() != this.ebl) {
            this.ebl = Thread.currentThread();
            this.ebm = (a) this.ebk.get(this.ebl);
            if (this.ebm == null) {
                this.ebm = new R();
                this.ebk.put(this.ebl, this.ebm);
            }
            this.ebn++;
            if (this.ebn > Math.max(100, 20000 / Math.max(1, this.ebk.size()))) {
                ArrayList arrayList = new ArrayList();
                Enumeration keys = this.ebk.keys();
                while (keys.hasMoreElements()) {
                    Thread thread = (Thread) keys.nextElement();
                    if (!thread.isAlive()) {
                        arrayList.add(thread);
                    }
                }
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    this.ebk.remove((Thread) it.next());
                }
                this.ebn = 0;
            }
        }
        return this.ebm;
    }

    @Override // def.cgu
    public void aWO() {
        aXb().value++;
    }

    @Override // def.cgu
    public void aWP() {
        a aXb = aXb();
        aXb.value--;
    }

    @Override // def.cgu
    public boolean aWZ() {
        return aXb().value != 0;
    }
}
