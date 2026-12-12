/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axx
 * 原始类名 : CheckLongPressHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;

/* compiled from: CheckLongPressHelper.java */
/* loaded from: classes3.dex */
public class CheckLongPressHelper {
    public static final int uA = 300;
    private a chJ;
    private int mLongPressTimeout = 300;
    private View mView;
    private View.OnLongClickListener uB;
    private boolean uC;

    /* compiled from: CheckLongPressHelper.java */
    class R implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (axx.this.mView.getParent() == null || axx.this.uC) {
                return;
            }
            if (axx.this.uB != null ? axx.this.uB.onLongClick(axx.this.mView) : axx.this.mView.performLongClick()) {
                axx.this.mView.setPressed(false);
                axx.this.uC = true;
            }
        }
    }

    public axx(View view) {
        this.mView = view;
    }

    public axx(View view, View.OnLongClickListener onLongClickListener) {
        this.mView = view;
        this.uB = onLongClickListener;
    }

    public void setLongPressTimeout(int i) {
        this.mLongPressTimeout = i;
    }

    public void hO() {
        this.uC = false;
        if (this.chJ == null) {
            this.chJ = new R();
        }
        this.mView.postDelayed(this.chJ, this.mLongPressTimeout);
    }

    public void cancelLongPress() {
        this.uC = false;
        if (this.chJ != null) {
            this.mView.removeCallbacks(this.chJ);
            this.chJ = null;
        }
    }

    public boolean hP() {
        return this.uC;
    }
}
