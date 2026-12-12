package com.mimikko.mimikkoui.feature_store.ui;

import android.app.Activity;
import android.support.annotation.NonNull;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import com.mimikko.mimikkoui.task.h;
import com.mimikko.mimikkoui.task.ui.b;
import com.mimikko.mimikkoui.task.ui.d;
import def.axq;
import def.bgt;
import def.bhk;

/* compiled from: ShopCenterTaskUtils.java */
/* loaded from: classes.dex */
public class a {
    private static final String TAG = "ShopCenterTaskUtils";
    public static final TaskType bXR = TaskType.STORE;
    private static final int bXS = 1;
    private static final int bXT = 2;
    private static final int bXU = 3;
    private static final int bXV = 4;
    private static final int bXW = 5;

    private static int kd(int i) {
        switch (i) {
            case 1:
                return axq.m.guide_tip_store_01;
            case 2:
                return axq.m.guide_tip_store_02;
            case 3:
                return axq.m.guide_tip_store_03;
            case 4:
                return axq.m.guide_tip_store_04;
            case 5:
                return axq.m.guide_tip_store_05;
            default:
                throw new IllegalStateException("ShopCenterTaskUtils getTipTextResId illegal step=" + i);
        }
    }

    private static int kM(int i) {
        switch (i) {
            case 2:
                return axq.h.guide_task_image_store_02;
            case 3:
                return axq.h.guide_task_image_store_03;
            case 4:
                return axq.h.guide_task_image_store_04;
            case 5:
                return axq.h.guide_task_image_store_05;
            default:
                throw new IllegalStateException("ShopCenterTaskUtils getHotImageResId illegal step=" + i);
        }
    }

    private static void a(@NonNull Activity activity, @NonNull b bVar, int i, @NonNull d dVar) {
        int gm = (bhk.gm(activity) - bgt.dip2px(activity, 290.0f)) / 2;
        if (i == 5) {
            bVar.asW();
        }
        bVar.nB(i).q(kM(i), 20, 0, gm).s(kd(i), 144, 0, bgt.dip2px(activity, 25.0f)).a(activity, dVar);
    }

    public static void u(@NonNull final Activity activity) {
        TaskEvent c;
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 2) && (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) != null) {
            a(activity, new b(activity, c), 2, new d() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$a$RbTPTGpx9Ya_eEhuO95sy1h0MzY
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(b bVar, int i) {
                    a.f(activity, bVar);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void f(@NonNull final Activity activity, b bVar) {
        a(activity, bVar, 3, new d() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$a$vbH1INCSBNBW_7d64suzSH6VyJ4
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(b bVar2, int i) {
                a.g(activity, bVar2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void g(@NonNull final Activity activity, b bVar) {
        a(activity, bVar, 4, new d() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$a$_jY6RpdP0q3Gc3tAgM5mTKGVCio
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(b bVar2, int i) {
                a.h(activity, bVar2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void h(@NonNull final Activity activity, b bVar) {
        a(activity, bVar, 5, new d() { // from class: com.mimikko.mimikkoui.feature_store.ui.-$$Lambda$a$gPyD1O4OzJ3afN0jGhGpZfPioKs
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(b bVar2, int i) {
                a.e(activity, bVar2, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void e(Activity activity, b bVar, int i) {
        h.a(activity, bXR);
    }
}
