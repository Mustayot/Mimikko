/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmd
 * 原始类名 : VipRequestUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;

/* compiled from: VipRequestUtil.java */
/* loaded from: classes3.dex */
public class VipRequestUtil {
    private static final String TAG = "VipRequestUtil";
    private static blo dmn = null;
    private static final long dvP = 86400000;

    private static void hs(@NonNull Context context) {
        if (dmn == null) {
            dmn = (blo) com.mimikko.common.network.a.cl(context).create(blo.class);
        }
    }

    public static void ht(@NonNull Context context) {
        bgl.d(TAG, "requestVipStatus");
        hs(context);
        if (com.mimikko.common.b.Xq() && bhc.bf(context)) {
            long Xn = com.mimikko.common.b.Xn();
            final long currentTimeMillis = System.currentTimeMillis();
            boolean z = Math.abs(currentTimeMillis - Xn) < 86400000;
            bgl.d(TAG, " checked time = " + Xn + " check time = " + currentTimeMillis + " ischecked = " + z);
            if (z) {
                return;
            }
            bgl.d(TAG, " need check vip status");
            com.mimikko.common.network.a.a(dmn.aCC(), new com.mimikko.common.network.c<com.mimikko.common.bean.c<Boolean>>() { // from class: def.bmd.1
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(com.mimikko.common.bean.c<Boolean> cVar) {
                    bgl.d(bmd.TAG, " requestVipStatus onSuccess = " + cVar.getValue());
                    com.mimikko.common.b.cA(cVar.getValue().booleanValue());
                    com.mimikko.common.b.bW(currentTimeMillis);
                }
            });
        }
    }
}
