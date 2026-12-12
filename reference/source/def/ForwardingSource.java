/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdl
 * 原始类名 : ForwardingSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;

/* compiled from: ForwardingSource.java */
/* loaded from: classes3.dex */
public abstract class ForwardingSource implements Source {
    private final ceb delegate;

    public cdl(ceb cebVar) {
        if (cebVar == null) {
            throw new IllegalArgumentException("delegate == null");
        }
        this.delegate = cebVar;
    }

    public final ceb delegate() {
        return this.delegate;
    }

    @Override // def.ceb
    public long read(cdf cdfVar, long j) throws IOException {
        return this.delegate.read(cdfVar, j);
    }

    @Override // def.ceb
    public cec timeout() {
        return this.delegate.timeout();
    }

    @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.delegate.close();
    }

    public String toString() {
        return getClass().getSimpleName() + "(" + this.delegate.toString() + ")";
    }
}
