/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blg
 * 原始类名 : MyServantTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.IdRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.view.View;
import android.widget.TextView;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import com.mimikko.servant.b;

/* compiled from: MyServantTaskUtils.java */
/* loaded from: classes3.dex */
public class MyServantTaskUtils {
    private static final String TAG = "MyServantTaskUtils";
    private static final TaskType bXR = TaskType.MY_SERVANT;
    private static final int bXS = 1;
    private static final int bXT = 2;
    private static final int bXU = 3;
    private static final int bXV = 4;
    private static final int bXW = 5;
    private static final int bXX = 6;
    private static final int bXY = 7;

    private static int kd(int i) {
        switch (i) {
            case 1:
                return b.n.guide_tip_my_servant_01;
            case 2:
                return b.n.guide_tip_my_servant_02;
            case 3:
                return b.n.guide_tip_my_servant_03;
            case 4:
                return b.n.guide_tip_my_servant_04;
            case 5:
                return b.n.guide_tip_my_servant_05;
            case 6:
                return b.n.guide_tip_my_servant_06;
            case 7:
                return b.n.guide_tip_my_servant_07;
            default:
                throw new IllegalStateException("MyServantTaskUtils getTipTextResId illegal step=" + i);
        }
    }

    public static void a(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        View findViewById = activity.findViewById(b.i.layout_servant_info_container);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        bVar.nB(2).a(com.mimikko.mimikkoui.task.h.a(activity, rect, 0), 5, rect.left, rect.top).s(kd(2), 144, 0, bgt.dip2px(activity, 10.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$blg$c-5Dt6jFqXKrjKsoYhpOzz4pwNE
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                blg.n(activity, bVar2);
            }
        });
    }

    public static boolean am(@NonNull Activity activity) {
        TaskEvent c;
        if (!com.mimikko.mimikkoui.task.b.asG().a(bXR, 2) || (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) == null) {
            return false;
        }
        a(activity, new com.mimikko.mimikkoui.task.ui.b(activity, c));
        return true;
    }

    public static boolean an(@NonNull Activity activity) {
        com.mimikko.mimikkoui.task.c fK = com.mimikko.mimikkoui.task.b.asG().fK(activity);
        if (!(fK instanceof com.mimikko.mimikkoui.task.ui.b) || fK.asL().taskId != bXR.taskId || fK.asL().progress != 2) {
            return false;
        }
        a(activity, (com.mimikko.mimikkoui.task.ui.b) fK);
        return false;
    }

    public static void a(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar, @IdRes int i, int i2, @Nullable com.mimikko.mimikkoui.task.ui.d dVar) {
        View findViewById = activity.findViewById(i);
        View findViewById2 = findViewById.findViewById(b.i.icon);
        TextView textView = (TextView) findViewById.findViewById(b.i.label);
        Rect rect = new Rect();
        findViewById2.getGlobalVisibleRect(rect);
        int p = bhv.p(textView) + bgt.dip2px(activity, 10.0f);
        int measureText = (int) textView.getPaint().measureText(activity.getString(b.n.text_current_servant));
        rect.top += (rect.height() - p) / 2;
        rect.bottom = rect.top + p;
        rect.left -= bgt.dip2px(activity, 4.0f);
        rect.right = rect.right + textView.getPaddingStart() + measureText + bgt.dip2px(activity, 20.0f);
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect);
        if (i2 == 7) {
            bVar.asW();
        }
        bVar.nB(i2).a(a, 5, rect.left, rect.top).s(kd(i2), 4608, bgt.dip2px(activity, 15.0f), -bgt.dip2px(activity, 2.0f)).a(activity, dVar);
    }

    public static void n(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        a(activity, bVar, b.i.layout_servant, 3, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$blg$9TAT6JWAUJj18Pbs5Seb0bAt3_A
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                blg.o(activity, bVar2);
            }
        });
    }

    public static void o(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        a(activity, bVar, b.i.layout_servant_appearance, 4, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$blg$0WxYsL49uKFzBOfBC9N9VK3-q3c
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                blg.p(activity, bVar2);
            }
        });
    }

    public static void p(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        a(activity, bVar, b.i.layout_servant_appearance_color, 5, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$blg$_2T6apZg0G1vGUX_8q56HK3TW3c
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                blg.q(activity, bVar2);
            }
        });
    }

    public static void q(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        a(activity, bVar, b.i.layout_servant_voice_language, 6, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$blg$MyFvR4AS9eXtsfPlyPoazg24Z3c
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                blg.r(activity, bVar2);
            }
        });
    }

    public static void r(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        a(activity, bVar, b.i.layout_servant_setting, 7, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$blg$2rckCy7wNgOlyEspVOZhI8sIVKE
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                blg.s(activity, bVar2, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void s(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }
}
