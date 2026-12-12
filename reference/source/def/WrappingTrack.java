/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abh
 * 原始类名 : WrappingTrack
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.CompositionTimeToSample;
import def.SampleDependencyTypeBox;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/* compiled from: WrappingTrack.java */
/* loaded from: classes3.dex */
public class WrappingTrack implements Track {
    abf baX;

    public abh(abf abfVar) {
        this.baX = abfVar;
    }

    @Override // def.abf
    public uk Dk() {
        return this.baX.Dk();
    }

    @Override // def.abf
    public long[] JZ() {
        return this.baX.JZ();
    }

    @Override // def.abf
    public long getDuration() {
        return this.baX.getDuration();
    }

    @Override // def.abf
    public List<ta.a> JJ() {
        return this.baX.JJ();
    }

    @Override // def.abf
    public long[] JK() {
        return this.baX.JK();
    }

    @Override // def.abf
    public List<uj.a> JL() {
        return this.baX.JL();
    }

    @Override // def.abf
    public abg Ka() {
        return this.baX.Ka();
    }

    @Override // def.abf
    public String getHandler() {
        return this.baX.getHandler();
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.baX.JY();
    }

    @Override // def.abf
    public us JM() {
        return this.baX.JM();
    }

    @Override // def.abf
    public String getName() {
        return String.valueOf(this.baX.getName()) + "'";
    }

    @Override // def.abf
    public List<aba> JN() {
        return this.baX.JN();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.baX.close();
    }

    @Override // def.abf
    public Map<afk, long[]> JO() {
        return this.baX.JO();
    }
}
