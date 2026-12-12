/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ha
 * 原始类名 : ViewGroupFocusHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ha.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Rect;
import android.view.View;
import com.android.launcher3.PagedView;

/* compiled from: ViewGroupFocusHelper.java */
/* loaded from: classes3.dex */
public class ViewGroupFocusHelper extends FocusIndicatorHelper {
    private final View abS;

    public ha(View view) {
        super(view);
        this.abS = view;
    }

    @Override // def.gy
    public void c(View view, Rect rect) {
        rect.left = 0;
        rect.top = 0;
        d(view, rect);
        rect.left = (int) (rect.left + (((1.0f - view.getScaleX()) * view.getWidth()) / 2.0f));
        rect.top = (int) (rect.top + (((1.0f - view.getScaleY()) * view.getHeight()) / 2.0f));
        rect.right = rect.left + ((int) (view.getScaleX() * view.getWidth()));
        rect.bottom = rect.top + ((int) (view.getScaleY() * view.getHeight()));
    }

    private void d(View view, Rect rect) {
        View view2 = (View) view.getParent();
        rect.left += view.getLeft();
        rect.top += view.getTop();
        if (view2 != this.abS) {
            if (view2 instanceof PagedView) {
                PagedView pagedView = (PagedView) view2;
                rect.left -= pagedView.am(pagedView.indexOfChild(view));
            }
            d(view2, rect);
        }
    }

    public View.OnFocusChangeListener qZ() {
        return new View.OnFocusChangeListener() { // from class: def.ha.1
            @Override // android.view.View.OnFocusChangeListener
            public void onFocusChange(View view, boolean z) {
                if (z) {
                    ha.this.qX();
                    ha.this.N(null);
                    ha.this.setAlpha(0.0f);
                    ha.this.qV();
                }
            }
        };
    }
}
