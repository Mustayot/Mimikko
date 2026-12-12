/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.act
 * 原始类名 : AppleDiskNumberBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/act.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: AppleDiskNumberBox.java */
/* loaded from: classes3.dex */
public class AppleDiskNumberBox extends AppleDataBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    int a;
    short bhW;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("AppleDiskNumberBox.java", act.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getA", "com.googlecode.mp4parser.boxes.apple.AppleDiskNumberBox", "", "", "", "int"), 16);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setA", "com.googlecode.mp4parser.boxes.apple.AppleDiskNumberBox", "int", com.umeng.commonsdk.proguard.g.al, "", "void"), 20);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getB", "com.googlecode.mp4parser.boxes.apple.AppleDiskNumberBox", "", "", "", "short"), 24);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "setB", "com.googlecode.mp4parser.boxes.apple.AppleDiskNumberBox", "short", "b", "", "void"), 28);
    }

    @Override // def.acr
    protected int Ls() {
        return 6;
    }

    public act() {
        super("disk", 0);
    }

    public int Lw() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.a;
    }

    public void gb(int i) {
        aau.JG().a(chf.a(aKp, this, this, cgs.sL(i)));
        this.a = i;
    }

    public short Lx() {
        aau.JG().a(chf.a(aKq, this, this));
        return this.bhW;
    }

    public void b(short s) {
        aau.JG().a(chf.a(aKr, this, this, cgs.w(s)));
        this.bhW = s;
    }

    @Override // def.acr
    protected byte[] Lr() {
        ByteBuffer allocate = ByteBuffer.allocate(6);
        allocate.putInt(this.a);
        allocate.putShort(this.bhW);
        return allocate.array();
    }

    @Override // def.acr
    protected void S(ByteBuffer byteBuffer) {
        this.a = byteBuffer.getInt();
        this.bhW = byteBuffer.getShort();
    }
}
