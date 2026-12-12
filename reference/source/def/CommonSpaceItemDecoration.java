/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgm
 * 原始类名 : CommonSpaceItemDecoration
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Rect;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;

/* compiled from: CommonSpaceItemDecoration.java */
/* loaded from: classes3.dex */
public class CommonSpaceItemDecoration extends RecyclerView.ItemDecoration {
    private int cSM;
    private int cSN;
    private boolean cSO;
    private boolean cSP;

    public bgm(int i) {
        this(i, i, false, false);
    }

    public bgm(int i, int i2) {
        this(i, i2, false, false);
    }

    public bgm(int i, int i2, boolean z, boolean z2) {
        this.cSM = 0;
        this.cSN = 0;
        this.cSO = false;
        this.cSP = false;
        this.cSM = i;
        this.cSN = i2;
        this.cSO = z;
        this.cSP = z2;
    }

    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        int i;
        if (recyclerView.getLayoutManager() instanceof GridLayoutManager) {
            i = ((GridLayoutManager) recyclerView.getLayoutManager()).getSpanCount();
        } else if (!(recyclerView.getLayoutManager() instanceof LinearLayoutManager)) {
            return;
        } else {
            i = 1;
        }
        int childLayoutPosition = recyclerView.getChildLayoutPosition(view);
        int i2 = (this.cSM * ((!this.cSP || i <= 1) ? i - 1 : i + 1)) / i;
        int i3 = childLayoutPosition / i;
        int i4 = childLayoutPosition % i;
        if (i3 > 0 || this.cSO) {
            rect.top = this.cSN;
        }
        if (i4 == 0) {
            rect.left = this.cSP ? this.cSM : 0;
            rect.right = i2 - rect.left;
        } else if (i4 == i - 1) {
            rect.right = this.cSP ? this.cSM : 0;
            rect.left = i2 - rect.right;
        } else {
            int i5 = i2 / 2;
            rect.left = i5;
            rect.right = i5;
        }
    }
}
