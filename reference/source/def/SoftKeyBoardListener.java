/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bba
 * 原始类名 : SoftKeyBoardListener
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bba.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewTreeObserver;

/* compiled from: SoftKeyBoardListener.java */
/* loaded from: classes3.dex */
public class SoftKeyBoardListener {
    private View cBU;
    int cBV;
    private a cBW;

    /* compiled from: SoftKeyBoardListener.java */
    public interface R {
        void mf(int i);

        void mg(int i);
    }

    public bba(Activity activity) {
        this.cBU = activity.getWindow().getDecorView();
        this.cBU.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: def.bba.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                Rect rect = new Rect();
                bba.this.cBU.getWindowVisibleDisplayFrame(rect);
                int height = rect.height();
                if (bba.this.cBV == 0) {
                    bba.this.cBV = height;
                    return;
                }
                if (bba.this.cBV == height) {
                    return;
                }
                if (bba.this.cBV - height > 200) {
                    if (bba.this.cBW != null) {
                        bba.this.cBW.mf(bba.this.cBV - height);
                    }
                    bba.this.cBV = height;
                } else if (height - bba.this.cBV > 200) {
                    if (bba.this.cBW != null) {
                        bba.this.cBW.mg(height - bba.this.cBV);
                    }
                    bba.this.cBV = height;
                }
            }
        });
    }

    private void a(a aVar) {
        this.cBW = aVar;
    }

    public static void a(Activity activity, a aVar) {
        new SoftKeyBoardListener(activity).a(aVar);
    }
}
