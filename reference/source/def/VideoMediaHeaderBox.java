/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ve
 * 原始类名 : VideoMediaHeaderBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ve.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: VideoMediaHeaderBox.java */
/* loaded from: classes.dex */
public class VideoMediaHeaderBox extends AbstractMediaHeaderBox {
    public static final String TYPE = "vmhd";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private int aMG;
    private int[] aMH;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("VideoMediaHeaderBox.java", ve.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getGraphicsmode", "com.coremedia.iso.boxes.VideoMediaHeaderBox", "", "", "", "int"), 39);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getOpcolor", "com.coremedia.iso.boxes.VideoMediaHeaderBox", "", "", "", "[I"), 43);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.coremedia.iso.boxes.VideoMediaHeaderBox", "", "", "", "java.lang.String"), 71);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setOpcolor", "com.coremedia.iso.boxes.VideoMediaHeaderBox", "[I", "opcolor", "", "void"), 75);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "setGraphicsmode", "com.coremedia.iso.boxes.VideoMediaHeaderBox", "int", "graphicsmode", "", "void"), 79);
    }

    @Override // def.aal
    protected long BS() {
        return 12L;
    }

    public ve() {
        super(TYPE);
        this.aMG = 0;
        this.aMH = new int[3];
        setFlags(1);
    }

    public int DR() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aMG;
    }

    public int[] DS() {
        aau.JG().a(chf.a(aKp, this, this));
        return this.aMH;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        F(byteBuffer);
        this.aMG = sm.p(byteBuffer);
        this.aMH = new int[3];
        for (int i = 0; i < 3; i++) {
            this.aMH[i] = sm.p(byteBuffer);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        G(byteBuffer);
        so.d(byteBuffer, this.aMG);
        for (int i : this.aMH) {
            so.d(byteBuffer, i);
        }
    }

    public String toString() {
        aau.JG().a(chf.a(aKq, this, this));
        return "VideoMediaHeaderBox[graphicsmode=" + DR() + ";opcolor0=" + DS()[0] + ";opcolor1=" + DS()[1] + ";opcolor2=" + DS()[2] + "]";
    }

    public void i(int[] iArr) {
        aau.JG().a(chf.a(aKr, this, this, iArr));
        this.aMH = iArr;
    }

    public void dK(int i) {
        aau.JG().a(chf.a(aKs, this, this, cgs.sL(i)));
        this.aMG = i;
    }
}
