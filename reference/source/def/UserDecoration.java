/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bly
 * 原始类名 : UserDecoration
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bly.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.support.v4.content.res.ResourcesCompat;
import android.support.v7.widget.RecyclerView;
import android.view.View;

/* compiled from: UserDecoration.java */
/* loaded from: classes3.dex */
public class UserDecoration extends RecyclerView.ItemDecoration {
    public static final int dvw = 0;
    public static final int dvx = 1;
    public static final int dvy = 2;
    public static final int dvz = 3;
    private int dvA = 0;
    private Drawable dvB;
    private int orientation;

    public bly(Context context, int i, @DrawableRes int i2) {
        this.orientation = -1;
        this.dvB = null;
        this.dvB = ResourcesCompat.getDrawable(context.getResources(), i2, null);
        if (i == 0) {
            this.orientation = 1;
        } else if (i == 1) {
            this.orientation = 0;
        }
    }

    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void onDraw(Canvas canvas, RecyclerView recyclerView, RecyclerView.State state) {
        super.onDraw(canvas, recyclerView, state);
        if (this.orientation == 1 || this.orientation == 0) {
            a(canvas, recyclerView);
        } else if (this.orientation == 3 || this.orientation == 2) {
            b(canvas, recyclerView);
        }
    }

    private void a(Canvas canvas, RecyclerView recyclerView) {
        int childCount = recyclerView.getChildCount();
        View childAt = recyclerView.getChildAt(0);
        int intrinsicHeight = this.dvB.getIntrinsicHeight();
        int i = 1;
        if (this.orientation == 0) {
            int left = recyclerView.getLeft() + recyclerView.getPaddingLeft();
            int right = recyclerView.getRight() - recyclerView.getPaddingRight();
            while (i < childCount) {
                int i2 = intrinsicHeight / 2;
                this.dvB.setBounds(left, childAt.getBottom() - i2, right, childAt.getBottom() + i2);
                this.dvB.draw(canvas);
                childAt = recyclerView.getChildAt(i);
                i++;
            }
            return;
        }
        if (this.orientation == 1) {
            int top = childAt.getTop() + recyclerView.getPaddingTop();
            int bottom = childAt.getBottom() - recyclerView.getPaddingBottom();
            while (i < childCount) {
                int i3 = intrinsicHeight / 2;
                this.dvB.setBounds(childAt.getRight() - i3, top, childAt.getRight() + i3, bottom);
                this.dvB.draw(canvas);
                childAt = recyclerView.getChildAt(i);
                i++;
            }
        }
    }

    private void b(Canvas canvas, RecyclerView recyclerView) {
        int childCount = recyclerView.getChildCount();
        int i = 0;
        int i2 = ((childCount / this.dvA) - 1) + (childCount % this.dvA == 0 ? 0 : 1);
        int intrinsicHeight = this.dvB.getIntrinsicHeight();
        recyclerView.getChildAt(0);
        if (this.orientation == 2) {
            int left = recyclerView.getLeft();
            int right = recyclerView.getRight();
            for (int i3 = 0; i3 < i2; i3++) {
                View childAt = recyclerView.getChildAt(this.dvA * i3);
                int i4 = intrinsicHeight / 2;
                this.dvB.setBounds(left, childAt.getBottom() - i4, right, childAt.getBottom() + i4);
                this.dvB.draw(canvas);
            }
            int top = recyclerView.getTop();
            int bottom = recyclerView.getBottom();
            while (i < this.dvA - 1) {
                View childAt2 = recyclerView.getChildAt(i);
                int i5 = intrinsicHeight / 2;
                this.dvB.setBounds(childAt2.getRight() - i5, top, childAt2.getRight() + i5, bottom);
                this.dvB.draw(canvas);
                i++;
            }
            return;
        }
        if (this.orientation == 3) {
            int top2 = recyclerView.getTop();
            int bottom2 = recyclerView.getBottom();
            for (int i6 = 0; i6 <= i2; i6++) {
                View childAt3 = recyclerView.getChildAt(this.dvA * i6);
                int i7 = intrinsicHeight / 2;
                this.dvB.setBounds(childAt3.getRight() - i7, top2, childAt3.getRight() + i7, bottom2);
                this.dvB.draw(canvas);
            }
            int left2 = recyclerView.getLeft();
            int right2 = recyclerView.getRight();
            while (i < this.dvA) {
                View childAt4 = recyclerView.getChildAt(i);
                int i8 = intrinsicHeight / 2;
                this.dvB.setBounds(left2, childAt4.getBottom() - i8, right2, childAt4.getBottom() + i8);
                this.dvB.draw(canvas);
                i++;
            }
        }
    }
}
