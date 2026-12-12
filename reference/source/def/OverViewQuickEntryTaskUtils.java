/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azn
 * 原始类名 : OverViewQuickEntryTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Context;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RotateDrawable;
import android.support.annotation.NonNull;
import android.support.annotation.StringRes;
import android.support.v4.view.GravityCompat;
import android.util.Pair;
import android.view.View;
import com.android.launcher3.CellLayout;
import com.android.launcher3.ShortcutAndWidgetContainer;
import com.android.launcher3.Workspace;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;

/* compiled from: OverViewQuickEntryTaskUtils.java */
/* loaded from: classes3.dex */
public class OverViewQuickEntryTaskUtils {
    private static final String TAG = "OverViewQuickEntryTaskU";
    private static final TaskType bXR = TaskType.OVERVIEW_QUICK_ENTRY;
    private static final int bXS = 1;
    private static final int bXT = 2;
    private static final int bXU = 3;
    private static final int bXV = 4;
    private static final int bXW = 5;
    private static final int bXX = 6;
    private static final int bXY = 7;
    private static final int bXZ = 8;
    private static final int cuf = 10000;

    @StringRes
    private static int lR(int i) {
        switch (i) {
            case 1:
                return ba.q.guide_tip_overview_quick_entry_01;
            case 2:
                return ba.q.guide_tip_overview_quick_entry_02;
            case 3:
                return ba.q.guide_tip_overview_quick_entry_03;
            case 4:
                return ba.q.guide_tip_overview_quick_entry_04;
            case 5:
                return ba.q.guide_tip_overview_quick_entry_05;
            case 6:
                return ba.q.guide_tip_overview_quick_entry_06;
            case 7:
                return ba.q.guide_tip_overview_quick_entry_07;
            case 8:
                return ba.q.guide_tip_overview_quick_entry_08;
            default:
                throw new IllegalArgumentException("OverViewQuickEntryTaskU, illegal step = " + i);
        }
    }

    public static boolean G(@NonNull Activity activity) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 1)) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            bgl.d(TAG, "tipLongClickWorkspace " + c);
            if (c == null) {
                return false;
            }
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(1).q(ba.h.guide_imge_long_click, 16, 0, (bhk.gm(activity) / 2) - bgt.dip2px(activity, 80.0f)).s(lR(1), 144, 0, bgt.dip2px(activity, 32.0f)).aa(activity);
        }
        return false;
    }

    private static Rect l(@NonNull MimikkoLauncher mimikkoLauncher) {
        Workspace jt = mimikkoLauncher.jt();
        CellLayout cellLayout = (CellLayout) jt.ah(jt.getCurrentPage());
        boolean hz = cellLayout.hz();
        ShortcutAndWidgetContainer shortcutAndWidgetContainer = cellLayout;
        if (hz) {
            shortcutAndWidgetContainer = cellLayout.getShortcutsAndWidgets();
        }
        Rect rect = new Rect();
        shortcutAndWidgetContainer.getGlobalVisibleRect(rect);
        int dip2px = bgt.dip2px(mimikkoLauncher, 14.0f);
        rect.inset(dip2px, dip2px);
        return rect;
    }

    public static void m(@NonNull final MimikkoLauncher mimikkoLauncher) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 2)) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            bgl.d(TAG, "tipLongClickWorkspace " + c);
            if (c == null) {
                return;
            }
            a(mimikkoLauncher, mimikkoLauncher.aiB().getHelpButton(), new com.mimikko.mimikkoui.task.ui.b(mimikkoLauncher, c), 2, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$azn$TvLx4_sfY75wOfapsDjHRCnuQ4c
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    azn.a(bVar, MimikkoLauncher.this);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void a(@NonNull com.mimikko.mimikkoui.task.ui.b bVar, @NonNull final MimikkoLauncher mimikkoLauncher) {
        a(mimikkoLauncher, mimikkoLauncher.aiB().getSystemSettingButton(), bVar, 3, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$azn$U8fvb2K4_a5SVzSWmLLFSJ9JiTY
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                azn.b(bVar2, MimikkoLauncher.this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(@NonNull com.mimikko.mimikkoui.task.ui.b bVar, @NonNull final MimikkoLauncher mimikkoLauncher) {
        a(mimikkoLauncher, mimikkoLauncher.jv().findViewById(ba.j.settings_button), bVar, 4, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$azn$3coOLBHTld275BvJnd8GiiQmiE8
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                azn.c(bVar2, MimikkoLauncher.this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void c(@NonNull com.mimikko.mimikkoui.task.ui.b bVar, @NonNull final MimikkoLauncher mimikkoLauncher) {
        a(mimikkoLauncher, mimikkoLauncher.jv().findViewById(ba.j.app_hide_button), bVar, 5, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$azn$kiltHlLx5N2dEXB1Onl2M4KEles
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                azn.d(bVar2, MimikkoLauncher.this);
            }
        });
    }

    public static void d(@NonNull com.mimikko.mimikkoui.task.ui.b bVar, @NonNull final MimikkoLauncher mimikkoLauncher) {
        a(mimikkoLauncher, mimikkoLauncher.jv().findViewById(ba.j.widget_button), bVar, 6, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$azn$urSaJQdIrD-2oLMyZJBMfhMR8To
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                azn.e(bVar2, MimikkoLauncher.this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void e(@NonNull com.mimikko.mimikkoui.task.ui.b bVar, @NonNull final MimikkoLauncher mimikkoLauncher) {
        a(mimikkoLauncher, mimikkoLauncher.jv().findViewById(ba.j.sign_button), bVar, 7, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$azn$-fyTq43UnQDVhrUp8OtzC4SvXmQ
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                azn.f(bVar2, MimikkoLauncher.this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void f(com.mimikko.mimikkoui.task.ui.b bVar, MimikkoLauncher mimikkoLauncher) {
        bVar.nB(8).q(ba.h.guide_imge_long_click, 16, 0, (bhk.gm(mimikkoLauncher) / 2) - bgt.dip2px(mimikkoLauncher, 80.0f)).s(lR(8), 144, 0, bgt.dip2px(mimikkoLauncher, 32.0f)).nE(0).nC(0).nD(17).b(null, 0, 0, 0).a(null);
    }

    private static Pair<Drawable, Rect> a(@NonNull Context context, @NonNull Rect rect, @NonNull Rect rect2) {
        RotateDrawable rotateDrawable = (RotateDrawable) bgo.getDrawable(context, ba.h.ic_guide_arrow_rotate);
        int intrinsicWidth = rotateDrawable.getIntrinsicWidth();
        int intrinsicHeight = rotateDrawable.getIntrinsicHeight();
        Rect rect3 = new Rect();
        int i = intrinsicWidth / 2;
        if (rect.centerX() - i < rect2.left) {
            rect3.left = rect2.left;
        } else if (rect.centerX() + i > rect2.right) {
            rect3.left = rect2.right - intrinsicWidth;
        } else {
            rect3.left = rect.centerX() - i;
        }
        rect3.right = rect3.left + intrinsicWidth;
        if (rect.centerY() < rect2.centerY()) {
            rect3.top = rect2.top;
        } else {
            rect3.top = rect2.bottom - intrinsicHeight;
        }
        rect3.bottom = rect2.top + intrinsicHeight;
        int centerX = rect.centerX() - rect3.centerX();
        int centerY = rect.centerY() - rect3.centerY();
        if (centerX == 0) {
            if (centerY > 0) {
                rotateDrawable.setLevel(5000);
            } else {
                rotateDrawable.setLevel(0);
            }
        } else if (centerY != 0) {
            double atan = Math.atan(Math.abs(centerX / centerY));
            if (centerX < 0 && centerY < 0) {
                atan = 6.283185307179586d - atan;
            } else if (centerX <= 0 || centerY >= 0) {
                atan = (centerX >= 0 || centerY <= 0) ? 3.141592653589793d - atan : atan + 3.141592653589793d;
            }
            int ceil = (int) Math.ceil((atan * 10000.0d) / 6.283185307179586d);
            bgl.d(TAG, "getArrowDrawable rotation=" + ceil);
            rotateDrawable.setLevel(ceil);
        }
        return new Pair<>(rotateDrawable, rect3);
    }

    private static void a(@NonNull MimikkoLauncher mimikkoLauncher, @NonNull View view, com.mimikko.mimikkoui.task.ui.b bVar, int i, final com.mimikko.mimikkoui.task.ui.d dVar) {
        int gm;
        int i2;
        int i3;
        Drawable cb = bhv.cb(view);
        if (cb == null) {
            return;
        }
        Rect rect = new Rect();
        view.getGlobalVisibleRect(rect);
        Rect l = l(mimikkoLauncher);
        int width = l.width();
        Pair<Drawable, Rect> a = a(mimikkoLauncher, rect, l);
        if (rect.centerY() < l.centerY()) {
            gm = ((Rect) a.second).bottom + bgt.dip2px(mimikkoLauncher, 10.0f);
            i2 = 20;
            i3 = 128;
        } else {
            gm = (bhk.gm(mimikkoLauncher) - ((Rect) a.second).top) + bgt.dip2px(mimikkoLauncher, 10.0f);
            i2 = 24;
            i3 = 64;
        }
        bVar.nB(i).eC(true).a(cb, 5, rect.left, rect.top).b((Drawable) a.first, 5, ((Rect) a.second).left, ((Rect) a.second).top).s(lR(i), i2, 0, gm).nC(width).nD(GravityCompat.START).nE(i3).a(mimikkoLauncher, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$azn$3PfaGOWgYmXAEzO1dipu_08apSo
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i4) {
                azn.a(com.mimikko.mimikkoui.task.ui.d.this, bVar2, i4);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(com.mimikko.mimikkoui.task.ui.d dVar, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        if (dVar != null) {
            dVar.onNextStep(bVar, i);
        }
    }
}
