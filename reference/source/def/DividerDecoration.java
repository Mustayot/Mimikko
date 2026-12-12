/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bin
 * 原始类名 : DividerDecoration
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bin.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.v4.view.ViewCompat;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import def.R;

/* compiled from: DividerDecoration.java */
/* loaded from: classes3.dex */
public class DividerDecoration extends RecyclerView.ItemDecoration {
    private Drawable mDivider;
    private int mDividerHeight;
    private int mPadding;
    private Rect mTempRect;

    public bin() {
        this.mPadding = 0;
        this.mTempRect = new Rect();
    }

    public bin(int i) {
        this.mPadding = 0;
        this.mTempRect = new Rect();
        this.mPadding = i;
    }

    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void onDrawOver(Canvas canvas, RecyclerView recyclerView, RecyclerView.State state) {
        int i;
        if (this.mDivider != null) {
            int childCount = recyclerView.getChildCount();
            int width = recyclerView.getWidth();
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = recyclerView.getChildAt(i2);
                View view = ((bik) recyclerView.getChildViewHolder(childAt)).getView(bic.i.title);
                if (view != null) {
                    view.getGlobalVisibleRect(this.mTempRect);
                    i = this.mTempRect.left;
                } else {
                    i = 0;
                }
                if (a(childAt, recyclerView)) {
                    int y = (int) ViewCompat.getY(childAt);
                    this.mDivider.setBounds(this.mPadding + i, y, width - this.mPadding, this.mDividerHeight + y);
                    this.mDivider.draw(canvas);
                }
                if (b(childAt, recyclerView)) {
                    int y2 = ((int) ViewCompat.getY(childAt)) + childAt.getHeight();
                    this.mDivider.setBounds(this.mPadding + i, y2, width - this.mPadding, this.mDividerHeight + y2);
                    this.mDivider.draw(canvas);
                }
            }
        }
    }

    private boolean a(View view, RecyclerView recyclerView) {
        boolean z;
        bik bikVar = (bik) recyclerView.getChildViewHolder(view);
        if (!bikVar.auG()) {
            return false;
        }
        int indexOfChild = recyclerView.indexOfChild(view);
        if (indexOfChild > 0) {
            bik bikVar2 = (bik) recyclerView.getChildViewHolder(recyclerView.getChildAt(indexOfChild - 1));
            if (!bikVar2.auH() && !bikVar2.auG()) {
                z = false;
                return (z || !bikVar.auG() || bikVar.getAdapterPosition() == 0) ? false : true;
            }
        }
        z = true;
        if (z) {
        }
    }

    private boolean b(View view, RecyclerView recyclerView) {
        return ((bik) recyclerView.getChildViewHolder(view)).auH();
    }

    public void setDivider(Drawable drawable) {
        if (drawable != null) {
            this.mDividerHeight = drawable.getIntrinsicHeight();
        } else {
            this.mDividerHeight = 0;
        }
        this.mDivider = drawable;
    }

    public void setDividerHeight(int i) {
        this.mDividerHeight = i;
    }
}
