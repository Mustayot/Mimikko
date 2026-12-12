package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

/* loaded from: classes2.dex */
public class PlainCellLayout extends FrameLayout {
    private static final int DEFAULT_ROW = 4;
    private static final int cmt = -1;
    private int cmu;
    private int cmv;
    private int column;
    private int row;

    public PlainCellLayout(Context context) {
        this(context, null);
    }

    public PlainCellLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public PlainCellLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        b(context, attributeSet);
    }

    protected void b(Context context, AttributeSet attributeSet) {
        this.row = 4;
        this.column = -1;
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        this.column = getChildCount() / this.row;
        this.column += getChildCount() % this.row == 0 ? 0 : 1;
        int mode = View.MeasureSpec.getMode(i);
        int size = View.MeasureSpec.getSize(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        int size2 = View.MeasureSpec.getSize(i2);
        int paddingLeft = ((size - getPaddingLeft()) - getPaddingRight()) / this.row;
        int paddingTop = ((size2 - getPaddingTop()) - getPaddingBottom()) / this.column;
        int childCount = getChildCount();
        for (int i3 = 0; i3 < childCount; i3++) {
            View childAt = getChildAt(i3);
            measureChild(childAt, View.MeasureSpec.makeMeasureSpec(paddingLeft, mode), View.MeasureSpec.makeMeasureSpec(paddingTop, mode2));
            if (Integer.MIN_VALUE < childAt.getMeasuredWidth()) {
                this.cmu = childAt.getMeasuredWidth();
            }
            if (Integer.MIN_VALUE < childAt.getMeasuredHeight()) {
                this.cmv = childAt.getMeasuredHeight();
            }
        }
        if (mode == Integer.MIN_VALUE) {
            size = Math.min(size, (this.cmu * this.row) + getPaddingLeft() + getPaddingRight());
        } else if (mode == 0) {
            size = (this.cmu * this.row) + getPaddingLeft() + getPaddingRight();
        } else {
            this.cmu = paddingLeft;
        }
        if (mode2 == Integer.MIN_VALUE) {
            size2 = Math.min(size2, (this.cmv * this.column) + getPaddingTop() + getPaddingBottom());
        } else if (mode2 == 0) {
            size2 = (this.cmv * this.column) + getPaddingTop() + getPaddingBottom();
        } else {
            this.cmv = paddingTop;
        }
        setMeasuredDimension(View.MeasureSpec.makeMeasureSpec(size, mode), View.MeasureSpec.makeMeasureSpec(size2, mode2));
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int childCount = getChildCount();
        for (int i5 = 0; i5 < childCount; i5++) {
            View childAt = getChildAt(i5);
            int i6 = (i5 % this.row) * this.cmu;
            int i7 = (i5 / this.row) * this.cmv;
            int measuredWidth = childAt.getMeasuredWidth();
            int measuredHeight = childAt.getMeasuredHeight();
            int i8 = ((FrameLayout.LayoutParams) childAt.getLayoutParams()).gravity;
            if (i8 == 17 || (i8 & 1) != 0) {
                i6 += (this.cmu - measuredWidth) / 2;
            }
            if (i8 == 17 || (i8 & 16) != 0) {
                i7 += (this.cmv - measuredHeight) / 2;
            }
            int paddingLeft = i6 + getPaddingLeft();
            int paddingTop = i7 + getPaddingTop();
            childAt.layout(paddingLeft, paddingTop, measuredWidth + paddingLeft, measuredHeight + paddingTop);
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new LayoutParams(getContext(), attributeSet);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.widget.FrameLayout, android.view.ViewGroup
    /* renamed from: ajB, reason: merged with bridge method [inline-methods] */
    public LayoutParams generateDefaultLayoutParams() {
        return new LayoutParams(-2, -2);
    }

    public void setColumnPerRow(int i) {
        if (this.row == i) {
            return;
        }
        this.row = i;
    }

    public void reset() {
        this.column = -1;
        requestLayout();
    }

    public static class LayoutParams extends FrameLayout.LayoutParams {
        public LayoutParams(@NonNull Context context, @Nullable AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public LayoutParams(int i, int i2) {
            super(i, i2);
        }

        public LayoutParams(int i, int i2, int i3) {
            super(i, i2, i3);
        }

        public LayoutParams(@NonNull ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }

        public LayoutParams(@NonNull ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
        }

        public LayoutParams(@NonNull FrameLayout.LayoutParams layoutParams) {
            super(layoutParams);
        }
    }
}
