/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bag
 * 原始类名 : ConvertUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bag.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.List;

/* compiled from: ConvertUtil.java */
/* loaded from: classes3.dex */
public class ConvertUtil {
    public static List<com.android.launcher3.e> aP(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
        if (list == null || list.size() == 0) {
            return null;
        }
        return ib.c(list).d(new Predicate() { // from class: def.-$$Lambda$bag$bYjHkZmxPQ3mWo189u33Aim5Zy0
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean g;
                g = bag.g((com.mimikko.mimikkoui.launcher3.customization.apphider.b) obj);
                return g;
            }
        }).j(new Function() { // from class: def.-$$Lambda$bag$2XaLkJZ8f62W9VHjx_0FTdSymSU
            @Override // def.is
            public final Object apply(Object obj) {
                com.android.launcher3.e f;
                f = bag.f((com.mimikko.mimikkoui.launcher3.customization.apphider.b) obj);
                return f;
            }
        }).ve();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean g(com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar) {
        return bVar instanceof com.android.launcher3.e;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ com.android.launcher3.e f(com.mimikko.mimikkoui.launcher3.customization.apphider.b bVar) {
        return (com.android.launcher3.e) bVar;
    }
}
