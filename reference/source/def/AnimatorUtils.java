/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.baw
 * 原始类名 : AnimatorUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/baw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.view.animation.LinearInterpolator;
import def.AnimatorUtils;

/* compiled from: AnimatorUtils.java */
/* loaded from: classes3.dex */
public class AnimatorUtils {

    /* compiled from: AnimatorUtils.java */
    public interface R {
        void onAnimatorEnd();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void apA() {
    }

    public static void bK(View view) {
        a(view, null);
    }

    public static void bL(View view) {
        b(view, null);
    }

    public static void a(final View view, final a aVar) {
        if (view.getVisibility() != 8) {
            return;
        }
        view.animate().setDuration(300L).setInterpolator(new LinearInterpolator()).translationY(0.0f).alpha(1.0f).withStartAction(new Runnable() { // from class: def.-$$Lambda$baw$QKu0lav_35WEd3-KA6waH9Y_zWM
            @Override // java.lang.Runnable
            public final void run() {
                view.setVisibility(0);
            }
        }).withEndAction(new Runnable() { // from class: def.-$$Lambda$baw$UImjifuUi1zLuYKzmq10DUupUB0
            @Override // java.lang.Runnable
            public final void run() {
                baw.a(baw.a.this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(a aVar) {
        if (aVar != null) {
            aVar.onAnimatorEnd();
        }
    }

    public static void b(final View view, final a aVar) {
        if (view.getVisibility() != 0) {
            return;
        }
        view.animate().setDuration(300L).setInterpolator(new LinearInterpolator()).translationY(view.getHeight()).alpha(0.0f).withStartAction(new Runnable() { // from class: def.-$$Lambda$baw$PRgEkpIRvtjox45Arob17Qc7-08
            @Override // java.lang.Runnable
            public final void run() {
                baw.apA();
            }
        }).withEndAction(new Runnable() { // from class: def.-$$Lambda$baw$CbAIK0z5XuTOY0Mp3nPDJ9oQ9MI
            @Override // java.lang.Runnable
            public final void run() {
                baw.c(view, aVar);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void c(View view, a aVar) {
        view.setVisibility(8);
        if (aVar != null) {
            aVar.onAnimatorEnd();
        }
    }
}
