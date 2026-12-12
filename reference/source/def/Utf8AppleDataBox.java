/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aeh
 * 原始类名 : Utf8AppleDataBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aeh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;

/* compiled from: Utf8AppleDataBox.java */
/* loaded from: classes3.dex */
public abstract class Utf8AppleDataBox extends AppleDataBox {
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    String value;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("Utf8AppleDataBox.java", aeh.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getValue", "com.googlecode.mp4parser.boxes.apple.Utf8AppleDataBox", "", "", "", "java.lang.String"), 21);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setValue", "com.googlecode.mp4parser.boxes.apple.Utf8AppleDataBox", "java.lang.String", "value", "", "void"), 30);
    }

    protected aeh(String str) {
        super(str, 1);
    }

    public String getValue() {
        aau.JG().a(chf.a(aKo, this, this));
        if (!JB()) {
            Jz();
        }
        return this.value;
    }

    public void setValue(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.value = str;
    }

    @Override // def.acr
    @aaw
    public byte[] Lr() {
        return sr.bi(this.value);
    }

    @Override // def.acr
    protected int Ls() {
        return this.value.getBytes(Charset.forName("UTF-8")).length;
    }

    @Override // def.acr
    protected void S(ByteBuffer byteBuffer) {
        this.value = sm.a(byteBuffer, byteBuffer.remaining());
    }
}
