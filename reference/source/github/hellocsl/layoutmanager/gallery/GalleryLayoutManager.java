package github.hellocsl.layoutmanager.gallery;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.support.v7.widget.LinearSmoothScroller;
import android.support.v7.widget.LinearSnapHelper;
import android.support.v7.widget.OrientationHelper;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;

/* loaded from: classes2.dex */
public class GalleryLayoutManager extends RecyclerView.LayoutManager implements RecyclerView.SmoothScroller.ScrollVectorProvider {
    public static final int HORIZONTAL = 0;
    static final int LAYOUT_END = 1;
    static final int LAYOUT_START = -1;
    private static final String TAG = "GalleryLayoutManager";
    public static final int VERTICAL = 1;
    View dCG;
    private e dCH;
    private c dCL;
    private d dCM;
    private OrientationHelper mHorizontalHelper;
    private int mOrientation;
    RecyclerView mRecyclerView;
    private OrientationHelper mVerticalHelper;
    private int dCC = 0;
    private int dCD = 0;
    private int dCE = 0;
    int dCF = -1;
    private LinearSnapHelper dCI = new LinearSnapHelper();
    private b dCJ = new b();
    private boolean dCK = false;

    public interface c {
        void a(GalleryLayoutManager galleryLayoutManager, View view, float f);
    }

    public interface d {
        void onItemSelected(RecyclerView recyclerView, View view, int i);
    }

    public GalleryLayoutManager(int i) {
        this.mOrientation = 0;
        this.mOrientation = i;
    }

    public int getOrientation() {
        return this.mOrientation;
    }

    public int aFy() {
        return this.dCF;
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public RecyclerView.LayoutParams generateDefaultLayoutParams() {
        if (this.mOrientation == 1) {
            return new LayoutParams(-1, -2);
        }
        return new LayoutParams(-2, -1);
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public RecyclerView.LayoutParams generateLayoutParams(Context context, AttributeSet attributeSet) {
        return new LayoutParams(context, attributeSet);
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public RecyclerView.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            return new LayoutParams((ViewGroup.MarginLayoutParams) layoutParams);
        }
        return new LayoutParams(layoutParams);
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public boolean checkLayoutParams(RecyclerView.LayoutParams layoutParams) {
        return layoutParams instanceof LayoutParams;
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public void onLayoutChildren(RecyclerView.Recycler recycler, RecyclerView.State state) {
        if (getItemCount() == 0) {
            reset();
            detachAndScrapAttachedViews(recycler);
            return;
        }
        if (state.isPreLayout()) {
            return;
        }
        if (state.getItemCount() == 0 || state.didStructureChange()) {
            if (getChildCount() == 0 || state.didStructureChange()) {
                reset();
            }
            this.dCE = Math.min(Math.max(0, this.dCE), getItemCount() - 1);
            detachAndScrapAttachedViews(recycler);
            a(recycler, state, 0);
        }
    }

    private void reset() {
        if (this.dCH != null) {
            this.dCH.dCP.clear();
        }
        if (this.dCF != -1) {
            this.dCE = this.dCF;
        }
        this.dCE = Math.min(Math.max(0, this.dCE), getItemCount() - 1);
        this.dCC = this.dCE;
        this.dCD = this.dCE;
        this.dCF = -1;
        if (this.dCG != null) {
            this.dCG.setSelected(false);
            this.dCG = null;
        }
    }

    private void a(RecyclerView.Recycler recycler, RecyclerView.State state, int i) {
        if (this.mOrientation == 0) {
            a(recycler, state);
        } else {
            b(recycler, state);
        }
        if (this.dCL != null) {
            for (int i2 = 0; i2 < getChildCount(); i2++) {
                View childAt = getChildAt(i2);
                this.dCL.a(this, childAt, g(childAt, i));
            }
        }
        this.dCJ.onScrolled(this.mRecyclerView, 0, 0);
    }

    private void a(RecyclerView.Recycler recycler, RecyclerView.State state) {
        detachAndScrapAttachedViews(recycler);
        int startAfterPadding = aFC().getStartAfterPadding();
        int endAfterPadding = aFC().getEndAfterPadding();
        int i = this.dCE;
        Rect rect = new Rect();
        int aFA = aFA();
        View viewForPosition = recycler.getViewForPosition(this.dCE);
        addView(viewForPosition, 0);
        measureChildWithMargins(viewForPosition, 0, 0);
        int paddingTop = (int) (getPaddingTop() + ((aFA - r6) / 2.0f));
        int paddingLeft = (int) (getPaddingLeft() + ((aFz() - r5) / 2.0f));
        rect.set(paddingLeft, paddingTop, getDecoratedMeasuredWidth(viewForPosition) + paddingLeft, getDecoratedMeasuredHeight(viewForPosition) + paddingTop);
        layoutDecorated(viewForPosition, rect.left, rect.top, rect.right, rect.bottom);
        if (aFB().dCP.get(i) == null) {
            aFB().dCP.put(i, rect);
        } else {
            aFB().dCP.get(i).set(rect);
        }
        this.dCD = i;
        this.dCC = i;
        int decoratedLeft = getDecoratedLeft(viewForPosition);
        int decoratedRight = getDecoratedRight(viewForPosition);
        a(recycler, this.dCE - 1, decoratedLeft, startAfterPadding);
        b(recycler, this.dCE + 1, decoratedRight, endAfterPadding);
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public void onItemsRemoved(RecyclerView recyclerView, int i, int i2) {
        super.onItemsRemoved(recyclerView, i, i2);
    }

    private void b(RecyclerView.Recycler recycler, RecyclerView.State state) {
        detachAndScrapAttachedViews(recycler);
        int startAfterPadding = aFC().getStartAfterPadding();
        int endAfterPadding = aFC().getEndAfterPadding();
        int i = this.dCE;
        Rect rect = new Rect();
        int aFz = aFz();
        View viewForPosition = recycler.getViewForPosition(this.dCE);
        addView(viewForPosition, 0);
        measureChildWithMargins(viewForPosition, 0, 0);
        int paddingLeft = (int) (getPaddingLeft() + ((aFz - r5) / 2.0f));
        int paddingTop = (int) (getPaddingTop() + ((aFA() - r6) / 2.0f));
        rect.set(paddingLeft, paddingTop, getDecoratedMeasuredWidth(viewForPosition) + paddingLeft, getDecoratedMeasuredHeight(viewForPosition) + paddingTop);
        layoutDecorated(viewForPosition, rect.left, rect.top, rect.right, rect.bottom);
        if (aFB().dCP.get(i) == null) {
            aFB().dCP.put(i, rect);
        } else {
            aFB().dCP.get(i).set(rect);
        }
        this.dCD = i;
        this.dCC = i;
        int decoratedTop = getDecoratedTop(viewForPosition);
        int decoratedBottom = getDecoratedBottom(viewForPosition);
        c(recycler, this.dCE - 1, decoratedTop, startAfterPadding);
        d(recycler, this.dCE + 1, decoratedBottom, endAfterPadding);
    }

    private void a(RecyclerView.Recycler recycler, int i, int i2, int i3) {
        Rect rect = new Rect();
        int aFA = aFA();
        while (i >= 0 && i2 > i3) {
            View viewForPosition = recycler.getViewForPosition(i);
            addView(viewForPosition, 0);
            measureChildWithMargins(viewForPosition, 0, 0);
            int paddingTop = (int) (getPaddingTop() + ((aFA - r4) / 2.0f));
            rect.set(i2 - getDecoratedMeasuredWidth(viewForPosition), paddingTop, i2, getDecoratedMeasuredHeight(viewForPosition) + paddingTop);
            layoutDecorated(viewForPosition, rect.left, rect.top, rect.right, rect.bottom);
            i2 = rect.left;
            this.dCC = i;
            if (aFB().dCP.get(i) == null) {
                aFB().dCP.put(i, rect);
            } else {
                aFB().dCP.get(i).set(rect);
            }
            i--;
        }
    }

    private void b(RecyclerView.Recycler recycler, int i, int i2, int i3) {
        Rect rect = new Rect();
        int aFA = aFA();
        while (i < getItemCount() && i2 < i3) {
            View viewForPosition = recycler.getViewForPosition(i);
            addView(viewForPosition);
            measureChildWithMargins(viewForPosition, 0, 0);
            int paddingTop = (int) (getPaddingTop() + ((aFA - r3) / 2.0f));
            rect.set(i2, paddingTop, getDecoratedMeasuredWidth(viewForPosition) + i2, getDecoratedMeasuredHeight(viewForPosition) + paddingTop);
            layoutDecorated(viewForPosition, rect.left, rect.top, rect.right, rect.bottom);
            i2 = rect.right;
            this.dCD = i;
            if (aFB().dCP.get(i) == null) {
                aFB().dCP.put(i, rect);
            } else {
                aFB().dCP.get(i).set(rect);
            }
            i++;
        }
    }

    private void c(RecyclerView.Recycler recycler, int i, int i2, int i3) {
        Rect rect = new Rect();
        int aFz = aFz();
        while (i >= 0 && i2 > i3) {
            View viewForPosition = recycler.getViewForPosition(i);
            addView(viewForPosition, 0);
            measureChildWithMargins(viewForPosition, 0, 0);
            int decoratedMeasuredWidth = getDecoratedMeasuredWidth(viewForPosition);
            int paddingLeft = (int) (getPaddingLeft() + ((aFz - decoratedMeasuredWidth) / 2.0f));
            rect.set(paddingLeft, i2 - getDecoratedMeasuredHeight(viewForPosition), decoratedMeasuredWidth + paddingLeft, i2);
            layoutDecorated(viewForPosition, rect.left, rect.top, rect.right, rect.bottom);
            i2 = rect.top;
            this.dCC = i;
            if (aFB().dCP.get(i) == null) {
                aFB().dCP.put(i, rect);
            } else {
                aFB().dCP.get(i).set(rect);
            }
            i--;
        }
    }

    private void d(RecyclerView.Recycler recycler, int i, int i2, int i3) {
        Rect rect = new Rect();
        int aFz = aFz();
        while (i < getItemCount() && i2 < i3) {
            View viewForPosition = recycler.getViewForPosition(i);
            addView(viewForPosition);
            measureChildWithMargins(viewForPosition, 0, 0);
            int paddingLeft = (int) (getPaddingLeft() + ((aFz - r2) / 2.0f));
            rect.set(paddingLeft, i2, getDecoratedMeasuredWidth(viewForPosition) + paddingLeft, getDecoratedMeasuredHeight(viewForPosition) + i2);
            layoutDecorated(viewForPosition, rect.left, rect.top, rect.right, rect.bottom);
            i2 = rect.bottom;
            this.dCD = i;
            if (aFB().dCP.get(i) == null) {
                aFB().dCP.put(i, rect);
            } else {
                aFB().dCP.get(i).set(rect);
            }
            i++;
        }
    }

    private void b(RecyclerView.Recycler recycler, RecyclerView.State state, int i) {
        if (getItemCount() == 0) {
            return;
        }
        if (this.mOrientation == 0) {
            d(recycler, state, i);
        } else {
            c(recycler, state, i);
        }
        if (this.dCL != null) {
            for (int i2 = 0; i2 < getChildCount(); i2++) {
                View childAt = getChildAt(i2);
                this.dCL.a(this, childAt, g(childAt, i));
            }
        }
    }

    private float g(View view, float f) {
        return Math.max(-1.0f, Math.min(1.0f, (h(view, f) * 1.0f) / (this.mOrientation == 0 ? view.getWidth() : view.getHeight())));
    }

    private int h(View view, float f) {
        OrientationHelper aFC = aFC();
        int endAfterPadding = ((aFC.getEndAfterPadding() - aFC.getStartAfterPadding()) / 2) + aFC.getStartAfterPadding();
        if (this.mOrientation == 0) {
            return (int) ((((view.getWidth() / 2) - f) + view.getLeft()) - endAfterPadding);
        }
        return (int) ((((view.getHeight() / 2) - f) + view.getTop()) - endAfterPadding);
    }

    private void c(RecyclerView.Recycler recycler, RecyclerView.State state, int i) {
        int i2;
        int i3;
        int startAfterPadding = aFC().getStartAfterPadding();
        int endAfterPadding = aFC().getEndAfterPadding();
        int i4 = 0;
        if (getChildCount() > 0) {
            if (i >= 0) {
                int i5 = 0;
                for (int i6 = 0; i6 < getChildCount(); i6++) {
                    View childAt = getChildAt(i6 + i5);
                    if (getDecoratedBottom(childAt) - i >= startAfterPadding) {
                        break;
                    }
                    removeAndRecycleView(childAt, recycler);
                    this.dCC++;
                    i5--;
                }
            } else {
                for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
                    View childAt2 = getChildAt(childCount);
                    if (getDecoratedTop(childAt2) - i <= endAfterPadding) {
                        break;
                    }
                    removeAndRecycleView(childAt2, recycler);
                    this.dCD--;
                }
            }
        }
        int i7 = this.dCC;
        int aFz = aFz();
        int i8 = -1;
        if (i >= 0) {
            if (getChildCount() != 0) {
                View childAt3 = getChildAt(getChildCount() - 1);
                int position = getPosition(childAt3) + 1;
                i3 = getDecoratedBottom(childAt3);
                i2 = position;
            } else {
                i2 = i7;
                i3 = -1;
            }
            int i9 = i2;
            while (i9 < getItemCount() && i3 < endAfterPadding + i) {
                Rect rect = aFB().dCP.get(i9);
                View viewForPosition = recycler.getViewForPosition(i9);
                addView(viewForPosition);
                if (rect == null) {
                    rect = new Rect();
                    aFB().dCP.put(i9, rect);
                }
                Rect rect2 = rect;
                measureChildWithMargins(viewForPosition, i4, i4);
                int decoratedMeasuredWidth = getDecoratedMeasuredWidth(viewForPosition);
                int decoratedMeasuredHeight = getDecoratedMeasuredHeight(viewForPosition);
                int paddingLeft = (int) (getPaddingLeft() + ((aFz - decoratedMeasuredWidth) / 2.0f));
                if (i3 == -1 && i2 == 0) {
                    int paddingTop = (int) (getPaddingTop() + ((aFA() - decoratedMeasuredHeight) / 2.0f));
                    rect2.set(paddingLeft, paddingTop, decoratedMeasuredWidth + paddingLeft, decoratedMeasuredHeight + paddingTop);
                } else {
                    rect2.set(paddingLeft, i3, decoratedMeasuredWidth + paddingLeft, decoratedMeasuredHeight + i3);
                }
                layoutDecorated(viewForPosition, rect2.left, rect2.top, rect2.right, rect2.bottom);
                i3 = rect2.bottom;
                this.dCD = i9;
                i9++;
                i4 = 0;
            }
            return;
        }
        if (getChildCount() > 0) {
            View childAt4 = getChildAt(0);
            int position2 = getPosition(childAt4) - 1;
            i8 = getDecoratedTop(childAt4);
            i7 = position2;
        }
        for (int i10 = i7; i10 >= 0 && i8 > startAfterPadding + i; i10--) {
            Rect rect3 = aFB().dCP.get(i10);
            View viewForPosition2 = recycler.getViewForPosition(i10);
            addView(viewForPosition2, 0);
            if (rect3 == null) {
                rect3 = new Rect();
                aFB().dCP.put(i10, rect3);
            }
            Rect rect4 = rect3;
            measureChildWithMargins(viewForPosition2, 0, 0);
            int decoratedMeasuredWidth2 = getDecoratedMeasuredWidth(viewForPosition2);
            int paddingLeft2 = (int) (getPaddingLeft() + ((aFz - decoratedMeasuredWidth2) / 2.0f));
            rect4.set(paddingLeft2, i8 - getDecoratedMeasuredHeight(viewForPosition2), decoratedMeasuredWidth2 + paddingLeft2, i8);
            layoutDecorated(viewForPosition2, rect4.left, rect4.top, rect4.right, rect4.bottom);
            i8 = rect4.top;
            this.dCC = i10;
        }
    }

    private void d(RecyclerView.Recycler recycler, RecyclerView.State state, int i) {
        int i2;
        int i3;
        int startAfterPadding = aFC().getStartAfterPadding();
        int endAfterPadding = aFC().getEndAfterPadding();
        int i4 = 0;
        if (getChildCount() > 0) {
            if (i >= 0) {
                int i5 = 0;
                for (int i6 = 0; i6 < getChildCount(); i6++) {
                    View childAt = getChildAt(i6 + i5);
                    if (getDecoratedRight(childAt) - i >= startAfterPadding) {
                        break;
                    }
                    removeAndRecycleView(childAt, recycler);
                    this.dCC++;
                    i5--;
                }
            } else {
                for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
                    View childAt2 = getChildAt(childCount);
                    if (getDecoratedLeft(childAt2) - i > endAfterPadding) {
                        removeAndRecycleView(childAt2, recycler);
                        this.dCD--;
                    }
                }
            }
        }
        int i7 = this.dCC;
        int aFA = aFA();
        int i8 = -1;
        if (i >= 0) {
            if (getChildCount() != 0) {
                View childAt3 = getChildAt(getChildCount() - 1);
                int position = getPosition(childAt3) + 1;
                i3 = getDecoratedRight(childAt3);
                i2 = position;
            } else {
                i2 = i7;
                i3 = -1;
            }
            int i9 = i2;
            while (i9 < getItemCount() && i3 < endAfterPadding + i) {
                Rect rect = aFB().dCP.get(i9);
                View viewForPosition = recycler.getViewForPosition(i9);
                addView(viewForPosition);
                if (rect == null) {
                    rect = new Rect();
                    aFB().dCP.put(i9, rect);
                }
                Rect rect2 = rect;
                measureChildWithMargins(viewForPosition, i4, i4);
                int decoratedMeasuredWidth = getDecoratedMeasuredWidth(viewForPosition);
                int decoratedMeasuredHeight = getDecoratedMeasuredHeight(viewForPosition);
                int paddingTop = (int) (getPaddingTop() + ((aFA - decoratedMeasuredHeight) / 2.0f));
                if (i3 == -1 && i2 == 0) {
                    int paddingLeft = (int) (getPaddingLeft() + ((aFz() - decoratedMeasuredWidth) / 2.0f));
                    rect2.set(paddingLeft, paddingTop, decoratedMeasuredWidth + paddingLeft, decoratedMeasuredHeight + paddingTop);
                } else {
                    rect2.set(i3, paddingTop, decoratedMeasuredWidth + i3, decoratedMeasuredHeight + paddingTop);
                }
                layoutDecorated(viewForPosition, rect2.left, rect2.top, rect2.right, rect2.bottom);
                i3 = rect2.right;
                this.dCD = i9;
                i9++;
                i4 = 0;
            }
            return;
        }
        if (getChildCount() > 0) {
            View childAt4 = getChildAt(0);
            int position2 = getPosition(childAt4) - 1;
            i8 = getDecoratedLeft(childAt4);
            i7 = position2;
        }
        for (int i10 = i7; i10 >= 0 && i8 > startAfterPadding + i; i10--) {
            Rect rect3 = aFB().dCP.get(i10);
            View viewForPosition2 = recycler.getViewForPosition(i10);
            addView(viewForPosition2, 0);
            if (rect3 == null) {
                rect3 = new Rect();
                aFB().dCP.put(i10, rect3);
            }
            Rect rect4 = rect3;
            measureChildWithMargins(viewForPosition2, 0, 0);
            int paddingTop2 = (int) (getPaddingTop() + ((aFA - r2) / 2.0f));
            rect4.set(i8 - getDecoratedMeasuredWidth(viewForPosition2), paddingTop2, i8, getDecoratedMeasuredHeight(viewForPosition2) + paddingTop2);
            layoutDecorated(viewForPosition2, rect4.left, rect4.top, rect4.right, rect4.bottom);
            i8 = rect4.left;
            this.dCC = i10;
        }
    }

    private int aFz() {
        return (getWidth() - getPaddingRight()) - getPaddingLeft();
    }

    private int aFA() {
        return (getHeight() - getPaddingBottom()) - getPaddingTop();
    }

    public e aFB() {
        if (this.dCH == null) {
            this.dCH = new e();
        }
        return this.dCH;
    }

    private int calculateScrollDirectionForPosition(int i) {
        return (getChildCount() != 0 && i >= this.dCC) ? 1 : -1;
    }

    @Override // android.support.v7.widget.RecyclerView.SmoothScroller.ScrollVectorProvider
    public PointF computeScrollVectorForPosition(int i) {
        int calculateScrollDirectionForPosition = calculateScrollDirectionForPosition(i);
        PointF pointF = new PointF();
        if (calculateScrollDirectionForPosition == 0) {
            return null;
        }
        if (this.mOrientation == 0) {
            pointF.x = calculateScrollDirectionForPosition;
            pointF.y = 0.0f;
        } else {
            pointF.x = 0.0f;
            pointF.y = calculateScrollDirectionForPosition;
        }
        return pointF;
    }

    class e {
        SparseArray<Rect> dCP = new SparseArray<>();
        int dCQ = 0;

        public e() {
        }
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public boolean canScrollHorizontally() {
        return this.mOrientation == 0;
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public boolean canScrollVertically() {
        return this.mOrientation == 1;
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public int scrollHorizontallyBy(int i, RecyclerView.Recycler recycler, RecyclerView.State state) {
        if (getChildCount() == 0 || i == 0) {
            return 0;
        }
        int i2 = -i;
        int endAfterPadding = ((aFC().getEndAfterPadding() - aFC().getStartAfterPadding()) / 2) + aFC().getStartAfterPadding();
        if (i > 0) {
            if (getPosition(getChildAt(getChildCount() - 1)) == getItemCount() - 1) {
                View childAt = getChildAt(getChildCount() - 1);
                i2 = -Math.max(0, Math.min(i, (((childAt.getRight() - childAt.getLeft()) / 2) + childAt.getLeft()) - endAfterPadding));
            }
        } else if (this.dCC == 0) {
            View childAt2 = getChildAt(0);
            i2 = -Math.min(0, Math.max(i, (((childAt2.getRight() - childAt2.getLeft()) / 2) + childAt2.getLeft()) - endAfterPadding));
        }
        int i3 = -i2;
        aFB().dCQ = i3;
        b(recycler, state, i3);
        offsetChildrenHorizontal(i2);
        return i3;
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public int scrollVerticallyBy(int i, RecyclerView.Recycler recycler, RecyclerView.State state) {
        if (getChildCount() == 0 || i == 0) {
            return 0;
        }
        int i2 = -i;
        int endAfterPadding = ((aFC().getEndAfterPadding() - aFC().getStartAfterPadding()) / 2) + aFC().getStartAfterPadding();
        if (i > 0) {
            if (getPosition(getChildAt(getChildCount() - 1)) == getItemCount() - 1) {
                View childAt = getChildAt(getChildCount() - 1);
                i2 = -Math.max(0, Math.min(i, (((getDecoratedBottom(childAt) - getDecoratedTop(childAt)) / 2) + getDecoratedTop(childAt)) - endAfterPadding));
            }
        } else if (this.dCC == 0) {
            View childAt2 = getChildAt(0);
            i2 = -Math.min(0, Math.max(i, (((getDecoratedBottom(childAt2) - getDecoratedTop(childAt2)) / 2) + getDecoratedTop(childAt2)) - endAfterPadding));
        }
        int i3 = -i2;
        aFB().dCQ = i3;
        b(recycler, state, i3);
        offsetChildrenVertical(i2);
        return i3;
    }

    public OrientationHelper aFC() {
        if (this.mOrientation == 0) {
            if (this.mHorizontalHelper == null) {
                this.mHorizontalHelper = OrientationHelper.createHorizontalHelper(this);
            }
            return this.mHorizontalHelper;
        }
        if (this.mVerticalHelper == null) {
            this.mVerticalHelper = OrientationHelper.createVerticalHelper(this);
        }
        return this.mVerticalHelper;
    }

    public static class LayoutParams extends RecyclerView.LayoutParams {
        public LayoutParams(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public LayoutParams(int i, int i2) {
            super(i, i2);
        }

        public LayoutParams(ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
        }

        public LayoutParams(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }

        public LayoutParams(RecyclerView.LayoutParams layoutParams) {
            super(layoutParams);
        }
    }

    public void a(c cVar) {
        this.dCL = cVar;
    }

    public void a(d dVar) {
        this.dCM = dVar;
    }

    public void c(RecyclerView recyclerView) {
        b(recyclerView, -1);
    }

    public void b(RecyclerView recyclerView, int i) {
        if (recyclerView == null) {
            throw new IllegalArgumentException("The attach RecycleView must not null!!");
        }
        this.mRecyclerView = recyclerView;
        this.dCE = Math.max(0, i);
        recyclerView.setLayoutManager(this);
        this.dCI.attachToRecyclerView(recyclerView);
        recyclerView.addOnScrollListener(this.dCJ);
    }

    public void fX(boolean z) {
        this.dCK = z;
    }

    private class b extends RecyclerView.OnScrollListener {
        boolean dCO;
        int mState;

        private b() {
        }

        @Override // android.support.v7.widget.RecyclerView.OnScrollListener
        public void onScrolled(RecyclerView recyclerView, int i, int i2) {
            int position;
            super.onScrolled(recyclerView, i, i2);
            View findSnapView = GalleryLayoutManager.this.dCI.findSnapView(recyclerView.getLayoutManager());
            if (findSnapView == null || (position = recyclerView.getLayoutManager().getPosition(findSnapView)) == GalleryLayoutManager.this.dCF) {
                return;
            }
            if (GalleryLayoutManager.this.dCG != null) {
                GalleryLayoutManager.this.dCG.setSelected(false);
            }
            GalleryLayoutManager.this.dCG = findSnapView;
            GalleryLayoutManager.this.dCG.setSelected(true);
            GalleryLayoutManager.this.dCF = position;
            if (GalleryLayoutManager.this.dCK || this.mState == 0) {
                if (GalleryLayoutManager.this.dCM != null) {
                    GalleryLayoutManager.this.dCM.onItemSelected(recyclerView, findSnapView, GalleryLayoutManager.this.dCF);
                    return;
                }
                return;
            }
            this.dCO = true;
        }

        @Override // android.support.v7.widget.RecyclerView.OnScrollListener
        public void onScrollStateChanged(RecyclerView recyclerView, int i) {
            super.onScrollStateChanged(recyclerView, i);
            this.mState = i;
            if (this.mState == 0) {
                View findSnapView = GalleryLayoutManager.this.dCI.findSnapView(recyclerView.getLayoutManager());
                if (findSnapView != null) {
                    int position = recyclerView.getLayoutManager().getPosition(findSnapView);
                    if (position == GalleryLayoutManager.this.dCF) {
                        if (GalleryLayoutManager.this.dCK || GalleryLayoutManager.this.dCM == null || !this.dCO) {
                            return;
                        }
                        this.dCO = false;
                        GalleryLayoutManager.this.dCM.onItemSelected(recyclerView, findSnapView, GalleryLayoutManager.this.dCF);
                        return;
                    }
                    if (GalleryLayoutManager.this.dCG != null) {
                        GalleryLayoutManager.this.dCG.setSelected(false);
                    }
                    GalleryLayoutManager.this.dCG = findSnapView;
                    GalleryLayoutManager.this.dCG.setSelected(true);
                    GalleryLayoutManager.this.dCF = position;
                    if (GalleryLayoutManager.this.dCM != null) {
                        GalleryLayoutManager.this.dCM.onItemSelected(recyclerView, findSnapView, GalleryLayoutManager.this.dCF);
                        return;
                    }
                    return;
                }
                Log.e(GalleryLayoutManager.TAG, "onScrollStateChanged: snap null");
            }
        }
    }

    @Override // android.support.v7.widget.RecyclerView.LayoutManager
    public void smoothScrollToPosition(RecyclerView recyclerView, RecyclerView.State state, int i) {
        a aVar = new a(recyclerView.getContext());
        aVar.setTargetPosition(i);
        startSmoothScroll(aVar);
    }

    private class a extends LinearSmoothScroller {
        public a(Context context) {
            super(context);
        }

        public int cM(View view) {
            RecyclerView.LayoutManager layoutManager = getLayoutManager();
            if (layoutManager == null || !layoutManager.canScrollHorizontally()) {
                return 0;
            }
            RecyclerView.LayoutParams layoutParams = (RecyclerView.LayoutParams) view.getLayoutParams();
            int decoratedLeft = layoutManager.getDecoratedLeft(view) - layoutParams.leftMargin;
            int decoratedRight = layoutManager.getDecoratedRight(view) + layoutParams.rightMargin;
            return ((int) (((layoutManager.getWidth() - layoutManager.getPaddingRight()) - layoutManager.getPaddingLeft()) / 2.0f)) - (decoratedLeft + ((int) ((decoratedRight - decoratedLeft) / 2.0f)));
        }

        public int cN(View view) {
            RecyclerView.LayoutManager layoutManager = getLayoutManager();
            if (layoutManager == null || !layoutManager.canScrollVertically()) {
                return 0;
            }
            RecyclerView.LayoutParams layoutParams = (RecyclerView.LayoutParams) view.getLayoutParams();
            int decoratedTop = layoutManager.getDecoratedTop(view) - layoutParams.topMargin;
            int decoratedBottom = layoutManager.getDecoratedBottom(view) + layoutParams.bottomMargin;
            return ((int) (((layoutManager.getHeight() - layoutManager.getPaddingBottom()) - layoutManager.getPaddingTop()) / 2.0f)) - (decoratedTop + ((int) ((decoratedBottom - decoratedTop) / 2.0f)));
        }

        @Override // android.support.v7.widget.LinearSmoothScroller, android.support.v7.widget.RecyclerView.SmoothScroller
        protected void onTargetFound(View view, RecyclerView.State state, RecyclerView.SmoothScroller.Action action) {
            int cM = cM(view);
            int cN = cN(view);
            int calculateTimeForDeceleration = calculateTimeForDeceleration((int) Math.sqrt((cM * cM) + (cN * cN)));
            if (calculateTimeForDeceleration > 0) {
                action.update(-cM, -cN, calculateTimeForDeceleration, this.mDecelerateInterpolator);
            }
        }
    }
}
