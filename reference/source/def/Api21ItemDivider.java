/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcz
 * 原始类名 : Api21ItemDivider
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.ColorInt;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;

/* compiled from: Api21ItemDivider.java */
/* loaded from: classes3.dex */
public class Api21ItemDivider extends Divider {
    private Drawable mDivider;
    private int mDividerHeight;
    private int mDividerWidth;

    private boolean isFirstRaw(int i, int i2) {
        return i < i2;
    }

    public bcz(@ColorInt int i) {
        this(i, 4, 4);
    }

    public bcz(@ColorInt int i, int i2, int i3) {
        this.mDivider = new ColorDrawable(i);
        this.mDividerWidth = i2;
        this.mDividerHeight = i3;
    }

    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        int childLayoutPosition = recyclerView.getChildLayoutPosition(view);
        int spanCount = getSpanCount(recyclerView);
        int itemCount = recyclerView.getAdapter().getItemCount();
        boolean isFirstRaw = isFirstRaw(childLayoutPosition, spanCount);
        boolean isLastRaw = isLastRaw(childLayoutPosition, spanCount, itemCount);
        boolean isFirstColumn = isFirstColumn(childLayoutPosition, spanCount);
        boolean isLastColumn = isLastColumn(childLayoutPosition, spanCount);
        if (spanCount == 1) {
            if (isFirstRaw) {
                rect.set(this.mDividerWidth, this.mDividerHeight, this.mDividerWidth, this.mDividerHeight / 2);
                return;
            } else if (isLastRaw) {
                rect.set(this.mDividerWidth, this.mDividerHeight / 2, this.mDividerWidth, this.mDividerHeight);
                return;
            } else {
                rect.set(this.mDividerWidth, this.mDividerHeight / 2, this.mDividerWidth, this.mDividerHeight / 2);
                return;
            }
        }
        if (isFirstRaw && isFirstColumn) {
            rect.set(this.mDividerWidth, this.mDividerHeight, this.mDividerWidth / 2, this.mDividerHeight / 2);
            return;
        }
        if (isFirstRaw && isLastColumn) {
            rect.set(this.mDividerWidth / 2, this.mDividerHeight, this.mDividerWidth, this.mDividerHeight / 2);
            return;
        }
        if (isFirstRaw) {
            rect.set(this.mDividerWidth / 2, this.mDividerHeight, this.mDividerWidth / 2, this.mDividerHeight / 2);
            return;
        }
        if (isLastRaw && isFirstColumn) {
            rect.set(this.mDividerWidth, this.mDividerHeight / 2, this.mDividerWidth / 2, this.mDividerHeight);
            return;
        }
        if (isLastRaw && isLastColumn) {
            rect.set(this.mDividerWidth / 2, this.mDividerHeight / 2, this.mDividerWidth, this.mDividerHeight);
            return;
        }
        if (isLastRaw) {
            rect.set(this.mDividerWidth / 2, this.mDividerHeight / 2, this.mDividerWidth / 2, this.mDividerHeight);
            return;
        }
        if (isFirstColumn) {
            rect.set(this.mDividerWidth, this.mDividerHeight / 2, this.mDividerWidth / 2, this.mDividerHeight / 2);
        } else if (isLastColumn) {
            rect.set(this.mDividerWidth / 2, this.mDividerHeight / 2, this.mDividerWidth, this.mDividerHeight / 2);
        } else {
            rect.set(this.mDividerWidth / 2, this.mDividerHeight / 2, this.mDividerWidth / 2, this.mDividerHeight / 2);
        }
    }

    private int getSpanCount(RecyclerView recyclerView) {
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (layoutManager instanceof GridLayoutManager) {
            return ((GridLayoutManager) layoutManager).getSpanCount();
        }
        return 1;
    }

    private boolean isLastRaw(int i, int i2, int i3) {
        if (i2 == 1) {
            return i + 1 == i3;
        }
        int i4 = i3 % i2;
        int i5 = ((i3 - i4) / i2) + (i4 > 0 ? 1 : 0);
        int i6 = i + 1;
        int i7 = i6 % i2;
        return i7 == 0 ? i5 == i6 / i2 : i5 == ((i6 - i7) / i2) + 1;
    }

    private boolean isFirstColumn(int i, int i2) {
        return i2 == 1 || i % i2 == 0;
    }

    private boolean isLastColumn(int i, int i2) {
        return i2 == 1 || (i + 1) % i2 == 0;
    }

    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void onDraw(Canvas canvas, RecyclerView recyclerView, RecyclerView.State state) {
        drawHorizontal(canvas, recyclerView);
        drawVertical(canvas, recyclerView);
    }

    public void drawHorizontal(Canvas canvas, RecyclerView recyclerView) {
        canvas.save();
        int childCount = recyclerView.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = recyclerView.getChildAt(i);
            int left = childAt.getLeft();
            int bottom = childAt.getBottom();
            this.mDivider.setBounds(left, bottom, childAt.getRight(), this.mDividerHeight + bottom);
            this.mDivider.draw(canvas);
        }
        canvas.restore();
    }

    public void drawVertical(Canvas canvas, RecyclerView recyclerView) {
        canvas.save();
        int childCount = recyclerView.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = recyclerView.getChildAt(i);
            int right = childAt.getRight();
            this.mDivider.setBounds(right, childAt.getTop(), this.mDividerWidth + right, childAt.getBottom());
            this.mDivider.draw(canvas);
        }
        canvas.restore();
    }

    @Override // def.bda
    public int getHeight() {
        return this.mDividerHeight;
    }

    @Override // def.bda
    public int getWidth() {
        return this.mDividerWidth;
    }
}
