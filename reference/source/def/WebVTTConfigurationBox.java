/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bnd
 * 原始类名 : WebVTTConfigurationBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bnd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;

/* compiled from: WebVTTConfigurationBox.java */
/* loaded from: classes3.dex */
public class WebVTTConfigurationBox extends AbstractBox {
    public static final String TYPE = "vttC";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    String dzx;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("WebVTTConfigurationBox.java", bnd.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getConfig", "com.mp4parser.iso14496.part30.WebVTTConfigurationBox", "", "", "", "java.lang.String"), 36);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setConfig", "com.mp4parser.iso14496.part30.WebVTTConfigurationBox", "java.lang.String", com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b.EXTRA_ID, "", "void"), 40);
    }

    public bnd() {
        super(TYPE);
    }

    @Override // def.aal
    protected long BS() {
        return sr.bl(this.dzx);
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        byteBuffer.put(sr.bi(this.dzx));
    }

    @Override // def.aal
    protected void A(ByteBuffer byteBuffer) {
        this.dzx = sm.a(byteBuffer, byteBuffer.remaining());
    }

    public String aEy() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.dzx;
    }

    public void lU(String str) {
        aau.JG().a(chf.a(aKp, this, this, str));
        this.dzx = str;
    }
}
