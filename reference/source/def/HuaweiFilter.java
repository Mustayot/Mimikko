/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayw
 * 原始类名 : HuaweiFilter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.MimikkoInvalidAppWidgetsFilter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: HuaweiFilter.java */
/* loaded from: classes3.dex */
class HuaweiFilter implements MimikkoInvalidAppWidgetsFilter.a {
    private List<String> csE = new ArrayList(8);

    ayw() {
        this.csE.add("com.android.gallery3d");
        if (com.android.launcher3.bf.Jq) {
            return;
        }
        this.csE.add("com.android.mediacenter");
    }

    @Override // def.ayx.a
    public boolean gz(String str) {
        Iterator<String> it = this.csE.iterator();
        while (it.hasNext()) {
            if (it.next().contains(str)) {
                return true;
            }
        }
        return false;
    }
}
