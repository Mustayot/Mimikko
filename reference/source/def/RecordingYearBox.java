/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ui
 * 原始类名 : RecordingYearBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ui.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: RecordingYearBox.java */
/* loaded from: classes.dex */
public class RecordingYearBox extends AbstractFullBox {
    public static final String TYPE = "yrrc";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    int aMd;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("RecordingYearBox.java", ui.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getRecordingYear", "com.coremedia.iso.boxes.RecordingYearBox", "", "", "", "int"), 42);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setRecordingYear", "com.coremedia.iso.boxes.RecordingYearBox", "int", "recordingYear", "", "void"), 46);
    }

    @Override // def.aal
    protected long BS() {
        return 6L;
    }

    public ui() {
        super(TYPE);
    }

    public int Dc() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMd;
    }

    public void dy(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.aMd = i;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMd = sm.p(byteBuffer);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.d(byteBuffer, this.aMd);
    }
}
