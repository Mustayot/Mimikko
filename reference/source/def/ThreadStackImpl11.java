/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cha
 * 原始类名 : ThreadStackImpl11
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cha.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Enumeration;
import java.util.Hashtable;
import java.util.Stack;

/* compiled from: ThreadStackImpl11.java */
/* loaded from: classes3.dex */
public class ThreadStackImpl11 implements ThreadStack {
    private static final int ebo = 20000;
    private static final int ebp = 100;
    private Thread ebl;
    private Stack ebr;
    private Hashtable ebq = new Hashtable();
    private int ebn = 0;

    @Override // def.cgw
    public void aXc() {
    }

    @Override // def.cgw
    public synchronized Stack aWU() {
        if (Thread.currentThread() != this.ebl) {
            this.ebl = Thread.currentThread();
            this.ebr = (Stack) this.ebq.get(this.ebl);
            if (this.ebr == null) {
                this.ebr = new Stack();
                this.ebq.put(this.ebl, this.ebr);
            }
            this.ebn++;
            if (this.ebn > Math.max(100, 20000 / Math.max(1, this.ebq.size()))) {
                Stack stack = new Stack();
                Enumeration keys = this.ebq.keys();
                while (keys.hasMoreElements()) {
                    Thread thread = (Thread) keys.nextElement();
                    if (!thread.isAlive()) {
                        stack.push(thread);
                    }
                }
                Enumeration elements = stack.elements();
                while (elements.hasMoreElements()) {
                    this.ebq.remove((Thread) elements.nextElement());
                }
                this.ebn = 0;
            }
        }
        return this.ebr;
    }
}
