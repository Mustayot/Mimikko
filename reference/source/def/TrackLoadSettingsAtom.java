/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aef
 * 原始类名 : TrackLoadSettingsAtom
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aef.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: TrackLoadSettingsAtom.java */
/* loaded from: classes3.dex */
public class TrackLoadSettingsAtom extends AbstractBox {
    public static final String TYPE = "load";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    int biM;
    int biN;
    int biO;
    int biP;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("TrackLoadSettingsAtom.java", aef.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getPreloadStartTime", "com.googlecode.mp4parser.boxes.apple.TrackLoadSettingsAtom", "", "", "", "int"), 49);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setPreloadStartTime", "com.googlecode.mp4parser.boxes.apple.TrackLoadSettingsAtom", "int", "preloadStartTime", "", "void"), 53);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getPreloadDuration", "com.googlecode.mp4parser.boxes.apple.TrackLoadSettingsAtom", "", "", "", "int"), 57);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setPreloadDuration", "com.googlecode.mp4parser.boxes.apple.TrackLoadSettingsAtom", "int", "preloadDuration", "", "void"), 61);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getPreloadFlags", "com.googlecode.mp4parser.boxes.apple.TrackLoadSettingsAtom", "", "", "", "int"), 65);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "setPreloadFlags", "com.googlecode.mp4parser.boxes.apple.TrackLoadSettingsAtom", "int", "preloadFlags", "", "void"), 69);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "getDefaultHints", "com.googlecode.mp4parser.boxes.apple.TrackLoadSettingsAtom", "", "", "", "int"), 73);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setDefaultHints", "com.googlecode.mp4parser.boxes.apple.TrackLoadSettingsAtom", "int", "defaultHints", "", "void"), 77);
    }

    @Override // def.aal
    protected long BS() {
        return 16L;
    }

    public aef() {
        super(TYPE);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.putInt(this.biM);
        byteBuffer.putInt(this.biN);
        byteBuffer.putInt(this.biO);
        byteBuffer.putInt(this.biP);
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        this.biM = byteBuffer.getInt();
        this.biN = byteBuffer.getInt();
        this.biO = byteBuffer.getInt();
        this.biP = byteBuffer.getInt();
    }

    public int Mi() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.biM;
    }

    public void gC(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.biM = i;
    }

    public int Mj() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.biN;
    }

    public void gD(int i) {
        aau.JG().a(chf.a(aKr, this, this, cgs.sL(i)));
        this.biN = i;
    }

    public int Mk() {
        aau.JG().a(chf.a(aKs, this, this));
        return this.biO;
    }

    public void gE(int i) {
        aau.JG().a(chf.a(aKt, this, this, cgs.sL(i)));
        this.biO = i;
    }

    public int Ml() {
        aau.JG().a(chf.a(aKu, this, this));
        return this.biP;
    }

    public void gF(int i) {
        aau.JG().a(chf.a(aKA, this, this, cgs.sL(i)));
        this.biP = i;
    }
}
