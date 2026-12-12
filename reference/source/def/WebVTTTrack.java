/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bng
 * 原始类名 : WebVTTTrack
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bng.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;

/* compiled from: WebVTTTrack.java */
/* loaded from: classes3.dex */
public class WebVTTTrack extends AbstractTrack {
    List<abd> aNE;
    bne dzA;
    String[] dzz;

    @Override // def.abf
    public uk Dk() {
        return null;
    }

    @Override // def.abf
    public List<abd> JY() {
        return null;
    }

    @Override // def.abf
    public abg Ka() {
        return null;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
    }

    @Override // def.abf
    public String getHandler() {
        return null;
    }

    public bng(aap aapVar) throws IOException {
        super(aapVar.toString());
        this.aNE = new ArrayList();
        this.dzA = new WebVTTSampleEntry();
        this.dzA.b(new WebVTTConfigurationBox());
        this.dzA.b(new WebVTTSourceLabelBox());
        ByteBuffer l = aapVar.l(0L, agv.bA(aapVar.size()));
        byte[] bArr = new byte[agv.bA(aapVar.size())];
        l.get(bArr);
        this.dzz = sr.y(bArr).split("\\r?\\n");
        String str = "";
        int i = 0;
        while (i < this.dzz.length) {
            str = String.valueOf(str) + this.dzz[i] + "\n";
            int i2 = i + 1;
            if (this.dzz[i2].isEmpty() && this.dzz[i + 2].isEmpty()) {
                break;
            } else {
                i = i2;
            }
        }
        while (i < this.dzz.length && this.dzz[i].isEmpty()) {
            i++;
        }
    }

    @Override // def.abf
    public long[] JZ() {
        return new long[0];
    }
}
