/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aan
 * 原始类名 : AbstractFullBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aan.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.umeng.socialize.sina.params.ShareRequestParam;
import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AbstractFullBox.java */
/* loaded from: classes3.dex */
public abstract class AbstractFullBox extends AbstractBox implements FullBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private int flags;
    private int version;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AbstractFullBox.java", aan.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "setVersion", "com.googlecode.mp4parser.AbstractFullBox", "int", ShareRequestParam.REQ_PARAM_VERSION, "", "void"), 51);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setFlags", "com.googlecode.mp4parser.AbstractFullBox", "int", "flags", "", "void"), 64);
    }

    protected aan(String str) {
        super(str);
    }

    protected aan(String str, byte[] bArr) {
        super(str, bArr);
    }

    @Override // def.tn
    @aaw
    public int getVersion() {
        if (!this.baj) {
            Jz();
        }
        return this.version;
    }

    @Override // def.tn
    public void setVersion(int i) {
        aau.JG().a(chf.a(aKo, this, this, cgs.sL(i)));
        this.version = i;
    }

    @Override // def.tn
    @aaw
    public int getFlags() {
        if (!this.baj) {
            Jz();
        }
        return this.flags;
    }

    @Override // def.tn
    public void setFlags(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.flags = i;
    }

    protected final long F(ByteBuffer byteBuffer) {
        this.version = sm.r(byteBuffer);
        this.flags = sm.o(byteBuffer);
        return 4L;
    }

    protected final void G(ByteBuffer byteBuffer) {
        so.f(byteBuffer, this.version);
        so.c(byteBuffer, this.flags);
    }
}
