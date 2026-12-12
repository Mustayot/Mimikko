/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmm
 * 原始类名 : WallPaperTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.R;
import android.app.Activity;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import com.mimikko.wallpaper.adapters.WallpaperMainAdapter;
import com.mimikko.wallpaper.beans.WallpaperLibItem;
import def.R;

/* compiled from: WallPaperTaskUtils.java */
/* loaded from: classes3.dex */
public class WallPaperTaskUtils {
    private static final String TAG = "WallPaperTaskUtils";
    private static final TaskType bXR = TaskType.WALLPAPER;
    private static final int bXT = 2;
    private static final int bXU = 3;
    private static final int bXV = 4;
    private static final int bXW = 5;
    private static final int bXX = 6;
    private static final int bXY = 7;
    private static final int bXZ = 8;

    public static com.mimikko.mimikkoui.task.b ahP() {
        return com.mimikko.mimikkoui.task.b.asG();
    }

    public static boolean as(@NonNull final Activity activity) {
        boolean a = ahP().a(bXR, 2);
        if (a) {
            TaskEvent c = ahP().c(bXR);
            if (c == null) {
                return false;
            }
            Drawable drawable = activity.getResources().getDrawable(bmh.h.guide_task_image_favorite);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(2).a(drawable, 20, 0, bhk.go(activity) - drawable.getIntrinsicHeight()).s(bmh.p.guide_tip_wallpaper_02, 144, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bmm$JL0BH5W8wtsJLXnYjScQOBdYJ_A
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    bmm.J(activity, bVar, i);
                }
            });
        }
        return a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void J(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        if (z(activity, bVar)) {
            return;
        }
        bVar.close();
        bgl.e(TAG, "checkHasWallPaperStep3 false");
    }

    public static boolean z(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        WallpaperMainAdapter wallpaperMainAdapter;
        RecyclerView recyclerView = (RecyclerView) activity.findViewById(bmh.i.common_rcv);
        if (recyclerView == null || (wallpaperMainAdapter = (WallpaperMainAdapter) recyclerView.getAdapter()) == null) {
            return false;
        }
        View view = null;
        View view2 = null;
        for (int i = 0; i < wallpaperMainAdapter.aut(); i++) {
            WallpaperLibItem item = wallpaperMainAdapter.getItem(i);
            if (item != null) {
                if (item.getType() == WallpaperLibItem.Type.TITLE && item.getContentType() == WallpaperLibItem.Type.CATEGORY) {
                    view = wallpaperMainAdapter.getViewByPosition(recyclerView, i, bmh.i.layout_header);
                }
                if (item.getType() == WallpaperLibItem.Type.TITLE && item.getContentType() == WallpaperLibItem.Type.SPECIAL) {
                    view2 = wallpaperMainAdapter.getViewByPosition(recyclerView, i, bmh.i.layout_header);
                }
            }
        }
        if (view == null || view2 == null) {
            return false;
        }
        int[] iArr = new int[2];
        int[] iArr2 = new int[2];
        view.getLocationOnScreen(iArr);
        view2.getLocationOnScreen(iArr2);
        Rect rect = new Rect();
        rect.left = 0;
        rect.right = bhk.gl(activity);
        rect.top = iArr[1];
        rect.bottom = iArr2[1];
        bVar.nB(3).a(com.mimikko.mimikkoui.task.h.a(activity, rect, 0), 5, rect.left, rect.top).s(bmh.p.guide_tip_wallpaper_03, 144, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bmm$uDXhJQ6FHbvrfXSTCfpKydYenMw
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i2) {
                bmm.I(activity, bVar2, i2);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void I(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        if (A(activity, bVar)) {
            return;
        }
        bgl.d(TAG, "checkHasWallPaperStep4: false");
        bVar.close();
    }

    public static boolean A(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        WallpaperMainAdapter wallpaperMainAdapter;
        RecyclerView recyclerView = (RecyclerView) activity.findViewById(bmh.i.common_rcv);
        if (recyclerView == null || (wallpaperMainAdapter = (WallpaperMainAdapter) recyclerView.getAdapter()) == null) {
            return false;
        }
        View view = null;
        int i = 0;
        while (true) {
            if (i < wallpaperMainAdapter.aut()) {
                WallpaperLibItem item = wallpaperMainAdapter.getItem(i);
                if (item != null && item.getType() == WallpaperLibItem.Type.TITLE && item.getContentType() == WallpaperLibItem.Type.SPECIAL) {
                    view = wallpaperMainAdapter.getViewByPosition(recyclerView, i, bmh.i.tv_header_right);
                    break;
                }
                i++;
            } else {
                break;
            }
        }
        if (view == null) {
            return false;
        }
        Rect rect = new Rect();
        view.getGlobalVisibleRect(rect);
        rect.left -= bgt.dip2px(activity, 8.0f);
        rect.right -= bgt.dip2px(activity, 2.0f);
        rect.inset(0, -bgt.dip2px(activity, 4.0f));
        bVar.nB(4).a(com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 5.0f)), 6, bhk.gl(activity) - rect.right, rect.top).r(bmh.h.guide_imge_click, 16512, 0, 0).s(bmh.p.guide_tip_wallpaper_04, avd.bTV, 0, bgt.dip2px(activity, 20.0f)).aa(activity);
        return true;
    }

    public static boolean at(@NonNull final Activity activity) {
        View findViewById;
        boolean a = ahP().a(bXR, 5);
        if (a) {
            TaskEvent c = ahP().c(bXR);
            if (c == null || (findViewById = ((FrameLayout) activity.getWindow().getDecorView().findViewById(R.id.content)).findViewById(bmh.i.title)) == null) {
                return false;
            }
            Rect rect = new Rect();
            findViewById.getGlobalVisibleRect(rect);
            rect.inset(0, -bgt.dip2px(activity, 4.0f));
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(5).a(com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 5.0f)), 5, rect.left, rect.top).s(bmh.p.guide_tip_wallpaper_05, 144, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bmm$U6j3VfywmawUrpApLoUUG3u5unE
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    bmm.B(activity, bVar);
                }
            });
        }
        return a;
    }

    public static boolean B(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        View findViewById = ((FrameLayout) activity.getWindow().getDecorView().findViewById(R.id.content)).findViewById(bmh.i.home);
        if (findViewById == null) {
            return false;
        }
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        rect.inset(bgt.dip2px(activity, 8.0f), bgt.dip2px(activity, 8.0f));
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 5.0f));
        Drawable drawable = activity.getResources().getDrawable(bmh.h.guide_imge_click);
        bVar.nB(6).nE(128).a(a, 5, rect.left, rect.top).b(drawable, 640, (-drawable.getIntrinsicWidth()) / 2, -bgt.dip2px(activity, 10.0f)).s(bmh.p.guide_tip_wallpaper_06, 129, 0, bgt.dip2px(activity, 20.0f)).a(null);
        return true;
    }

    public static boolean au(@NonNull Activity activity) {
        View findViewById;
        boolean a = ahP().a(bXR, 7);
        if (a) {
            TaskEvent c = ahP().c(bXR);
            if (c == null || (findViewById = ((FrameLayout) activity.getWindow().getDecorView().findViewById(R.id.content)).findViewById(bmh.i.right_picture)) == null) {
                return false;
            }
            Rect rect = new Rect();
            findViewById.getGlobalVisibleRect(rect);
            rect.inset(bgt.dip2px(activity, 4.0f), bgt.dip2px(activity, 4.0f));
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(7).nE(128).a(com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 5.0f)), 5, rect.left, rect.top).r(bmh.h.guide_imge_click, 16512, 0, -bgt.dip2px(activity, 8.0f)).s(bmh.p.guide_tip_wallpaper_07, avd.bTV, 0, bgt.dip2px(activity, 20.0f)).aa(activity);
        }
        return a;
    }

    public static boolean av(@NonNull final Activity activity) {
        boolean a = ahP().a(bXR, 8);
        if (a) {
            TaskEvent c = ahP().c(bXR);
            if (c == null) {
                return false;
            }
            View findViewById = activity.findViewById(bmh.i.wallpaper_setting_open);
            View inflate = LayoutInflater.from(activity).inflate(bmh.l.layout_task_wallpaper_setting, (ViewGroup) null);
            inflate.measure(View.MeasureSpec.makeMeasureSpec(bhk.gl(activity), 1073741824), 0);
            inflate.layout(0, 0, inflate.getMeasuredWidth(), inflate.getMeasuredHeight());
            Rect rect = new Rect();
            findViewById.getGlobalVisibleRect(rect);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(8).a(bhv.cb(inflate), 5, rect.left, rect.top).s(bmh.p.guide_tip_wallpaper_08, 144, 0, bgt.dip2px(activity, 20.0f)).asW().a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bmm$pAQyLFvRpFQRj9c_Bs4dprztRx4
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    bmm.G(activity, bVar, i);
                }
            });
        }
        return a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void G(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }
}
