/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.zh
 * 原始类名 : PinyinMapDict
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/zh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Map;
import java.util.Set;

/* compiled from: PinyinMapDict.java */
/* loaded from: classes.dex */
public abstract class PinyinMapDict implements PinyinDict {
    public abstract Map<String, String[]> GZ();

    @Override // def.zg
    public Set<String> GY() {
        if (GZ() != null) {
            return GZ().keySet();
        }
        return null;
    }

    @Override // def.zg
    public String[] cf(String str) {
        if (GZ() != null) {
            return GZ().get(str);
        }
        return null;
    }
}
