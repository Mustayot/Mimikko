/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azl
 * 原始类名 : AppInfoTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.ba;
import com.android.launcher3.shortcuts.DeepShortcutView;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import java.util.Arrays;

/* compiled from: AppInfoTaskUtils.java */
/* loaded from: classes3.dex */
public class AppInfoTaskUtils {
    private static final String TAG = "AppInfoTaskUtils";
    private static final TaskType bXR = TaskType.LAUNCHER_APP_INFO;

    public static boolean E(@NonNull Activity activity) {
        if (com.mimikko.mimikkoui.task.b.asG().a(activity, bXR)) {
            return true;
        }
        return F(activity);
    }

    public static boolean F(@NonNull Activity activity) {
        if (!com.mimikko.mimikkoui.task.b.asG().a(bXR, 1)) {
            return false;
        }
        TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
        bgl.d(TAG, "tipLongClickWorkspace " + c);
        if (c == null) {
            return false;
        }
        new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(1).q(ba.h.guide_imge_click_large, 20, 0, (bhk.gm(activity) / 2) - bgt.dip2px(activity, 68.0f)).s(ba.q.guide_tip_launcher_info_01, 144, 0, bgt.dip2px(activity, 32.0f)).aa(activity);
        return true;
    }

    public static void a(@NonNull ViewGroup viewGroup, @NonNull Object obj) {
        int i;
        int i2;
        int i3;
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 2)) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            bgl.d(TAG, "tipClickAppInfoItem " + c);
            if (c == null) {
                return;
            }
            Activity activity = (Activity) viewGroup.getContext();
            View findViewWithTag = viewGroup.findViewWithTag(obj);
            if (findViewWithTag == null) {
                return;
            }
            int[] iArr = new int[2];
            findViewWithTag.getLocationOnScreen(iArr);
            bgl.d(TAG, "tipClickAppInfoItem location=" + Arrays.toString(iArr) + ", width=" + findViewWithTag.getWidth() + ", height=" + findViewWithTag.getHeight());
            Bitmap bitmap = null;
            Rect rect = new Rect();
            if (findViewWithTag instanceof ImageView) {
                int dip2px = bgt.dip2px(activity, 32.0f);
                rect.left = (findViewWithTag.getWidth() - dip2px) / 2;
                rect.right = rect.left + dip2px;
                rect.top = (findViewWithTag.getHeight() - dip2px) / 2;
                rect.bottom = rect.top + dip2px;
                bitmap = com.mimikko.mimikkoui.task.h.a(findViewWithTag, rect, -1);
            } else if (findViewWithTag instanceof DeepShortcutView) {
                DeepShortcutView deepShortcutView = (DeepShortcutView) findViewWithTag;
                rect.left = deepShortcutView.getIconView().getLeft() / 2;
                BubbleTextView bubbleText = deepShortcutView.getBubbleText();
                rect.right = (int) (bubbleText.getTotalPaddingLeft() + bubbleText.getPaint().measureText(bubbleText.getText().toString()) + bgt.dip2px(activity, 30.0f));
                int max = Math.max(bgt.dip2px(activity, 30.0f), deepShortcutView.getIconView().getHeight() + (bgt.dip2px(activity, 6.0f) * 2));
                rect.top = (deepShortcutView.getHeight() - max) / 2;
                rect.bottom = rect.top + max;
                bitmap = com.mimikko.mimikkoui.task.h.a(findViewWithTag, rect, -1);
            }
            if (bitmap == null) {
                bgl.e(TAG, "tipClickAppInfoItem can not get bitmap");
                return;
            }
            iArr[0] = iArr[0] + rect.left;
            iArr[1] = iArr[1] + rect.top;
            Point gj = bhk.gj(activity);
            BitmapDrawable bitmapDrawable = new BitmapDrawable(activity.getResources(), bitmap);
            Drawable drawable = ContextCompat.getDrawable(activity, ba.h.guide_imge_click);
            int dip2px2 = bgt.dip2px(activity, 15.0f);
            int dip2px3 = bgt.dip2px(activity, 1.0f);
            int dip2px4 = bgt.dip2px(activity, -2.0f);
            if (iArr[0] + bitmapDrawable.getIntrinsicWidth() + dip2px3 + drawable.getIntrinsicWidth() < gj.x) {
                i = 512;
            } else {
                dip2px3 = (iArr[0] - dip2px3) - drawable.getIntrinsicWidth();
                i = 1;
            }
            if ((iArr[1] - dip2px4) + drawable.getIntrinsicHeight() + bgt.dip2px(activity, 60.0f) < gj.y) {
                i2 = i | 4096;
                i3 = 16512;
                dip2px4 = -dip2px4;
            } else {
                i2 = i | 8192;
                i3 = 16448;
                dip2px2 = -dip2px2;
            }
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(2).eC(true).a(bitmapDrawable, 5, iArr[0], iArr[1]).b(drawable, i2, dip2px3, dip2px4).s(ba.q.guide_tip_launcher_info_02, i3, 0, dip2px2).aa(activity);
        }
    }

    public static void amw() {
        com.mimikko.mimikkoui.task.b.asG().d(bXR);
    }
}
