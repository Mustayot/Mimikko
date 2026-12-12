/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdk
 * 原始类名 : ForwardingSink
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;

/* compiled from: ForwardingSink.java */
/* loaded from: classes.dex */
public abstract class ForwardingSink implements Sink {
    private final cea delegate;

    public cdk(cea ceaVar) {
        if (ceaVar == null) {
            throw new IllegalArgumentException("delegate == null");
        }
        this.delegate = ceaVar;
    }

    public final cea delegate() {
        return this.delegate;
    }

    @Override // def.cea
    public void write(cdf cdfVar, long j) throws IOException {
        this.delegate.write(cdfVar, j);
    }

    @Override // def.cea, java.io.Flushable
    public void flush() throws IOException {
        this.delegate.flush();
    }

    @Override // def.cea
    public cec timeout() {
        return this.delegate.timeout();
    }

    @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.delegate.close();
    }

    public String toString() {
        return getClass().getSimpleName() + "(" + this.delegate.toString() + ")";
    }
}
