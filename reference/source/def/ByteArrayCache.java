/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xc
 * 原始类名 : ByteArrayCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.ByteArrayInputStream;
import java.util.Arrays;

/* compiled from: ByteArrayCache.java */
/* loaded from: classes.dex */
public class ByteArrayCache implements Cache {
    private volatile boolean completed;
    private volatile byte[] data;

    @Override // def.xe
    public void close() throws ProxyCacheException {
    }

    public xc() {
        this(new byte[0]);
    }

    public xc(byte[] bArr) {
        this.data = (byte[]) xp.checkNotNull(bArr);
    }

    @Override // def.xe
    public int a(byte[] bArr, long j, int i) throws ProxyCacheException {
        if (j >= this.data.length) {
            return -1;
        }
        if (j > 2147483647L) {
            throw new IllegalArgumentException("Too long offset for memory cache " + j);
        }
        return new ByteArrayInputStream(this.data).read(bArr, (int) j, i);
    }

    @Override // def.xe
    public long Gg() throws ProxyCacheException {
        return this.data.length;
    }

    @Override // def.xe
    public void h(byte[] bArr, int i) throws ProxyCacheException {
        xp.checkNotNull(this.data);
        xp.checkArgument(i >= 0 && i <= bArr.length);
        byte[] copyOf = Arrays.copyOf(this.data, this.data.length + i);
        System.arraycopy(bArr, 0, copyOf, this.data.length, i);
        this.data = copyOf;
    }

    @Override // def.xe
    public void complete() {
        this.completed = true;
    }

    @Override // def.xe
    public boolean isCompleted() {
        return this.completed;
    }
}
