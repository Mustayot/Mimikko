/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blp
 * 原始类名 : CustomSkinTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Rect;
import android.support.annotation.NonNull;
import android.view.View;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import com.mimikko.user.b;

/* compiled from: CustomSkinTaskUtils.java */
/* loaded from: classes3.dex */
public class CustomSkinTaskUtils {
    private static final String TAG = "CustomSkinTaskUtils";
    public static final TaskType bXR = TaskType.CUSTOM_SKIN;

    public static void u(@NonNull final Activity activity) {
        TaskEvent c;
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 2) && (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) != null) {
            View findViewById = activity.findViewById(b.i.custom_skin_container);
            Rect rect = new Rect();
            findViewById.getGlobalVisibleRect(rect);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(2).a(com.mimikko.mimikkoui.task.h.a(activity, rect, 0), 5, rect.left, rect.top).s(b.q.guide_tip_custom_skin_02, 144, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.blp.1
                @Override // com.mimikko.mimikkoui.task.ui.d
                public void onNextStep(@NonNull com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    blp.s(activity, bVar);
                }
            });
        }
    }

    public static void s(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        View findViewById = activity.findViewById(b.i.iv_skin_custom);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        View findViewById2 = activity.findViewById(b.i.cb_skin_custom);
        Rect rect2 = new Rect();
        findViewById2.getGlobalVisibleRect(rect2);
        rect.bottom = rect2.bottom;
        rect.inset(-bgt.dip2px(activity, 15.0f), -bgt.dip2px(activity, 10.0f));
        bVar.nB(3).a(com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 5.0f)), 5, rect.left, rect.top).r(b.h.guide_imge_click, 2176, -bgt.dip2px(activity, 20.0f), -bgt.dip2px(activity, 20.0f)).s(b.q.guide_tip_custom_skin_03, avd.bTV, 0, bgt.dip2px(activity, 20.0f)).a(null);
    }

    public static void ap(@NonNull final Activity activity) {
        TaskEvent c;
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 4) && (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) != null) {
            View findViewById = activity.findViewById(b.i.diy_image_container);
            Rect rect = new Rect();
            findViewById.getGlobalVisibleRect(rect);
            rect.top = rect.bottom;
            rect.bottom = bhk.gm(activity);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(4).a(com.mimikko.mimikkoui.task.h.a(activity, rect, 0), 9, rect.left, 0).s(b.q.guide_tip_custom_skin_04, 80, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$blp$bBz9LnZ_2pAczDEJ6hfSf-zRj2U
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    blp.y(activity, bVar, i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void y(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        bVar.close();
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }
}
