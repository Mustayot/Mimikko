/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.btw
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/btw.smali
 * ========================================================================= */
package def;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import javax.microedition.khronos.opengles.GL10;
import jp.live2d.ALive2DModel;

/* loaded from: classes3.dex */
public class btw extends ALive2DModel {
    bty dMh = new bty();

    btw() {
    }

    public static btw F(InputStream inputStream) {
        btw btwVar = new btw();
        ALive2DModel.a(btwVar, inputStream);
        return btwVar;
    }

    public static btw ag(byte[] bArr) {
        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
        btw btwVar = new btw();
        ALive2DModel.a(btwVar, byteArrayInputStream);
        return btwVar;
    }

    public static btw mL(String str) {
        btw btwVar = new btw();
        ALive2DModel.a(btwVar, str);
        return btwVar;
    }

    public void a(int i, float f, float f2, float f3) {
        aLl().a(i, f, f2, f3, 1.0f);
    }

    @Override // jp.live2d.ALive2DModel
    public int aLg() {
        return this.dMh.aLg();
    }

    @Override // jp.live2d.ALive2DModel
    public void aLh() {
        this.dMh.a();
    }

    @Override // jp.live2d.ALive2DModel
    public void aLi() {
        this.dLo.a(this.dMh);
    }

    @Override // jp.live2d.ALive2DModel
    public bun aLl() {
        return this.dMh;
    }

    public void co(int i, int i2) {
        if (this.dMh == null) {
            bvi.error("LIVE2D for QT ERROR / setQtWidget() is not called!!", new Object[0]);
        }
        this.dMh.a(i, i2);
    }

    public void d(GL10 gl10) {
        this.dMh.a(gl10);
    }

    @Override // jp.live2d.ALive2DModel
    public void qP(int i) {
        this.dMh.qP(i);
    }
}
