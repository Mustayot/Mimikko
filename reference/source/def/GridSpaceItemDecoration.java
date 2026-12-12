/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmk
 * 原始类名 : GridSpaceItemDecoration
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Rect;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;

/* compiled from: GridSpaceItemDecoration.java */
/* loaded from: classes3.dex */
public class GridSpaceItemDecoration extends RecyclerView.ItemDecoration {
    int cSM;
    int cSN;
    boolean dxN;
    boolean dxO;

    public bmk(int i) {
        this(i, i, false);
    }

    public bmk(int i, int i2, boolean z) {
        this.cSM = 0;
        this.cSN = 0;
        this.dxN = true;
        this.dxO = true;
        this.cSM = i;
        this.cSN = i2;
        this.dxN = z;
    }

    public bmk fI(boolean z) {
        this.dxO = z;
        return this;
    }

    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        if (recyclerView.getLayoutManager() instanceof GridLayoutManager) {
            GridLayoutManager gridLayoutManager = (GridLayoutManager) recyclerView.getLayoutManager();
            int childLayoutPosition = recyclerView.getChildLayoutPosition(view);
            int spanCount = gridLayoutManager.getSpanCount();
            int i = (this.cSM * ((!this.dxO || spanCount <= 1) ? spanCount - 1 : spanCount + 1)) / spanCount;
            int i2 = childLayoutPosition / spanCount;
            int i3 = childLayoutPosition % spanCount;
            if (i2 > 0 || this.dxN) {
                rect.top = this.cSN;
            }
            if (i3 == 0) {
                rect.left = this.dxO ? this.cSM : 0;
                rect.right = i - rect.left;
            } else if (i3 == spanCount - 1) {
                rect.right = this.dxO ? this.cSM : 0;
                rect.left = i - rect.right;
            } else {
                int i4 = i / 2;
                rect.left = i4;
                rect.right = i4;
            }
        }
    }
}
