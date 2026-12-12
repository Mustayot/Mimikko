/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aay
 * 原始类名 : AbstractTrack
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aay.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.CompositionTimeToSample;
import def.SampleDependencyTypeBox;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: AbstractTrack.java */
/* loaded from: classes3.dex */
public abstract class AbstractTrack implements Track {
    List<aba> baB = new ArrayList();
    Map<afk, long[]> baC = new HashMap();
    String name;

    @Override // def.abf
    public List<ta.a> JJ() {
        return null;
    }

    @Override // def.abf
    public long[] JK() {
        return null;
    }

    @Override // def.abf
    public List<uj.a> JL() {
        return null;
    }

    @Override // def.abf
    public us JM() {
        return null;
    }

    public aay(String str) {
        this.name = str;
    }

    @Override // def.abf
    public long getDuration() {
        long j = 0;
        for (long j2 : JZ()) {
            j += j2;
        }
        return j;
    }

    @Override // def.abf
    public String getName() {
        return this.name;
    }

    @Override // def.abf
    public List<aba> JN() {
        return this.baB;
    }

    @Override // def.abf
    public Map<afk, long[]> JO() {
        return this.baC;
    }
}
