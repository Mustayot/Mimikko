/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdm
 * 原始类名 : ForwardingTimeout
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.util.concurrent.TimeUnit;

/* compiled from: ForwardingTimeout.java */
/* loaded from: classes3.dex */
public class ForwardingTimeout extends Timeout {
    private cec dYz;

    public cdm(cec cecVar) {
        if (cecVar == null) {
            throw new IllegalArgumentException("delegate == null");
        }
        this.dYz = cecVar;
    }

    public final cec aUt() {
        return this.dYz;
    }

    public final cdm a(cec cecVar) {
        if (cecVar == null) {
            throw new IllegalArgumentException("delegate == null");
        }
        this.dYz = cecVar;
        return this;
    }

    @Override // def.cec
    public cec timeout(long j, TimeUnit timeUnit) {
        return this.dYz.timeout(j, timeUnit);
    }

    @Override // def.cec
    public long timeoutNanos() {
        return this.dYz.timeoutNanos();
    }

    @Override // def.cec
    public boolean hasDeadline() {
        return this.dYz.hasDeadline();
    }

    @Override // def.cec
    public long deadlineNanoTime() {
        return this.dYz.deadlineNanoTime();
    }

    @Override // def.cec
    public cec deadlineNanoTime(long j) {
        return this.dYz.deadlineNanoTime(j);
    }

    @Override // def.cec
    public cec clearTimeout() {
        return this.dYz.clearTimeout();
    }

    @Override // def.cec
    public cec clearDeadline() {
        return this.dYz.clearDeadline();
    }

    @Override // def.cec
    public void throwIfReached() throws IOException {
        this.dYz.throwIfReached();
    }
}
