/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.we
 * 原始类名 : AbstractSampleEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/we.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;

/* compiled from: AbstractSampleEntry.java */
/* loaded from: classes.dex */
public abstract class AbstractSampleEntry extends AbstractContainerBox implements SampleEntry {
    protected int aLm;

    @Override // def.aam, def.sv
    public abstract void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException;

    @Override // def.aam, def.sv
    public abstract void a(WritableByteChannel writableByteChannel) throws IOException;

    protected we(String str) {
        super(str);
        this.aLm = 1;
    }

    @Override // def.wj
    public int Fd() {
        return this.aLm;
    }

    @Override // def.wj
    public void eh(int i) {
        this.aLm = i;
    }
}
