/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sw
 * 原始类名 : ChunkOffset64BitBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: ChunkOffset64BitBox.java */
/* loaded from: classes.dex */
public class ChunkOffset64BitBox extends ChunkOffsetBox {
    public static final String TYPE = "co64";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private long[] aKw;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ChunkOffset64BitBox.java", sw.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getChunkOffsets", "com.coremedia.iso.boxes.ChunkOffset64BitBox", "", "", "", "[J"), 23);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setChunkOffsets", "com.coremedia.iso.boxes.ChunkOffset64BitBox", "[J", "chunkOffsets", "", "void"), 28);
    }

    public sw() {
        super(TYPE);
    }

    @Override // def.sx
    public long[] BX() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aKw;
    }

    @Override // def.sx
    public void e(long[] jArr) {
        aau.JG().a(chf.a(aKp, this, this, jArr));
        this.aKw = jArr;
    }

    @Override // def.aal
    protected long BS() {
        return (this.aKw.length * 8) + 8;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        int bA = agv.bA(sm.n(byteBuffer));
        this.aKw = new long[bA];
        for (int i = 0; i < bA; i++) {
            this.aKw[i] = sm.t(byteBuffer);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.b(byteBuffer, this.aKw.length);
        for (long j : this.aKw) {
            so.a(byteBuffer, j);
        }
    }
}
