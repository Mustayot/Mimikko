/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ckr
 * 原始类名 : BasicMarkerFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ckr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/* compiled from: BasicMarkerFactory.java */
/* loaded from: classes3.dex */
public class BasicMarkerFactory implements IMarkerFactory {
    private final ConcurrentMap<String, ckn> efF = new ConcurrentHashMap();

    @Override // def.ckj
    public ckn pH(String str) {
        if (str == null) {
            throw new IllegalArgumentException("Marker name cannot be null");
        }
        ckn cknVar = this.efF.get(str);
        if (cknVar != null) {
            return cknVar;
        }
        ckq ckqVar = new BasicMarker(str);
        ckn putIfAbsent = this.efF.putIfAbsent(str, ckqVar);
        return putIfAbsent != null ? putIfAbsent : ckqVar;
    }

    @Override // def.ckj
    public boolean pI(String str) {
        if (str == null) {
            return false;
        }
        return this.efF.containsKey(str);
    }

    @Override // def.ckj
    public boolean pJ(String str) {
        return (str == null || this.efF.remove(str) == null) ? false : true;
    }

    @Override // def.ckj
    public ckn pK(String str) {
        return new BasicMarker(str);
    }
}
