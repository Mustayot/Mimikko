/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xd
 * 原始类名 : ByteArraySource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.ByteArrayInputStream;

/* compiled from: ByteArraySource.java */
/* loaded from: classes.dex */
public class ByteArraySource implements Source {
    private ByteArrayInputStream aPN;
    private final byte[] data;

    @Override // def.xu
    public void close() throws ProxyCacheException {
    }

    public xd(byte[] bArr) {
        this.data = bArr;
    }

    @Override // def.xu
    public int read(byte[] bArr) throws ProxyCacheException {
        return this.aPN.read(bArr, 0, bArr.length);
    }

    @Override // def.xu
    public long length() throws ProxyCacheException {
        return this.data.length;
    }

    @Override // def.xu
    public void aP(long j) throws ProxyCacheException {
        this.aPN = new ByteArrayInputStream(this.data);
        this.aPN.skip(j);
    }
}
